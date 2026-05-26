#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname "$0")" && pwd)"
FLUTTER_BIN="$ROOT_DIR/.tool/flutter-sdk/flutter/bin"

INPUT_PROJECT="${Flutter_PROJECT:-}"
if [[ -f "$ROOT_DIR/.env" ]]; then
  # shellcheck disable=SC1091
  source "$ROOT_DIR/.env"
fi

if [[ -n "$INPUT_PROJECT" ]]; then
  SELECTED_PROJECT="$INPUT_PROJECT"
else
  SELECTED_PROJECT="${FLUTTER_PROJECT:-${Flutter_PROJECT:-}}"
fi

if [[ -z "$SELECTED_PROJECT" ]]; then
  echo "FLUTTER_PROJECT is not set. Please set Flutter_PROJECT in .env." >&2
  exit 1
fi
SELECTED_PROJECT="${SELECTED_PROJECT//-/_}"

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

RUN_ARGS=()
if [[ "$BUILD_MODE" == "release" ]]; then
  RUN_ARGS+=(--release)
fi

RUN_ARGS+=(--dart-define="FLUTTER_PROJECT=$SELECTED_PROJECT")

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
