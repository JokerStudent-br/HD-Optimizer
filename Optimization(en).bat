:: ==================================================
:: 1. Disable SysMain (Superfetch)
:: ==================================================
echo [1/5] Disabling SysMain (Superfetch)...
sc stop SysMain >nul 2>&1
sc config SysMain start= disabled >nul 2>&1

:: ==================================================
:: 2. Disable Windows Search (Indexing)
:: ==================================================
echo [2/5] Disabling Windows Search (Indexing)...
sc stop WSearch >nul 2>&1
sc config WSearch start= disabled >nul 2>&1

:: ==================================================
:: 3. Disable Telemetry
:: ==================================================
echo [3/5] Disabling Telemetry...
sc stop DiagTrack >nul 2>&1
sc delete DiagTrack >nul 2>&1

sc stop dmwappushservice >nul 2>&1
sc delete dmwappushservice >nul 2>&1

:: ==================================================
:: 4. Disable Delivery Optimization (P2P)
:: ==================================================
echo [4/5] Disabling Delivery Optimization...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" ^
 /v DODownloadMode /t REG_DWORD /d 0 /f >nul

:: ==================================================
:: 5. Disable Hibernation (removes hiberfil.sys)
:: ==================================================
echo [5/5] Disabling Hibernation...
powercfg -h off >nul

echo.
echo ==================================================
echo  OPTIMIZATION COMPLETED!
echo ==================================================
echo.
echo A system restart is recommended.
echo.
pause
exit