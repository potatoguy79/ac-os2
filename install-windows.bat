@echo off
title AC OS2 for the Rabbit R1
if not exist "%~dp0files\install.ps1" (
  echo.
  echo   You opened this from inside the ZIP. Close this window, right-click the ZIP,
  echo   choose "Extract All", and open install-windows from the new folder.
  echo.
  pause
  exit /b
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0files\install.ps1"
echo.
pause
