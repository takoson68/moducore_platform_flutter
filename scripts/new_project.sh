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
ENTRYPOINT_FILE="$ROOT_DIR/lib/main_${PROJECT_ID}.dart"

if [[ ! -d "$TEMPLATE_DIR" ]]; then
  echo "Template directory not found: $TEMPLATE_DIR" >&2
  exit 1
fi

if [[ -e "$TARGET_DIR" ]]; then
  echo "Target project already exists: lib/projects/$PROJECT_ID" >&2
  exit 1
fi

if [[ -e "$ENTRYPOINT_FILE" ]]; then
  echo "Project entrypoint already exists: lib/main_${PROJECT_ID}.dart" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp -R "$TEMPLATE_DIR/." "$TARGET_DIR/"

perl -0777 -i -pe "s/String get id => '_template';/String get id => '$PROJECT_ID';/g" "$TARGET_DIR/index.dart"

cat > "$ENTRYPOINT_FILE" <<EOF_ENTRYPOINT
// File: lib/main_${PROJECT_ID}.dart

import 'app_entry.dart';
import 'projects/$PROJECT_ID/index.dart' as project_entry;

Future<void> main() async {
  final project = project_entry.bootstrapProject();
  await runProjectApp(project);
}
EOF_ENTRYPOINT

echo "[new_project] created: lib/projects/$PROJECT_ID"
echo "[new_project] created entrypoint: lib/main_${PROJECT_ID}.dart"
echo "[new_project] next: FLUTTER_PROJECT=$PROJECT_ID ./watch_flutter.sh macos"
