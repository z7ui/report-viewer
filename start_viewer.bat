@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "PY="
for %%P in (
  "%USERPROFILE%\.workbuddy\binaries\python\envs\default\Scripts\python.exe"
  "%USERPROFILE%\.workbuddy\binaries\python\versions\3.13.12\python.exe"
  "%LOCALAPPDATA%\Programs\Python\Python313\python.exe"
  "%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
  "%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
  "C:\Python313\python.exe"
) do (
  if exist %%~P if not defined PY set "PY=""%%~P"""
)
if not defined PY (
  py -3 -c "import sys" >nul 2>&1 && set "PY=py -3"
)
if not defined PY (
  python -c "import sys" >nul 2>&1 && set "PY=python"
)
if not defined PY (
  echo [ERROR] 未找到可用的 Python 3，请先安装 Python 并加入 PATH。
  pause
  exit /b 1
)
%PY% -c "import http.server" >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Python 不可用：%PY%
  pause
  exit /b 1
)
netstat -ano | findstr ":8765" | findstr "LISTENING" >nul
if not errorlevel 1 (
  echo 本地服务已在运行，直接打开查看器...
  start "" http://127.0.0.1:8765/viewer.html
  exit /b 0
)
start "VASEN-REPORT" /MIN %PY% -m http.server 8765 --bind 127.0.0.1
ping -n 3 127.0.0.1 >nul
start "" http://127.0.0.1:8765/viewer.html
