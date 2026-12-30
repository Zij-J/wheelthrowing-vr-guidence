@echo off
setlocal

rem Stage changes in this submodule and stop if staging fails.
git add .
if errorlevel 1 exit /b 1

rem Check for staged changes without printing the diff.
git diff --cached --quiet
if errorlevel 2 exit /b 1
if not errorlevel 1 exit /b 0

git commit -m "%~1"
if errorlevel 1 exit /b 1

git push origin HEAD
if errorlevel 1 exit /b 1
