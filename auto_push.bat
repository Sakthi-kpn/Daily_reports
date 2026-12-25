@echo off
rem Commits and pushes ONLY index.html of the daily sales dashboard. Safe to double-click.
setlocal
cd /d "%~dp0"
set GIT_TERMINAL_PROMPT=0
set "LOG=history\auto_push.log"
set "GIT="
for /f "delims=" %%G in ('where git 2^>nul') do if not defined GIT set "GIT=%%G"
if not defined GIT if exist "%ProgramFiles%\Git\cmd\git.exe" set "GIT=%ProgramFiles%\Git\cmd\git.exe"
if not defined GIT for /d %%D in ("%LOCALAPPDATA%\GitHubDesktop\app-*") do if exist "%%D\resources\app\git\cmd\git.exe" set "GIT=%%D\resources\app\git\cmd\git.exe"
if not defined GIT (
  echo %date% %time% FAILED: git was not found>>"%LOG%"
  exit /b 1
)
"%GIT%" diff --quiet HEAD -- index.html
if errorlevel 1 (
  "%GIT%" commit -m "Daily sales dashboard update" -- index.html >>"%LOG%" 2>&1
  if errorlevel 1 (
    echo %date% %time% FAILED: commit did not work>>"%LOG%"
    exit /b 1
  )
)
"%GIT%" push origin main >>"%LOG%" 2>&1
if errorlevel 1 (
  echo %date% %time% FAILED: push did not work, use GitHub Desktop>>"%LOG%"
  exit /b 1
)
echo %date% %time% OK>>"%LOG%"
exit /b 0
