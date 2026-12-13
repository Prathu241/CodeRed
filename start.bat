@echo off
REM MAVRYX one-command start (Windows). Needs Python 3.11+ only; the web UI is pre-built.
cd /d "%~dp0"
if not exist .env (copy .env.example .env >nul & echo ^>^> Created .env. Put your Agnes key in it ^(AGNES_API_KEY=...^) and run again for live Agnes.)
if not exist .venv (py -3 -m venv .venv || python -m venv .venv)
call .venv\Scripts\activate.bat
python -m pip install -q --upgrade pip
python -m pip install -q -e "backend[dev]"
cd backend
echo ^>^> MAVRYX running at http://127.0.0.1:8000  (Ctrl+C to stop)
python -m uvicorn mavryx.api:create_app --factory --host 127.0.0.1 --port 8000
