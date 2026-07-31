@echo off
title PIDDP Workstation
cd /d "%~dp0"

REM Check if node_modules exists, if not install
if not exist "node_modules" (
    echo [PIDDP] Installing dependencies for the first time...
    call npm install
    echo.
)

echo ============================================
echo   PIDDP Workstation - Starting...
echo   Opening http://localhost:3000 in browser
echo ============================================
echo.

REM Open the browser after a short delay (2 seconds)
start "" cmd /c "timeout /t 3 /nobreak >nul && start http://localhost:3000"

REM Start the dev server (this blocks until Ctrl+C)
call npm run dev
