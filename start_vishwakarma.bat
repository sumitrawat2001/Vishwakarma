@echo off
setlocal
cd /d "%~dp0"

set "PORT=5056"
set "APP_URL=http://127.0.0.1:5056/simulation"

if not exist ".venv\Scripts\python.exe" (
    echo ERROR: Project virtual environment was not found.
    echo Create it with: python -m venv .venv
    echo Then install dependencies with: .venv\Scripts\pip.exe install -r requirements.txt
    pause
    exit /b 1
)

powershell -NoProfile -Command "$listener = Get-NetTCPConnection -LocalPort 5056 -State Listen -ErrorAction SilentlyContinue; if ($listener) { exit 10 }"
if errorlevel 10 (
    echo Vishwakarma is already running on port 5056.
    start "" "%APP_URL%"
    exit /b 0
)

echo Starting Vishwakarma on http://127.0.0.1:5056
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process '%APP_URL%'"
".venv\Scripts\python.exe" app.py

echo.
echo Vishwakarma has stopped.
pause
