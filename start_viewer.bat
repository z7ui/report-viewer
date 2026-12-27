@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 伟星水电全景 · 本地服务（关闭本窗口即停止）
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
  echo 本地服务已在运行（端口 8765），正在打开查看器...
  echo 要停服务，请关闭标题为「伟星水电全景 · 本地服务」的窗口。
  start "" http://127.0.0.1:8765/viewer.html
  pause
  exit /b 0
)
echo ========================================================
echo  本地服务启动中：http://127.0.0.1:8765/viewer.html
echo  这个窗口不能关：关掉窗口 = 停掉本地服务
echo  浏览器里的查看器可以正常关；要再看就重新双击本 bat
echo ========================================================
start "" http://127.0.0.1:8765/viewer.html
%PY% -m http.server 8765 --bind 127.0.0.1
echo.
echo [服务已停止]
pause
