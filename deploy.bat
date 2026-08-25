@echo off
setlocal

echo ==========================================
echo       HTML DEPLOYMENT STARTED
echo ==========================================

set "SOURCE=C:\Users\kavya.s1\.jenkins\workspace\pip-test"
set "DESTINATION=D:\Jenkinssss\deployed"

echo Source: %SOURCE%
echo Destination: %DESTINATION%
echo.
echo Copying latest code...
echo.

if not exist "%DESTINATION%" mkdir "%DESTINATION%"

robocopy "%SOURCE%" "%DESTINATION%" /E /XD ".git" /XF "deploy.bat" "Jenkinsfile" "deploy-exclude.txt"

if errorlevel 8 (
    echo.
    echo ==========================================
    echo       HTML DEPLOYMENT FAILED
    echo ==========================================
    exit /b 1
)

echo.
echo ==========================================
echo       HTML DEPLOYMENT COMPLETED
echo ==========================================
exit /b 0