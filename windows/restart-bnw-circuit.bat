@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0restart-bnw-circuit.ps1"
set "BNW_EXIT=%ERRORLEVEL%"
if not "%BNW_EXIT%"=="0" pause
exit /b %BNW_EXIT%
