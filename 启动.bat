@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8899

where python >nul 2>nul
if errorlevel 1 (
  echo [X] Python not found. Please install Python 3 first, then run this file again.
  echo     Download: https://www.python.org/downloads/
  pause
  exit /b 1
)

echo.
echo   Galaxy Christmas Tree - local preview
echo   URL: http://127.0.0.1:%PORT%/
echo   Close this window to stop the server.
echo.

start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://127.0.0.1:%PORT%/'"
python -m http.server %PORT% --bind 127.0.0.1
pause
