@echo off
rem Removes the Defilade Thai mod (XRL-8). Run from the game folder.
cd /d "%~dp0"
if exist "xrl8_thai\bootstrap.gd" (
  del /q "hid.dll" 2>nul
  rmdir /s /q "xrl8_thai"
  echo Thai mod removed.
) else (
  echo Thai mod not found in this folder.
)
pause
