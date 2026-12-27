@echo off
cd /d "%~dp0"
start "LOCAL-VIEWER" /MIN python -m http.server 8765 --bind 127.0.0.1
ping -n 2 127.0.0.1 >nul
start "" http://127.0.0.1:8765/viewer.html
