@echo off
setlocal EnableDelayedExpansion
title GTA VI - larp-amd v9 Universal (4.6.1 + x86-64-v3 Fat LTO + mimalloc + SUBMIT_AHEAD_MERGE)

rem ============================================================================
rem Configuracion del usuario (edita GAME_EXE con la ruta de tu juego)
rem ============================================================================
set "GAME_EXE=G:\Grand Theft Auto VI\_game\game_scarlett_master.exe"
set "CONSOLE_MODE=series-x"

rem Opcional: descomenta y apunta a tus carpetas si usas FSR / XeSS FG
rem set "LARP_FSR_PATH=C:\ruta\a\fidelityfx-2.4.0"
rem set "LARP_FSR_VERSION=3"
rem set "LARP_XESS_PATH=C:\ruta\a\xess"
rem set "LARP_XESS_FG=2"

rem ============================================================================
rem Autoajuste de hilos segun CPU (compatible con 6C/12T, 8C/16T y 12C+)
rem ============================================================================
set "SUBRENDER=5"
if %NUMBER_OF_PROCESSORS% GEQ 16 set "SUBRENDER=6"
if %NUMBER_OF_PROCESSORS% GEQ 20 set "SUBRENDER=7"

cd /d "%~dp0"

set LARP_CORES=free
set LARP_SUBRENDER_WORKERS=%SUBRENDER%
set LARP_DSTORAGE_WORKERS=4
set LARP_OPT_FENCE_WAIT=0
set LARP_DIRTY_4K=0

rem Anti-tirones CPU/GPU (v9)
set LARP_BUFFER_AHEAD=0
set LARP_SUBMIT_AHEAD=1
set LARP_SUBMIT_AHEAD_MERGE=1

rem Audio ligero sin cortes
set LARP_AUDIO_ASYNC=1
set LARP_AUDIO_OFFLOAD=0
set LARP_AUDIO_PRIORITY=0
set LARP_SOUND_THREADS=0
set LARP_XMA_PRIORITY=2
set LARP_AUDIO_BUFFER_MS=60
set LARP_XMA_HOLD_MS=50
set LARP_XMA_CARRY=1
set LARP_XMA_REFILL=1
set LARP_DSP_ASYNC=0
set LARP_DSP_CONVOLVE=1
set LARP_DSP_GAIN=0.8
set LARP_DSP_MAX_PARTITIONS=4
set LARP_AUDIO_LOCK=1

set LARP_HELPER_PRIORITY=0
set LARP_PIPELINE_BACKGROUND_THREADS=1
set LARP_PIPELINE_WAIT_MS=2
set LARP_UPSCALER_AUTO_EXPOSURE=1

if not exist "%GAME_EXE%" (
    echo [ERROR] No se encontro GAME_EXE: "%GAME_EXE%"
    echo Edita Play-Larp-v9.bat y pon la ruta correcta de game_scarlett_master.exe
    pause
    exit /b 1
)

echo Lanzando larp.exe (CPU hilos logicos=%NUMBER_OF_PROCESSORS%, SUBRENDER=%SUBRENDER%)...
"%~dp0larp.exe" run "%GAME_EXE%" --execute --console %CONSOLE_MODE%
echo.
echo [Codigo de salida: %ERRORLEVEL%]
pause
