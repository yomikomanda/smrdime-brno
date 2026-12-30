@echo off
title Starting server...

cd /d "%~dp0latest"

start "Server log" cmd /c "python -m http.server 8000 --bind 0.0.0.0"

:WAIT
timeout /t 1 /nobreak >nul
curl -s -o nul http://127.0.0.1:8000
if errorlevel 1 goto WAIT

start "" http://localhost:8000

exit
