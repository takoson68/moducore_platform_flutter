#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname "$0")" && pwd)"
FLUTTER_BIN="$ROOT_DIR/.tool/flutter-sdk/flutter/bin"
TARGET="${1:-macos}"

INPUT_PROJECT="${FLUTTER_PROJECT:-${Flutter_PROJECT:-}}"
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
  echo "FLUTTER_PROJECT is not set. Please set FLUTTER_PROJECT in .env." >&2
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

void main() {
  runProjectApp(project_entry.bootstrapProject());
}
EOF_ACTIVE

if [[ ! -x "$FLUTTER_BIN/flutter" ]]; then
  echo "Flutter SDK not found at $FLUTTER_BIN" >&2
  exit 1
fi

if ! command -v expect >/dev/null 2>&1; then
  echo "expect is required for watch mode but not found." >&2
  exit 1
fi

echo "[watch] device=$TARGET project=$SELECTED_PROJECT"
echo "[watch] entry=$PROJECT_ENTRY_FILE"
echo "[watch] entrypoint=$ACTIVE_TARGET"
echo "[watch] note: changing .env requires restarting this script."

export PATH="$FLUTTER_BIN:$PATH"
export ROOT_DIR
export FLUTTER_BIN
export TARGET
export ACTIVE_TARGET
export SELECTED_PROJECT

expect <<'EXPECT_EOF'
set timeout 1
set root [file normalize $env(ROOT_DIR)]
set flutter_bin $env(FLUTTER_BIN)
set target $env(TARGET)
set active_target $env(ACTIVE_TARGET)
set selected_project $env(SELECTED_PROJECT)

log_user 1

proc file_list {root} {
  set result {}

  foreach path {lib test android/app/src ios/Runner macos/Runner web} {
    set full [file join $root $path]
    if {[file exists $full]} {
      set out [exec /usr/bin/find $full -type f \
        -not -path "*/build/*" \
        -not -path "*/.dart_tool/*" \
        -not -path "*/ephemeral/*" \
        -not -path "*/.symlinks/*" \
        -print]

      foreach line [split $out "\n"] {
        if {$line ne ""} {
          lappend result $line
        }
      }
    }
  }

  foreach file {pubspec.yaml analysis_options.yaml .env} {
    set full [file join $root $file]
    if {[file exists $full]} {
      lappend result $full
    }
  }

  return [lsort -unique $result]
}

proc snapshot {root} {
  set data ""
  foreach path [file_list $root] {
    append data $path "|" [file mtime $path] "|" [file size $path] "\n"
  }
  return $data
}

spawn -noecho [file join $flutter_bin flutter] run --target $active_target --dart-define PROJECT_ID=$selected_project -d $target
set ready 0
set last_snapshot ""
set reload_cooldown_until 0

while 1 {
  expect {
    -re {Flutter run key commands\.} {
      set ready 1
      if {$last_snapshot eq ""} {
        set last_snapshot [snapshot $root]
      }
    }
    eof {
      exit [lindex [wait] 3]
    }
    timeout {
      if {$ready} {
        set current [snapshot $root]
        if {$current ne $last_snapshot && [clock milliseconds] >= $reload_cooldown_until} {
          send "r\r"
          set last_snapshot $current
          set reload_cooldown_until [expr {[clock milliseconds] + 1200}]
        }
      }
    }
  }
}
EXPECT_EOF
