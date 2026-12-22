#!/usr/bin/env bash
# Generate app shots: run.sh [SRC_DIR] [OUT_DIR]
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
[ -x "$here/.venv/bin/python" ] || "$here/setup.sh"
exec "$here/.venv/bin/python" "$here/appshots.py" "$@"
