#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────────────
#  LucioAI Briefcase — cross-desktop launcher
#  Works on macOS and Linux.  No virtual-env required; uses system Python 3.
# ──────────────────────────────────────────────────────────────────────────────
set -euo pipefail

# Resolve the folder that contains this script (works even if called from
# another directory or via a symlink)
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Prefer an activated virtual-env; fall back to any Python 3 on PATH
PYTHON="${VIRTUAL_ENV:+$VIRTUAL_ENV/bin/python3}"
if [[ -z "$PYTHON" ]]; then
    PYTHON="$(command -v python3 2>/dev/null || command -v python 2>/dev/null || true)"
fi
if [[ -z "$PYTHON" ]]; then
    echo "ERROR: Python 3 not found. Install it from https://python.org and retry." >&2
    exit 1
fi

echo ""
echo "======================================================================"
echo "  LucioAI Briefcase"
echo "  Python : $PYTHON"
echo "  Folder : $DIR"
echo "======================================================================"
echo ""

cd "$DIR"
exec "$PYTHON" app.py
