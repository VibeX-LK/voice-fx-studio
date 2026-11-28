@echo off
cd /d "%~dp0"
where py >nul 2>&1
if %errorlevel% equ 0 (
  start "Voice FX local server" cmd /k py -3 -m http.server 8000 --bind 127.0.0.1
) else (
  where python >nul 2>&1
  if errorlevel 1 (
    echo Python 3 not found. Open index.html directly or install Python 3.
    pause
    exit /b 1
  )
  start "Voice FX local server" cmd /k python -m http.server 8000 --bind 127.0.0.1
)
timeout /t 2 /nobreak >nul
start "" http://localhost:8000
