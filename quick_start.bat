@echo off
echo Text Generation WebUI - Quick Start for CPU + Network Access
echo ============================================================
echo.

echo Step 1: Setting up model links...
call setup_models.bat

echo.
echo Step 2: Copying CPU configuration...
copy CMD_FLAGS_CPU.txt CMD_FLAGS.txt
echo CPU configuration applied!

echo.
echo Step 3: Starting WebUI with network access...
echo.
echo WebUI will be accessible from:
echo - This PC: http://localhost:7860
echo - Other devices: http://[your-pc-ip]:7860
echo.
echo Available models:
echo - yarn-mistral-7b-128k (RECOMMENDED - balanced speed/quality)
echo - gemma-2b-it (FASTEST - for quick tasks)
echo - DarkIdol-Llama-3.1-8B (HIGH QUALITY - latest architecture)
echo - llama-2-7b-chat (LIGHTWEIGHT - good general use)
echo - dolphin-mixtral-8x7b (BEST QUALITY - slowest, high RAM)
echo.

pause
echo Starting WebUI...
call start_windows.bat
