#!/bin/bash
# Launch StreamDiffusion realtime img2img on macOS (Apple Silicon / MPS).
#
# Differs from run_mac.sh: it does NOT edit main.py in place, and it lets you
# opt into fully-offline model loading (use only locally-cached weights) by
# exporting HF_HUB_OFFLINE=1 before running.
#
# Open http://localhost:7860 once it prints "Uvicorn running".
set -e
cd "$(dirname "$0")"

# Free port 7860 if a previous run is still listening.
lsof -ti:7860 | xargs kill -9 2>/dev/null || true

# Make the repo's `streamdiffusion` importable without installing.
export PYTHONPATH="$(cd ../.. && pwd):${PYTHONPATH:-}"

exec python main.py --taesd --acceleration none --debug
