@echo off
cd /d "%~dp0"
start "" http://localhost:8000
py -m http.server 8000
if errorlevel 1 (
  echo.
  echo Python launcher "py" was not found. Try installing Python 3 or run: python -m http.server 8000
  pause
)
