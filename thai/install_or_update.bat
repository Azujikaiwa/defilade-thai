@echo off
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/azujikaiwa/defilade-thai/main/install.ps1 | iex"
pause
