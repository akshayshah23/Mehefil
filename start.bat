@echo off
title Daru Wala - Mehfil v6
cd /d "%~dp0"

echo.
echo Starting Daru Wala...
echo If port 8080 is already busy, the server will automatically use 8081, 8082, etc.
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1"

pause
