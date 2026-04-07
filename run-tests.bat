@echo off
setlocal

set "ROOT=%~dp0"
pushd "%ROOT%" >nul

if not "%~1"=="" (
    set "TEST_REPORTER=%~1"
)

lua54.exe tests\init.lua
set "EXIT_CODE=%ERRORLEVEL%"

popd >nul
exit /b %EXIT_CODE%
