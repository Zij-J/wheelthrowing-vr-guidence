@echo off
setlocal
rem Run from this script's folder, switching drives if needed. `/d`
rem     %: Begins a batch-file variable expansion
rem     ~: removes surrounding quotes from the expanded value.
rem     ~: d: Expands to the drive (C:)
rem     p: Expands to the path ( \Projects\wheelthrowing_vr_guidence\)
rem     0: Represents the batch file itself.
cd /d "%~dp0"

rem /b: exit with windows opens
echo(
echo [1/3] Pulling all remotes...
call "%~dp0pull-all.bat"
if errorlevel 1 exit /b 1

rem Only commit and push submodules when they have staged changes. (`git diff`)
rem `||`: run the command on the right only if the command on the left fails
rem `$?`: exit status of most recently complete command
rem `if errorlevel 1`: 1 or higher
set "COMMIT_MESSAGE=%~1"
echo(
echo [2/3] Committing ^& pushing submodules...
git submodule foreach --recursive "git add . || exit $?; git diff --cached --quiet; result=$?; if [ $result -eq 1 ]; then git commit -m \"$COMMIT_MESSAGE\" && git push origin HEAD; elif [ $result -gt 1 ]; then exit $result; fi"
if errorlevel 1 exit /b 1

rem commit & push
echo(
echo [3/3] Committing ^& pushing main repository...
git add .
if errorlevel 1 exit /b 1

git commit -m "%~1"
if errorlevel 1 exit /b 1

git push origin HEAD
if errorlevel 1 exit /b 1
