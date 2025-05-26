# CPU-Only Setup Guide

This repository is configured for **CPU-only** operation on **Windows 11 Home**, optimized for stable local server deployment.

## Quick Start

**Super Easy Way:**
1. Run `quick_start.bat` - does everything automatically!

**Manual Way:**
1. **Install**: Run `start_windows.bat` and select CPU-only when prompted
2. **Setup Models**: Run `setup_models.bat` to link your existing GGUF files
3. **Configure**: Copy `CMD_FLAGS_CPU.txt` to `CMD_FLAGS.txt` for optimal CPU settings
4. **Run**: The server will be available at `http://localhost:7860`

**Network Access:**
Server automatically runs with `--listen` for LAN access:
- **Local**: http://localhost:7860
- **Other devices**: http://[your-pc-ip]:7860

## What's Excluded from This Repo

This repository excludes large folders to keep it lightweight:
- `installer_files/` - Python environment (recreated during install)
- `models/` - AI models (download separately)
- `cache/`, `loras/` - Runtime files

## CPU-Specific Optimizations

- Uses `requirements_cpu_only.txt` for minimal dependencies
- Configured for memory-efficient operation 
- Optimized for stability over speed
- Perfect for local network AI server deployment

## Your Pre-configured Models

This setup includes 5 GGUF models optimized for CPU usage:

**🚀 Fast Models:**
- `gemma-2b-it-q8_0.gguf` - Fastest responses, good for testing
- `llama-2-7b-chat.Q2_K.gguf` - Lightweight 7B model

**⚖️ Balanced (RECOMMENDED):**
- `yarn-mistral-7b-128k.Q4_K_M.gguf` - Best daily driver, 128k context

**🎯 High Quality:**
- `DarkIdol-Llama-3.1-8B-Instruct-1.2-Uncensored-BF16.gguf` - Latest architecture
- `dolphin-2.5-mixtral-8x7b.Q5_K_M.gguf` - Highest quality, mixture of experts

## Local Server Benefits

- Privacy: All processing stays on your network
- Bandwidth efficient: No external API calls
- Stable: Runs independently of internet connectivity
- Scalable: Can serve multiple devices on your LAN
