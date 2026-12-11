@echo off
setlocal
cd /d "%~dp0"
echo Starting Academic Quiz Portal Server on http://localhost:3000 ...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server\QuizServer.ps1" -RootDir "%~dp0" -Port 3000
