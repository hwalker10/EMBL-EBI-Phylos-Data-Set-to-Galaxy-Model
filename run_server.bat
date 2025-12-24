@echo off
REM Open Cannabis Galaxy - local server launcher

cd /d %~dp0

REM Start server in a new window (so this script can continue)
start "Galaxy server" cmd /k python -m http.server 8000

REM Give it a moment, then open the app
timeout /t 1 >nul
start "" "http://localhost:8000/index.html"
