# Your GGUF Models - Performance Guide

## Available Models (CPU Performance Ranked)

### 🚀 **Fast Models** (Good for testing/quick responses)
- **gemma-2b-it-q8_0.gguf** (2B parameters)
  - Fastest responses
  - Good for simple tasks
  - Lowest RAM usage (~3GB)

- **llama-2-7b-chat.Q2_K.gguf** (7B parameters, heavy quantization)
  - Very fast for 7B model
  - Good general conversation
  - Moderate RAM usage (~4GB)

### ⚖️ **Balanced Models** (Best quality/speed ratio)
- **yarn-mistral-7b-128k.Q4_K_M.gguf** (7B parameters)
  - **RECOMMENDED FOR DAILY USE**
  - Excellent 128k context window
  - Good balance of speed and quality
  - RAM usage (~6GB)

### 🎯 **High Quality Models** (Best responses, slower)
- **DarkIdol-Llama-3.1-8B-Instruct-1.2-Uncensored-BF16.gguf** (8B parameters)
  - Latest Llama 3.1 architecture
  - Excellent instruction following
  - Higher RAM usage (~8GB)

- **dolphin-2.5-mixtral-8x7b.Q5_K_M.gguf** (8x7B mixture model)
  - **HIGHEST QUALITY** but slowest
  - Mixture of Experts architecture
  - Excellent for complex tasks
  - High RAM usage (~12GB+)

## CPU Performance Tips

1. **Start with yarn-mistral-7b-128k** - best all-around choice
2. **Use gemma-2b** for quick testing/simple tasks
3. **Save dolphin-mixtral** for complex/important tasks
4. **Monitor RAM usage** - Windows Task Manager shows memory consumption

## Network Access

With `--listen --listen-host 0.0.0.0`, your server will be accessible from:
- **Local PC**: http://localhost:7860
- **Other devices on LAN**: http://[your-pc-ip]:7860
- **Find your IP**: Run `ipconfig` in Command Prompt

## Model Loading Tips

- **First load takes longer** (model needs to load into RAM)
- **Subsequent responses are faster**
- **Switch models via dropdown** in WebUI
- **Context window matters** - yarn-mistral has 128k tokens (very long conversations)
