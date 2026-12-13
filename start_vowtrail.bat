@echo off
setlocal
cd /d "%~dp0backend\vowtrail-main"
if not exist .venv (
  echo Creating Python virtual environment...
  py -m venv .venv
)
call .venv\Scripts\activate.bat
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
if errorlevel 1 (
  echo Dependency installation failed. Check your internet connection and Python installation.
  pause
  exit /b 1
)
echo.
echo VOWTRAIL is starting. Open http://127.0.0.1:8000/app/index.html
 echo API docs: http://127.0.0.1:8000/docs
 echo Press Ctrl+C to stop the server.
uvicorn main:app --reload --host 127.0.0.1 --port 8000
pause
