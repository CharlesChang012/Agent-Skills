#!/bin/bash
# Agent-Skills GitHub Setup Script
# Run this once in Terminal: bash ~/Desktop/Agent-Skills/setup.sh

set -e

REPO_DIR="$HOME/Desktop/Agent-Skills"
GITHUB_USER="CharlesChang012"
REPO_NAME="Agent-Skills"

echo "🚀 Setting up Agent-Skills git repo..."

cd "$REPO_DIR"

# Initialize git with main branch
git init -b main

# Configure identity (update if you use a different email for GitHub)
git config user.name "$GITHUB_USER"
git config user.email "pohsun@umich.edu"

# Stage and commit
git add .
git commit -m "Initial commit: Add README and .gitignore"

echo "✅ Local git repo ready."

# Create GitHub repo and push using gh CLI
if command -v gh &> /dev/null; then
    echo "📡 Creating GitHub repo with gh CLI..."
    gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
    echo "✅ GitHub repo created and pushed!"
    echo "🔗 https://github.com/$GITHUB_USER/$REPO_NAME"
else
    echo ""
    echo "⚠️  'gh' CLI not found. To finish setup, run these commands:"
    echo ""
    echo "   git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git"
    echo "   git push -u origin main"
    echo ""
    echo "   (Make sure you've created the repo on github.com first)"
fi

# Remove this setup script after successful run
rm -- "$0"
echo "🎉 Done! Setup script removed."
