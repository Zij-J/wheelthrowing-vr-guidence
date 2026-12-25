@echo off
rem Run from this script's folder, switching drives if needed.
cd /d "%~dp0"

git submodule foreach "git add . && git diff --cached --quiet || git commit -m '%~1'"
rem /b: exit without closing the command prompt window
if errorlevel 1 exit /b 1

git add .
git commit -m "%~1"
if errorlevel 1 exit /b 1

git submodule foreach "git push origin HEAD"
if errorlevel 1 exit /b 1

git push origin HEAD
if errorlevel 1 exit /b 1
