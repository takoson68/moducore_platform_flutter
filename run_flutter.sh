#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname "$0")" && pwd)"
FLUTTER_BIN="$ROOT_DIR/.tool/flutter-sdk/flutter/bin"
ENV_FILE="$ROOT_DIR/.env"

read_env_value() {
  local key="$1"
  local file="$2"

  if [[ ! -f "$file" ]]; then
    return 0
  fi

  sed -n "s/^${key}=\([^#[:space:]]*\).*/\1/p" "$file" | head -n 1
}

SELECTED_PROJECT="${FLUTTER_PROJECT:-}"
if [[ -z "$SELECTED_PROJECT" ]]; then
  SELECTED_PROJECT="$(read_env_value "FLUTTER_PROJECT" "$ENV_FILE")"
fi
if [[ -z "$SELECTED_PROJECT" ]]; then
  echo "FLUTTER_PROJECT is required. Set it in .env or pass FLUTTER_PROJECT=<project>." >&2
  exit 1
fi

SELECTED_PROJECT="${SELECTED_PROJECT//-/_}"
ACTIVE_TARGET="lib/main_${SELECTED_PROJECT}.dart"

if [[ ! -f "$ROOT_DIR/$ACTIVE_TARGET" ]]; then
  echo "Project entrypoint not found: $ACTIVE_TARGET" >&2
  exit 1
fi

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

echo "[run] project=$SELECTED_PROJECT entrypoint=$ACTIVE_TARGET device=$TARGET"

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
