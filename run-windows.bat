@echo off
cd /d "%~dp0"
npm run windows:run
if errorlevel 1 pause
