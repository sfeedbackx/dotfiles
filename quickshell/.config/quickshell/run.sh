#!/bin/bash
# Launch the standalone bar + notifications shell.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v quickshell >/dev/null 2>&1; then
  echo "quickshell is not installed" >&2
  exit 1
fi

exec quickshell -n -p "$DIR/shell" "$@"
