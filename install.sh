#!/usr/bin/env bash
# Compatibility entry point. Python performs exclusive copies and never merges.
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if command -v python3 >/dev/null 2>&1; then
  exec python3 "$SCRIPT_DIR/scripts/install.py" "$@"
else
  exec python "$SCRIPT_DIR/scripts/install.py" "$@"
fi
