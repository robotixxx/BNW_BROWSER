@echo off
setlocal
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0start-bnw-browser.ps1"
set "BNW_EXIT=%ERRORLEVEL%"
if not "%BNW_EXIT%"=="0" pause
exit /b %BNW_EXIT%
