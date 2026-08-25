@echo off
setlocal

echo ==========================================
echo       HTML DEPLOYMENT STARTED
echo ==========================================

set "SOURCE=%~dp0"
set "DESTINATION=D:\Jenkinssss\deployed"

echo Source:
echo %SOURCE%

echo Destination:
echo %DESTINATION%

if not exist "%DESTINATION%" (
    echo Creating destination directory...
    mkdir "%DESTINATION%"
)

echo.
echo Copying latest code...

robocopy "%SOURCE%" "%DESTINATION%" /E /XD ".git" ".git@*" /XF "deploy.bat" "Jenkinsfile" "deploy-exclude.txt"

if %ERRORLEVEL% LEQ 7 (
    echo.
    echo ==========================================
    echo       HTML DEPLOYMENT COMPLETED
    echo ==========================================
    exit /b 0
) else (
    echo.
    echo ==========================================
    echo       HTML DEPLOYMENT FAILED
    echo ==========================================
    exit /b 1
)