#!/usr/bin/env bash
# Run Hassouna Green on this computer only.
#
#   ./deploy/run-local.sh
#
# The app listens on 127.0.0.1, so only this machine can reach it. No tunnel
# is started. Ctrl+C stops the app.
set -euo pipefail

cd "$(dirname "$0")/.."

if [ ! -x .venv/bin/python ]; then
	echo "No virtual environment found. Run: python3 -m venv .venv" >&2
	echo "and then: .venv/bin/pip install -r requirements.txt" >&2
	exit 1
fi

echo "Starting Hassouna Green for this computer only..."
echo "Open http://127.0.0.1:8501 in your browser."
echo

exec .venv/bin/python -m streamlit run 22_updated.py \
	--server.address 127.0.0.1 --server.port 8501 --server.headless true
