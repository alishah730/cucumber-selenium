@echo off
REM Script to view Cucumber test reports on Windows
REM Usage: view-reports.bat

set REPORT_DIR=target\cucumber-reports\cucumber-html-reports
set MAIN_REPORT=%REPORT_DIR%\overview-features.html

echo =========================================
echo Cucumber Test Report Viewer
echo =========================================
echo.

REM Check if reports exist
if not exist "%MAIN_REPORT%" (
    echo X Reports not found!
    echo.
    echo Please generate reports first by running:
    echo   mvn clean verify
    echo.
    pause
    exit /b 1
)

echo √ Reports found!
echo.
echo Opening report in default browser...
start "" "%MAIN_REPORT%"

echo.
echo Report location: %REPORT_DIR%
echo.
pause
