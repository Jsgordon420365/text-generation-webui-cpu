@echo off
echo Setting up model links for Text Generation WebUI...
echo.

cd /d "C:\Users\gordo\Projects\text-generation-webui\models"

echo Creating symbolic links to your existing GGUF models...
echo.

echo Linking dolphin-2.5-mixtral-8x7b.Q5_K_M.gguf...
mklink "dolphin-2.5-mixtral-8x7b.Q5_K_M.gguf" "C:\Users\gordo\llama.cpp\models\dolphin-2.5-mixtral-8x7b.Q5_K_M.gguf"

echo.
echo Linking DarkIdol-Llama-3.1-8B-Instruct-1.2-Uncensored-BF16.gguf...
mklink "DarkIdol-Llama-3.1-8B-Instruct-1.2-Uncensored-BF16.gguf" "C:\Users\gordo\llama.cpp\models\DarkIdol-Llama-3.1-8B-Instruct-1.2-Uncensored-BF16.gguf"

echo.
echo Linking llama-2-7b-chat.Q2_K.gguf...
mklink "llama-2-7b-chat.Q2_K.gguf" "C:\Users\gordo\llama.cpp\models\llama-2-7b-chat.Q2_K.gguf"

echo.
echo Linking gemma-2b-it-q8_0.gguf...
mklink "gemma-2b-it-q8_0.gguf" "C:\Users\gordo\llama.cpp\models\gemma-2b-it-q8_0.gguf"

echo.
echo Note: yarn-mistral-7b-128k.Q4_K_M.gguf is already in the models folder
echo.

echo Model setup complete!
echo.
echo Your models are now available in the WebUI dropdown:
echo - dolphin-2.5-mixtral-8x7b.Q5_K_M.gguf (8x7B mixture model)
echo - DarkIdol-Llama-3.1-8B-Instruct-1.2-Uncensored-BF16.gguf (8B instruction model)
echo - yarn-mistral-7b-128k.Q4_K_M.gguf (7B with 128k context)
echo - llama-2-7b-chat.Q2_K.gguf (7B lightweight)
echo - gemma-2b-it-q8_0.gguf (2B fast model)
echo.
pause
