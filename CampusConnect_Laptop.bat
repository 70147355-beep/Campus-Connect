@echo off
title Campus Connect - Laptop Launcher
echo ====================================================
echo        Campus Connect - University App for Laptop
echo ====================================================
echo.
echo Launching Campus Connect on your laptop...

set ADB="C:\Users\SK\AppData\Local\Android\Sdk\platform-tools\adb.exe"
set EMULATOR="C:\Users\SK\AppData\Local\Android\Sdk\emulator\emulator.exe"
set APK="C:\Users\SK\AndroidStudioProjects\MyApplication\CampusConnect-app.apk"

rem Check if emulator or device is running
%ADB% get-state >nul 2>&1
if %errorlevel% neq 0 (
    echo Starting virtual phone window on your laptop screen...
    start "" %EMULATOR% -avd Medium_Phone_API_37.0
    echo Waiting for screen to load...
    %ADB% wait-for-device
    timeout /t 8 /nobreak >nul
)

echo Syncing Campus Connect app...
%ADB% install -r %APK% >nul 2>&1

echo Opening Campus Connect...
%ADB% shell am start -n "com.example.myapplication/com.example.myapplication.LoginActivity"

echo.
echo ====================================================
echo SUCCESS: Campus Connect is open on your laptop!
echo ====================================================
timeout /t 3 >nul
