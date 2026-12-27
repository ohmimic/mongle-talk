@echo off
cd /d "%~dp0"
powershell -NoProfile -Command "try { $null=Invoke-RestMethod http://127.0.0.1:8765/model -TimeoutSec 2; exit 0 } catch { exit 1 }"
if not errorlevel 1 (
 start "" "http://127.0.0.1:8765"
 exit /b
)
start "" /b powershell -NoProfile -Command "Start-Sleep -Seconds 1; Start-Process 'http://127.0.0.1:8765'"
node server.cjs
pause
