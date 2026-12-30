@echo off
setlocal

cd /d "%~dp0"
if errorlevel 1 exit /b 1

git pull
if errorlevel 1 exit /b 1

git submodule foreach --recursive "git pull || exit 1"
if errorlevel 1 exit /b 1
