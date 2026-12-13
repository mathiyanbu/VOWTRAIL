# VOWTRAIL — Clarify Before You Create

A hackathon-ready project clarification prototype built on the existing HTML/CSS/JavaScript frontend and FastAPI backend.

## Features

- **Phrase-to-Proof:** extracts five requirement groups (pages, features, content ownership, deadline, and definition of done), classifies them as confirmed / unclear / missing, and only displays source sentences actually present in the client request.
- **Decision-Ripple:** shows the delivery areas affected by each unresolved decision and offers three practical scenarios.
- **Scenario Comparison:** compare effort, deliverables, pros and cons; selected options become part of the project checklist.
- **Scope Change Monitor:** lock an immutable baseline, compare later client requests against it, and accept or reject additions without silently changing the original baseline.
- **Smart Brief Generator:** edit the executive summary, deadline and acceptance criteria; maintain a deliverables checklist; copy Markdown or print/save as PDF.
- **Persistence:** browser cache plus SQLite-backed project records when the FastAPI backend is running.
- **AI:** optional Gemini integration. Without a key or when Gemini is unavailable, the API transparently uses the rule-based engine.

## Run on Windows 10/11

1. Install Python 3.10+.
2. Open PowerShell in this project folder.
3. Run:

```powershell
cd backend\vowtrail-main
py -m venv .venv
.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
uvicorn main:app --reload --host 127.0.0.1 --port 8000
```

4. Open **http://127.0.0.1:8000/app/index.html**.
5. Open **http://127.0.0.1:8000/docs** to inspect the API.

The application runs without an API key. To enable Gemini, copy `.env.example` to `.env`, add your key to `GEMINI_API_KEY`, restart the server, and leave Analysis Engine set to Auto.

## Demo flow for judges

1. Open the workspace; the electronics e-commerce example is prefilled.
2. Click **Analyze Request** and inspect evidence-backed requirement statuses.
3. Open **Decision-Ripple** and select scenarios for unresolved decisions.
4. Open **Questions** and add client answers.
5. Open **Smart Brief**, edit/save the brief and checklist, then approve & lock the baseline.
6. Open **Scope Monitor**, use the sample change request, and accept or reject the proposed additions.
7. Refresh the browser and verify the project remains available.

## Project structure

```text
frontend/                 Existing HTML/CSS/JavaScript UI
backend/vowtrail-main/    FastAPI API, SQLite persistence, optional Gemini
```

SQLite database `vowtrail.db` is created automatically beside `main.py` on first run. Do not commit `.env` or API keys.


## Deploy to Render (public URL)

This repository includes `render.yaml` and `Dockerfile` for a one-click Render Blueprint deployment. Push this folder to a GitHub repository you control, then in Render choose **New → Blueprint** and select that repository. Render will ask you to provide `GEMINI_API_KEY`; it is optional, so leave it blank to use the deterministic rule-based analyzer. The included persistent disk stores SQLite data across restarts (the Blueprint uses a paid persistent-disk web service). After deployment, open the generated `https://<service>.onrender.com/app/index.html` URL.

For a different host, run the Dockerfile with a persistent volume mounted at `/var/data`. Do not deploy SQLite on an ephemeral filesystem if project data must survive restarts. Keep API keys in the hosting provider's environment settings, never in frontend JavaScript or committed files.
