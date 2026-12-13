# Run MAVRYX on your computer

You need **Python 3.11 or newer** (python.org). Node is not needed: the web interface is already built.

## 1. Add the Agnes key (for live AI)
Copy `.env.example` to `.env` (the start script does this for you), open `.env`, and set:

    AGNES_API_KEY=your-key-here

Without a key the app still runs; Agnes features show "not configured" and you use manual entry.
Never share or commit `.env`.

## 2. Start
- **Windows:** double-click `start.bat` (or run it in Command Prompt).
- **macOS / Linux:** in a terminal in this folder run `./start.sh`.

The first start installs dependencies (1-3 minutes). Then open **http://127.0.0.1:8000**.

## 3. Optional checks
From this folder, with the virtual environment active
(`.venv\Scripts\activate` on Windows, `. .venv/bin/activate` on macOS/Linux):

    cd backend
    python -m pytest -q              # 58 tests, about 15 s
    python -m mavryx.benchmark       # re-runs the benchmark (about 1 min, no key needed)

## Docker instead
With Docker Desktop: `docker compose up --build`, then open http://localhost:8000.

## Reset the demo
Stop the server and delete `backend/mavryx.db` to start with an empty drill history.
