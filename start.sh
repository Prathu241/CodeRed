#!/usr/bin/env bash
# MAVRYX one-command start (macOS / Linux). Needs Python 3.11+ only; the web UI is pre-built.
set -e
cd "$(dirname "$0")"
PY=${PYTHON:-python3}
if [ ! -f .env ]; then cp .env.example .env; echo ">> Created .env. Put your Agnes key in it (AGNES_API_KEY=...) and run again for live Agnes."; fi
if [ ! -d .venv ]; then "$PY" -m venv .venv; fi
. .venv/bin/activate
python -m pip install -q --upgrade pip
python -m pip install -q -e "backend[dev]"
cd backend
echo ">> MAVRYX running at http://127.0.0.1:8000  (Ctrl+C to stop)"
exec python -m uvicorn mavryx.api:create_app --factory --host 127.0.0.1 --port 8000
