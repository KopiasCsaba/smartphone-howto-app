#!/usr/bin/env bash
# Create the local venv for appshots (reuses a system Pillow if present).
set -euo pipefail
cd "$(dirname "$0")"
[ -d .venv ] || python3 -m venv --system-site-packages .venv
.venv/bin/python -c "import PIL" 2>/dev/null || .venv/bin/pip install -q -r requirements.txt
