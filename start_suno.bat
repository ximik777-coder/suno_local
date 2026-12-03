@echo off
title Suno Local Launcher
cd /d D:\suno_local

netstat -ano | findstr /C:":8087" | findstr /C:"LISTENING" >nul
if not errorlevel 1 goto engine_ok

echo [Launcher] Starting engine on port 8087...
start "YuE2 CUDA Engine" /min cmd /c ".\engine_win\yue-server.exe --model models\YuE2-3B-Q8_0.gguf --vae models\YuE2-Vae-F32.gguf --tokenizer models\yue2-mothersuperior-realaudio-tokenizer-v4-Q8_0.gguf --max-seq 12288 --port 8087"

:engine_ok
netstat -ano | findstr /C:":8088" | findstr /C:"LISTENING" >nul
if not errorlevel 1 (
    echo [Launcher] Studio already running - opening browser...
    start "" http://127.0.0.1:8088
    timeout /t 3 >nul
    exit /b 0
)

echo [Launcher] Starting studio on port 8088...
start "Suno Local Studio" cmd /c "python studio.py || (echo. & echo [Launcher] Python failed - check that python is installed and in PATH & pause)"
timeout /t 3 >nul
exit /b 0
