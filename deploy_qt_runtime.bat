@echo off
setlocal
cd /d "%~dp0"

set QT_BIN=C:\Qt\6.11.0\mingw_64\bin

if not exist "%QT_BIN%\windeployqt.exe" (
    echo Qt deploy tool was not found at "%QT_BIN%\windeployqt.exe".
    echo Update QT_BIN in this script to match your Qt installation.
    pause
    exit /b 1
)

"%QT_BIN%\windeployqt.exe" "build\mingw\VehicleOTAUpdateManager.exe"

echo.
echo Qt runtime deployment completed.
pause
endlocal
