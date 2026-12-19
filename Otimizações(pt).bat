@echo off
title Otimizacao de Windows para HD Mecanico
color 0A

echo ==================================================
echo  OTIMIZANDO WINDOWS PARA HD MECANICO
echo ==================================================
echo.
echo Execute este script SOMENTE como Administrador.
echo.
pause

:: ==================================================
:: 1. Desativar SysMain (Superfetch)
:: ==================================================
echo [1/5] Desativando SysMain (Superfetch)...
sc stop SysMain >nul 2>&1
sc config SysMain start= disabled >nul 2>&1

:: ==================================================
:: 2. Desativar Windows Search (Indexacao)
:: ==================================================
echo [2/5] Desativando Windows Search (Indexacao)...
sc stop WSearch >nul 2>&1
sc config WSearch start= disabled >nul 2>&1

:: ==================================================
:: 3. Desativar Telemetria
:: ==================================================
echo [3/5] Desativando Telemetria...
sc stop DiagTrack >nul 2>&1
sc delete DiagTrack >nul 2>&1

sc stop dmwappushservice >nul 2>&1
sc delete dmwappushservice >nul 2>&1

:: ==================================================
:: 4. Desativar Otimizacao de Entrega (P2P)
:: ==================================================
echo [4/5] Desativando Otimizacao de Entrega...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" ^
 /v DODownloadMode /t REG_DWORD /d 0 /f >nul

:: ==================================================
:: 5. Desativar Hibernacao (remove hiberfil.sys)
:: ==================================================
echo [5/5] Desativando Hibernacao...
powercfg -h off >nul

echo.
echo ==================================================
echo  OTIMIZACAO CONCLUIDA COM SUCESSO!
echo ==================================================
echo.
echo Recomendado reiniciar o computador.
echo.
pause
exit