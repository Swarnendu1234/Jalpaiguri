#!/usr/bin/env pwsh
# Frontend and Backend startup script for PowerShell

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "Learning Platform - Setup Script" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js is installed: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Node.js is not installed!" -ForegroundColor Red
    Write-Host "Download from: https://nodejs.org/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if .env file exists
$envPath = "server\.env"
if (!(Test-Path $envPath)) {
    Write-Host ""
    Write-Host "WARNING: $envPath not found!" -ForegroundColor Yellow
    Write-Host "Creating from .env.example..."
    Copy-Item "server\.env.example" $envPath -Force
    Write-Host "Created $envPath - please update it with your credentials" -ForegroundColor Yellow
}

# Install dependencies
Write-Host ""
Write-Host "Installing frontend dependencies..." -ForegroundColor Cyan
npm install
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to install frontend dependencies" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Installing backend dependencies..." -ForegroundColor Cyan
Set-Location server
npm install
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to install backend dependencies" -ForegroundColor Red
    Set-Location ..
    Read-Host "Press Enter to exit"
    exit 1
}
Set-Location ..

Write-Host ""
Write-Host "✓ All dependencies installed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Update server\.env with your MongoDB URI and other credentials"
Write-Host "2. Run: npm run dev (in one terminal for frontend on port 5173)"
Write-Host "3. Run: cd server ; npm start (in another terminal for backend on port 3000)"
Write-Host ""
Write-Host "To deploy to Vercel:" -ForegroundColor Cyan
Write-Host "- Push to GitHub: git push origin main"
Write-Host "- Go to https://vercel.com and connect your repository"
Write-Host "- Follow the deployment guide in DEPLOYMENT_GUIDE.md"
Write-Host ""
Read-Host "Press Enter to exit"
