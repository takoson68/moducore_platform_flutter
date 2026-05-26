#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname "$0")" && pwd)"
TOOL_DIR="$ROOT_DIR/.tool"
SDK_PARENT_DIR="$TOOL_DIR/flutter-sdk"
SDK_DIR="$SDK_PARENT_DIR/flutter"

FLUTTER_VERSION="${FLUTTER_VERSION:-3.44.0}"
FLUTTER_CHANNEL="${FLUTTER_CHANNEL:-stable}"
FLUTTER_STORAGE_BASE_URL="${FLUTTER_STORAGE_BASE_URL:-https://storage.googleapis.com/flutter_infra_release/releases}"
PROJECT_NAME="${PROJECT_NAME:-moducore_platform_flutter}"
PROJECT_PLATFORMS="${PROJECT_PLATFORMS:-ios,android,web,macos}"

case "$(uname -m)" in
  arm64)
    FLUTTER_ARCH="arm64"
    ;;
  x86_64)
    FLUTTER_ARCH="x64"
    ;;
  *)
    echo "Unsupported macOS architecture: $(uname -m)" >&2
    exit 1
    ;;
esac

ZIP_NAME="flutter_macos_${FLUTTER_ARCH}_${FLUTTER_VERSION}-${FLUTTER_CHANNEL}.zip"
ZIP_PATH="$TOOL_DIR/$ZIP_NAME"
DOWNLOAD_URL="$FLUTTER_STORAGE_BASE_URL/$FLUTTER_CHANNEL/macos/$ZIP_NAME"
FLUTTER_PARALLEL_DOWNLOADS="${FLUTTER_PARALLEL_DOWNLOADS:-1}"

mkdir -p "$TOOL_DIR"

download_in_segments() {
  local content_length
  content_length="$(curl -fsIL "$DOWNLOAD_URL" | awk '/^[Cc]ontent-[Ll]ength:/ {print $2}' | tr -d '\r' | tail -1)"

  if [[ -z "$content_length" ]]; then
    echo "Unable to determine Flutter SDK size from $DOWNLOAD_URL" >&2
    return 1
  fi

  local chunk_size=$(( (content_length + FLUTTER_PARALLEL_DOWNLOADS - 1) / FLUTTER_PARALLEL_DOWNLOADS ))
  local i=0

  while [[ $i -lt $FLUTTER_PARALLEL_DOWNLOADS ]]; do
    local start=$(( i * chunk_size ))
    local end=$(( start + chunk_size - 1 ))
    local part_path
    part_path="$(printf '%s.part%02d' "$ZIP_PATH" "$i")"

    if [[ $end -ge $content_length ]]; then
      end=$(( content_length - 1 ))
    fi

    curl -fL --range "${start}-${end}" -o "$part_path" "$DOWNLOAD_URL" &
    i=$(( i + 1 ))
  done

  wait

  rm -f "$ZIP_PATH"
  i=0
  while [[ $i -lt $FLUTTER_PARALLEL_DOWNLOADS ]]; do
    cat "$(printf '%s.part%02d' "$ZIP_PATH" "$i")" >> "$ZIP_PATH"
    rm -f "$(printf '%s.part%02d' "$ZIP_PATH" "$i")"
    i=$(( i + 1 ))
  done
}

if [[ ! -x "$SDK_DIR/bin/flutter" ]]; then
  echo "Downloading Flutter SDK from:"
  echo "  $DOWNLOAD_URL"

  if [[ "$FLUTTER_PARALLEL_DOWNLOADS" -gt 1 ]]; then
    download_in_segments
  else
    curl -fL -C - "$DOWNLOAD_URL" -o "$ZIP_PATH"
  fi

  rm -rf "$SDK_PARENT_DIR"
  mkdir -p "$SDK_PARENT_DIR"
  unzip -q "$ZIP_PATH" -d "$SDK_PARENT_DIR"
fi

export PATH="$SDK_DIR/bin:$PATH"

flutter config --no-analytics >/dev/null

if [[ ! -f "$ROOT_DIR/pubspec.yaml" ]]; then
  flutter create --project-name "$PROJECT_NAME" --platforms="$PROJECT_PLATFORMS" "$ROOT_DIR"
fi

cat <<EOF

Flutter project is ready.

Temporary PATH for this shell:
  export PATH="$SDK_DIR/bin:\$PATH"

Recommended next steps:
  1. export PATH="$SDK_DIR/bin:\$PATH"
  2. flutter doctor
  3. flutter run -d macos

Optional mirror for slow networks:
  FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn ./setup_flutter_local.sh

Optional parallel download:
  FLUTTER_PARALLEL_DOWNLOADS=8 ./setup_flutter_local.sh
EOF
