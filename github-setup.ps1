#!/usr/bin/env pwsh
# Script to initialize git and push to GitHub

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "GitHub Setup Script" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check if git is installed
try {
    $gitVersion = git --version
    Write-Host "✓ Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Git is not installed!" -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Enter your GitHub repository URL:" -ForegroundColor Yellow
Write-Host "Format: https://github.com/YOUR_USERNAME/YOUR_REPO.git"
Write-Host ""
$repoUrl = Read-Host "Repository URL"

if ([string]::IsNullOrWhiteSpace($repoUrl)) {
    Write-Host "ERROR: Repository URL cannot be empty" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Initializing git repository..." -ForegroundColor Cyan

# Initialize git
git init
git add .
git commit -m "Initial commit: Premium Learning Platform"

# Add remote
git remote add origin $repoUrl

# Check if main branch exists, create if not
$branch = git rev-parse --abbrev-ref HEAD
if ($branch -ne "main") {
    git branch -M main
    Write-Host "✓ Created main branch" -ForegroundColor Green
}

# Push to GitHub
Write-Host ""
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✓ Successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "1. Go to https://vercel.com/dashboard"
    Write-Host "2. Click 'Add New Project'"
    Write-Host "3. Connect your GitHub repository"
    Write-Host "4. Follow DEPLOYMENT_GUIDE.md for environment setup"
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "ERROR: Failed to push to GitHub" -ForegroundColor Red
    Write-Host "Make sure:" -ForegroundColor Yellow
    Write-Host "- You have an SSH key or GitHub token configured"
    Write-Host "- The repository URL is correct"
    Write-Host "- You have internet connectivity"
    Write-Host ""
}

Read-Host "Press Enter to exit"
