@echo off
chcp 65001 >nul
REM 🚀 Technicfile Deployment Helper Script for Windows
REM This script helps you deploy your application quickly

echo 🔧 Technicfile - Deployment Helper
echo ==================================
echo.

REM Check if git is initialized
if not exist .git (
    echo 📦 Initializing Git repository...
    git init
    git branch -M main
    echo ✅ Git initialized
) else (
    echo ✅ Git already initialized
)

REM Check for uncommitted changes
git status --short > temp_status.txt
set /p changes=<temp_status.txt
del temp_status.txt

if defined changes (
    echo.
    echo 📝 Found uncommitted changes. Committing...
    git add .
    
    echo.
    set /p commit_msg="Enter commit message (or press Enter for default): "
    
    if "%commit_msg%"=="" (
        set commit_msg=Update Technicfile System
    )
    
    git commit -m "%commit_msg%"
    echo ✅ Changes committed
) else (
    echo ✅ No uncommitted changes
)

REM Check if remote is set
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo.
    echo ⚠️  No remote repository set!
    echo.
    echo Please follow these steps:
    echo 1. Go to https://github.com/new
    echo 2. Create a new repository (e.g., 'technicfile-system'^)
    echo 3. Copy the repository URL
    echo.
    set /p repo_url="Enter your GitHub repository URL: "
    
    if defined repo_url (
        git remote add origin "%repo_url%"
        echo ✅ Remote repository set
    ) else (
        echo ❌ No URL provided. Please set it manually:
        echo    git remote add origin YOUR_REPO_URL
        pause
        exit /b 1
    )
)

REM Push to GitHub
echo.
echo 🚀 Pushing to GitHub...
git push -u origin main

if errorlevel 0 (
    echo ✅ Successfully pushed to GitHub!
    echo.
    echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    echo 🎉 Next Steps:
    echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    echo.
    echo 1️⃣  Go to: https://vercel.com
    echo 2️⃣  Click 'Sign Up' and login with GitHub
    echo 3️⃣  Click 'Add New...' → 'Project'
    echo 4️⃣  Select your repository
    echo 5️⃣  Click 'Deploy'
    echo.
    echo ⏱️  Wait 2-3 minutes and you'll get your live URL!
    echo.
    echo 📖 For detailed instructions, see: QUICK_START_AR.md
    echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
) else (
    echo ❌ Failed to push to GitHub
    echo.
    echo Common issues:
    echo • Make sure you have access to the repository
    echo • Check your GitHub authentication
    echo • Try: git push -u origin main --force (if needed^)
)

echo.
pause
