@echo off
cd /d D:\suno_local
start "YuE2 CUDA Engine" /min cmd /c ".\engine_win\yue-server.exe --model models\YuE2-3B-Q6_K.gguf --vae models\YuE2-Vae-F32.gguf --transcriber models\SheetSage2-Q8_0.gguf --tokenizer models\yue2-mothersuperior-realaudio-tokenizer-v4-Q8_0.gguf --max-seq 12288 --threads 12 --port 8087"
timeout /t 4 >nul
python studio.py
