#!/bin/zsh

set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname "$0")" && pwd)"
FLUTTER_BIN="$ROOT_DIR/.tool/flutter-sdk/flutter/bin"
ENV_FILE="$ROOT_DIR/.env"
TARGET="${1:-macos}"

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

if [[ ! -x "$FLUTTER_BIN/flutter" ]]; then
  echo "Flutter SDK not found at $FLUTTER_BIN" >&2
  exit 1
fi

if ! command -v expect >/dev/null 2>&1; then
  echo "expect is required for watch mode but not found." >&2
  exit 1
fi

echo "[watch] device=$TARGET project=$SELECTED_PROJECT"
echo "[watch] entrypoint=$ACTIVE_TARGET"
echo "[watch] note: changing FLUTTER_PROJECT requires restarting this script."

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

  foreach file {pubspec.yaml analysis_options.yaml .env} {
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
