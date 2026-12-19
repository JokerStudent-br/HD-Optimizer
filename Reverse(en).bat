@echo off
title Restore Disk Optimizations
color 0C

echo ==================================================
echo  RESTORING WINDOWS SETTINGS
echo ==================================================
echo.
echo Run this script as Administrator ONLY.
echo.
pause

:: ==================================================
:: 1. Re-enable SysMain (Superfetch)
:: ==================================================
echo [1/5] Re-enabling SysMain...
sc config SysMain start= auto >nul 2>&1
sc start SysMain >nul 2>&1

:: ==================================================
:: 2. Re-enable Windows Search (Indexing)
:: ==================================================
echo [2/5] Re-enabling Windows Search...
sc config WSearch start= delayed-auto >nul 2>&1
sc start WSearch >nul 2>&1

:: ==================================================
:: 3. Restore Telemetry Settings
:: (Does not recreate deleted services)
:: ==================================================
echo [3/5] Restoring Telemetry Settings...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" ^
 /v AllowTelemetry /t REG_DWORD /d 1 /f >nul

:: ==================================================
:: 4. Restore Delivery Optimization
:: ==================================================
echo [4/5] Restoring Delivery Optimization...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" ^
 /v DODownloadMode /t REG_DWORD /d 1 /f >nul

:: ==================================================
:: 5. Re-enable Hibernation (Fast Startup)
:: ==================================================
echo [5/5] Re-enabling Hibernation...
powercfg -h on >nul

echo.
echo ==================================================
echo  RESTORATION COMPLETED!
echo ==================================================
echo.
echo Restart your computer to apply all changes.
echo.
pause
exit