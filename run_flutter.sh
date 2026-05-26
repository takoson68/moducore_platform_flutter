#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname "$0")" && pwd)"
FLUTTER_BIN="$ROOT_DIR/.tool/flutter-sdk/flutter/bin"
CONFIG_FILE="lib/project_build_config.dart"

if [[ ! -f "$ROOT_DIR/$CONFIG_FILE" ]]; then
  echo "Build config not found: $CONFIG_FILE" >&2
  exit 1
fi

SELECTED_PROJECT="$(sed -n "s/^const String kProjectId = '\([^']*\)';/\1/p" "$ROOT_DIR/$CONFIG_FILE" | head -n 1)"
if [[ -z "$SELECTED_PROJECT" ]]; then
  echo "Cannot parse kProjectId from $CONFIG_FILE" >&2
  exit 1
fi

SELECTED_PROJECT="${SELECTED_PROJECT//-/_}"
PROJECT_ENTRY_FILE="lib/projects/${SELECTED_PROJECT}/index.dart"
ACTIVE_TARGET=".dart_tool/main_active.dart"

if [[ ! -f "$ROOT_DIR/$PROJECT_ENTRY_FILE" ]]; then
  echo "Project entry not found: $PROJECT_ENTRY_FILE" >&2
  exit 1
fi

mkdir -p "$ROOT_DIR/.dart_tool"
cat > "$ROOT_DIR/$ACTIVE_TARGET" <<EOF_ACTIVE
// GENERATED FILE - DO NOT EDIT.
import 'package:moducore_platform_flutter/app_entry.dart';
import 'package:moducore_platform_flutter/projects/${SELECTED_PROJECT}/index.dart' as project_entry;

Future<void> main() async {
  await runProjectApp(project_entry.bootstrapProject());
}
EOF_ACTIVE

export PATH="$FLUTTER_BIN:$PATH"

TARGET="macos"
BUILD_MODE="debug"
DO_CHECK=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --check)
      DO_CHECK=true
      shift
      ;;
    --debug)
      BUILD_MODE="debug"
      shift
      ;;
    --release)
      BUILD_MODE="release"
      shift
      ;;
    macos|chrome|android|ios)
      TARGET="$1"
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      echo "Usage: ./run_flutter.sh [macos|chrome|android|ios] [--debug|--release] [--check]" >&2
      exit 1
      ;;
  esac
done

if [[ "$DO_CHECK" == true ]]; then
  exec flutter doctor -v
fi

if [[ ! -x "$FLUTTER_BIN/flutter" ]]; then
  echo "Flutter SDK not found at $FLUTTER_BIN" >&2
  exit 1
fi

RUN_ARGS=(--target "$ACTIVE_TARGET")
if [[ "$BUILD_MODE" == "release" ]]; then
  RUN_ARGS+=(--release)
fi

echo "[run] project=$SELECTED_PROJECT entry=$PROJECT_ENTRY_FILE device=$TARGET"

case "$TARGET" in
  macos)
    exec flutter run "${RUN_ARGS[@]}" -d macos
    ;;
  chrome)
    exec flutter run "${RUN_ARGS[@]}" -d chrome
    ;;
  android)
    exec flutter run "${RUN_ARGS[@]}" -d emulator-5554
    ;;
  ios)
    exec flutter run "${RUN_ARGS[@]}" -d A7559EDD-F347-482D-A9C7-3FF12B624D7F
    ;;
  *)
    exec flutter run "${RUN_ARGS[@]}" -d "$TARGET"
    ;;
esac
