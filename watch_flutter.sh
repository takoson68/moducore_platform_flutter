#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname "$0")" && pwd)"
FLUTTER_BIN="$ROOT_DIR/.tool/flutter-sdk/flutter/bin"
CONFIG_FILE="lib/project_build_config.dart"
TARGET="${1:-macos}"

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

if [[ ! -x "$FLUTTER_BIN/flutter" ]]; then
  echo "Flutter SDK not found at $FLUTTER_BIN" >&2
  exit 1
fi

if ! command -v expect >/dev/null 2>&1; then
  echo "expect is required for watch mode but not found." >&2
  exit 1
fi

echo "[watch] device=$TARGET project=$SELECTED_PROJECT"
echo "[watch] config=$CONFIG_FILE"
echo "[watch] entry=$PROJECT_ENTRY_FILE"
echo "[watch] entrypoint=$ACTIVE_TARGET"
echo "[watch] note: changing $CONFIG_FILE requires restarting this script."

export PATH="$FLUTTER_BIN:$PATH"
export ROOT_DIR
export FLUTTER_BIN
export TARGET
export ACTIVE_TARGET

expect <<'EXPECT_EOF'
set timeout 1
set root [file normalize $env(ROOT_DIR)]
set flutter_bin $env(FLUTTER_BIN)
set target $env(TARGET)
set active_target $env(ACTIVE_TARGET)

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

  foreach file {pubspec.yaml analysis_options.yaml lib/project_build_config.dart} {
    set full [file join $root $file]
    if {[file exists $full]} {
      lappend result $full
    }
  }

  return [lsort -unique $result]
}

proc snapshot_dict {root} {
  set d [dict create]
  foreach path [file_list $root] {
    dict set d $path "[file mtime $path]|[file size $path]"
  }
  return $d
}

proc changed_files {before after} {
  set changed {}
  foreach path [dict keys $after] {
    if {![dict exists $before $path]} {
      lappend changed $path
    } elseif {[dict get $before $path] ne [dict get $after $path]} {
      lappend changed $path
    }
  }
  return [lsort $changed]
}

spawn -noecho [file join $flutter_bin flutter] run --target $active_target -d $target

set ready 0
set started_at [clock milliseconds]
set last_snapshot [dict create]
set reload_cooldown_until 0

while 1 {
  expect {
    -re {Flutter run key commands\.} {
      set ready 1
      if {[dict size $last_snapshot] == 0} {
        set last_snapshot [snapshot_dict $root]
      }
    }
    -re {A Dart VM Service on .* is available at:} {
      if {!$ready} {
        set ready 1
        if {[dict size $last_snapshot] == 0} {
          set last_snapshot [snapshot_dict $root]
        }
      }
    }
    eof {
      exit [lindex [wait] 3]
    }
    timeout {
      if {!$ready} {
        if {[clock milliseconds] - $started_at > 10000} {
          set ready 1
          if {[dict size $last_snapshot] == 0} {
            set last_snapshot [snapshot_dict $root]
          }
          send_user "\n\[watch\] fallback: hot-reload watcher armed after startup timeout.\n"
        }
        continue
      }

      set current [snapshot_dict $root]
      set changed [changed_files $last_snapshot $current]

      if {[llength $changed] > 0 && [clock milliseconds] >= $reload_cooldown_until} {
        send "r\r"
        set last_snapshot $current
        set reload_cooldown_until [expr {[clock milliseconds] + 1200}]
        send_user "\n\[watch\] change detected -> sent hot reload (r).\n"

        set preview_limit 8
        set total [llength $changed]
        set shown [expr {$total < $preview_limit ? $total : $preview_limit}]
        for {set i 0} {$i < $shown} {incr i} {
          set p [lindex $changed $i]
          regsub "^$root/" $p "" short
          send_user "\[watch\] changed: $short\n"
        }
        if {$total > $preview_limit} {
          send_user "\[watch\] ... and [expr {$total - $preview_limit}] more files\n"
        }
      }
    }
  }
}
EXPECT_EOF
