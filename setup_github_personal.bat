@echo off
echo Setting up YOUR GitHub repository for text-generation-webui...
echo.

echo Step 1: Checking GitHub CLI authentication...
gh auth status
if %errorlevel% neq 0 (
    echo.
    echo You need to authenticate with GitHub first.
    echo Run this command: gh auth login
    echo Then run this script again.
    echo.
    pause
    exit /b 1
)

echo.
echo Step 2: Getting your GitHub username...
for /f "tokens=*" %%i in ('gh api user --jq .login') do set GITHUB_USER=%%i
echo Your GitHub username: %GITHUB_USER%

echo.
echo Step 3: Creating YOUR GitHub repository...
gh repo create text-generation-webui-cpu --public --description "Text Generation WebUI - CPU-only setup for Windows 11 stable local server"

echo.
echo Step 4: Changing remote origin to YOUR repository...
git remote set-url origin https://github.com/%GITHUB_USER%/text-generation-webui-cpu.git

echo.
echo Step 5: Checking what will be committed...
echo The following folders are EXCLUDED (saves ~4GB):
git status --ignored | findstr installer_files
git status --ignored | findstr models
git status --ignored | findstr cache
echo.

echo Step 6: Showing what WILL be uploaded...
git status --porcelain | wc -l
echo ^^ Number of files to be tracked

echo.
echo Step 7: Adding your custom files...
git add CMD_FLAGS_CPU.txt
git add README_CPU_SETUP.md
git add MODEL_GUIDE.md
git add setup_models.bat
git add quick_start.bat
git add setup_github_personal.bat

echo.
echo Step 8: Creating your personalized commit...
git commit -m "Personalized CPU-only setup for Windows 11

- Added CPU-specific configuration (CMD_FLAGS_CPU.txt)
- Added CPU setup guide (README_CPU_SETUP.md) 
- Configured for stable local server deployment
- Optimized for Windows 11 Home without GPU
- Large folders excluded via .gitignore (~4GB saved)"

echo.
echo Step 9: Pushing to YOUR GitHub repository...
git push -u origin main

echo.
echo SUCCESS! Your repository is now available at:
echo https://github.com/%GITHUB_USER%/text-generation-webui-cpu
echo.
echo You can now access this repo from anywhere and clone it to other machines!
pause
