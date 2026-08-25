@echo off
setlocal EnableExtensions

echo ==========================================
echo       HTML DEPLOYMENT STARTED
echo ==========================================

set "SOURCE=%~dp0"
set "DESTINATION=D:\Jenkinssss\deployed"

echo Source:
echo %SOURCE%

echo Destination:
echo %DESTINATION%

echo.

REM Create destination if it does not exist
if not exist "%DESTINATION%" (
    echo Creating destination directory...
    mkdir "%DESTINATION%"
)

echo Copying latest code...
echo.

robocopy "%SOURCE%" "%DESTINATION%" /E /XD ".git" /XF "deploy.bat" "Jenkinsfile" "deploy-exclude.txt"

set "RC=%ERRORLEVEL%"

echo.

if %RC% LEQ 7 (
    echo ==========================================
    echo       HTML DEPLOYMENT COMPLETED
    echo ==========================================
    echo Robocopy exit code: %RC%
    echo ==========================================
    exit /b 0
) else (
    echo ==========================================
    echo       HTML DEPLOYMENT FAILED
    echo ==========================================
    echo Robocopy exit code: %RC%
    echo ==========================================
    exit /b 1
)