#!/bin/bash

# 🚀 Technicfile Deployment Helper Script
# This script helps you deploy your application quickly

echo "🔧 Technicfile - Deployment Helper"
echo "=================================="
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing Git repository..."
    git init
    git branch -M main
    echo "✅ Git initialized"
else
    echo "✅ Git already initialized"
fi

# Check for uncommitted changes
if [[ -n $(git status -s) ]]; then
    echo ""
    echo "📝 Found uncommitted changes. Committing..."
    git add .
    
    # Ask for commit message
    echo ""
    read -p "Enter commit message (or press Enter for default): " commit_msg
    
    if [ -z "$commit_msg" ]; then
        commit_msg="Update Technicfile System - $(date '+%Y-%m-%d %H:%M:%S')"
    fi
    
    git commit -m "$commit_msg"
    echo "✅ Changes committed"
else
    echo "✅ No uncommitted changes"
fi

# Check if remote is set
if ! git remote get-url origin > /dev/null 2>&1; then
    echo ""
    echo "⚠️  No remote repository set!"
    echo ""
    echo "Please follow these steps:"
    echo "1. Go to https://github.com/new"
    echo "2. Create a new repository (e.g., 'technicfile-system')"
    echo "3. Copy the repository URL"
    echo ""
    read -p "Enter your GitHub repository URL: " repo_url
    
    if [ -n "$repo_url" ]; then
        git remote add origin "$repo_url"
        echo "✅ Remote repository set"
    else
        echo "❌ No URL provided. Please set it manually:"
        echo "   git remote add origin YOUR_REPO_URL"
        exit 1
    fi
fi

# Push to GitHub
echo ""
echo "🚀 Pushing to GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo "✅ Successfully pushed to GitHub!"
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "🎉 Next Steps:"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "1️⃣  Go to: https://vercel.com"
    echo "2️⃣  Click 'Sign Up' and login with GitHub"
    echo "3️⃣  Click 'Add New...' → 'Project'"
    echo "4️⃣  Select your repository"
    echo "5️⃣  Click 'Deploy'"
    echo ""
    echo "⏱️  Wait 2-3 minutes and you'll get your live URL!"
    echo ""
    echo "📖 For detailed instructions, see: QUICK_START_AR.md"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
else
    echo "❌ Failed to push to GitHub"
    echo ""
    echo "Common issues:"
    echo "• Make sure you have access to the repository"
    echo "• Check your GitHub authentication"
    echo "• Try: git push -u origin main --force (if needed)"
fi
