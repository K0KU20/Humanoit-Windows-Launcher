@echo off
setlocal
cd /d "%~dp0"
title Humanoit

if not exist "package.json" (
  echo [ERROR] Put this file in the humanoit folder, next to package.json.
  goto :fail
)

where node >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Node.js not found. Install 22.12 or newer from https://nodejs.org/
  goto :fail
)
node -e "const [a,b]=process.versions.node.split('.').map(Number);process.exit(a>22||(a===22&&b>=12)?0:1)"
if errorlevel 1 (
  echo [ERROR] Node.js is too old. Version 22.12 or newer is required.
  node -v
  goto :fail
)

if exist "node_modules\.humanoit-ok" goto :assets
echo [1/3] Installing packages...
call npm ci
if errorlevel 1 goto :fail
type nul > "node_modules\.humanoit-ok"

:assets
findstr /b "HUMANOIT_PREVIEW_HOME=" ".env.local" >nul 2>nul
if not errorlevel 1 goto :run
echo [2/3] Downloading character files, about 83 MB.
echo       Press Enter to use the default folder, then type: I agree
call npm run setup:local
if errorlevel 1 goto :fail

:run
if exist "node_modules\.humanoit-cloth" goto :companion
echo.
echo Optional: cloth simulation for Companion. It needs Git and uv,
echo and downloads Python and third-party solvers.
choice /M "Set it up now"
if errorlevel 2 goto :clothdone
set "NEED="
where git >nul 2>nul || set "NEED=1"
where uv >nul 2>nul || set "NEED=1"
if not defined NEED goto :cloth
where git >nul 2>nul || winget install -e --id Git.Git
where uv >nul 2>nul || winget install -e --id astral-sh.uv
echo.
echo Close this window and run this file again to continue the setup.
goto :fail_quiet
:cloth
node "companion\windows\setup.mjs"
if errorlevel 1 (
  echo [WARN] Cloth setup failed. Humanoit will start without it.
  echo        You will be asked again next time.
  pause
  goto :companion
)
:clothdone
type nul > "node_modules\.humanoit-cloth"

:companion
powershell -NoProfile -Command "try{(New-Object Net.Sockets.TcpClient('127.0.0.1',5868)).Close();exit 0}catch{exit 1}"
if not errorlevel 1 goto :editor
start "" /b cmd /c npm run companion

:editor
echo [3/3] Starting. The browser opens when the server is ready.
echo       Keep this window open. Close it to stop Humanoit.
start "" /b powershell -NoProfile -Command "for($i=0;$i -lt 180;$i++){try{$c=New-Object Net.Sockets.TcpClient('127.0.0.1',5848);$c.Close();$u='http://localhost:5848/';try{Start-Process chrome $u -ErrorAction Stop}catch{try{Start-Process msedge $u -ErrorAction Stop}catch{Start-Process $u}};break}catch{Start-Sleep 1}}"
call npm run dev
if errorlevel 1 goto :fail
pause
exit /b 0

:fail
echo.
echo Failed. Please copy the messages above.
:fail_quiet
pause
exit /b 1
