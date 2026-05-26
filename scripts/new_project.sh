#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname "$0")/.." && pwd)"

if [[ $# -lt 1 ]]; then
  echo "Usage: ./scripts/new_project.sh <project_id>" >&2
  exit 1
fi

RAW_ID="$1"
PROJECT_ID="${RAW_ID//-/_}"

if [[ -z "$PROJECT_ID" ]]; then
  echo "Invalid project id." >&2
  exit 1
fi

TEMPLATE_DIR="$ROOT_DIR/lib/projects/_template"
TARGET_DIR="$ROOT_DIR/lib/projects/$PROJECT_ID"
CONFIG_FILE="$ROOT_DIR/lib/project_build_config.dart"

if [[ ! -d "$TEMPLATE_DIR" ]]; then
  echo "Template directory not found: $TEMPLATE_DIR" >&2
  exit 1
fi

if [[ -e "$TARGET_DIR" ]]; then
  echo "Target project already exists: lib/projects/$PROJECT_ID" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp -R "$TEMPLATE_DIR/." "$TARGET_DIR/"

perl -0777 -i -pe "s/const String kProjectId = '[^']+';/const String kProjectId = '$PROJECT_ID';/g" "$CONFIG_FILE"

echo "[new_project] created: lib/projects/$PROJECT_ID"
echo "[new_project] switched active project: $PROJECT_ID"
echo "[new_project] next: ./watch_flutter.sh"
