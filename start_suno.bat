@echo off
cd /d D:\suno_local
start "YuE2 CUDA Engine" /min cmd /c ".\engine_win\yue-server.exe --model models\YuE2-3B-Q8_0.gguf --vae models\YuE2-Vae-F32.gguf --max-seq 12288 --port 8087"
timeout /t 4 >nul
python studio.py
