@echo off
title Reversao de Otimizacoes de Disco
color 0C

echo ==================================================
echo  REVERTENDO OTIMIZACOES DO WINDOWS
echo ==================================================
echo.
echo Execute SOMENTE como Administrador
echo.
pause

:: ==================================================
:: 1. Reativar SysMain (Superfetch)
:: ==================================================
echo [1/5] Reativando SysMain...
sc config SysMain start= auto >nul 2>&1
sc start SysMain >nul 2>&1

:: ==================================================
:: 2. Reativar Windows Search (Indexacao)
:: ==================================================
echo [2/5] Reativando Windows Search...
sc config WSearch start= delayed-auto >nul 2>&1
sc start WSearch >nul 2>&1

:: ==================================================
:: 3. Restaurar Telemetria
:: (nao recria servicos deletados, apenas garante padrao)
:: ==================================================
echo [3/5] Restaurando configuracoes de Telemetria...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" ^
 /v AllowTelemetry /t REG_DWORD /d 1 /f >nul

:: ==================================================
:: 4. Restaurar Otimizacao de Entrega
:: ==================================================
echo [4/5] Restaurando Otimizacao de Entrega...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DeliveryOptimization\Config" ^
 /v DODownloadMode /t REG_DWORD /d 1 /f >nul

:: ==================================================
:: 5. Reativar Hibernacao (Inicio Rapido)
:: ==================================================
echo [5/5] Reativando Hibernacao...
powercfg -h on >nul

echo.
echo ==================================================
echo  REVERSAO CONCLUIDA COM SUCESSO!
echo ==================================================
echo.
echo Reinicie o computador para aplicar tudo.
echo.
pause
exit