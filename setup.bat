@echo off
REM Frontend and Backend startup script for Windows

echo.
echo ================================
echo Learning Platform - Setup Script
echo ================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Download from: https://nodejs.org/
    pause
    exit /b 1
)

echo ✓ Node.js is installed

REM Check if .env file exists
if not exist "server\.env" (
    echo.
    echo WARNING: server\.env not found!
    echo Creating from .env.example...
    copy "server\.env.example" "server\.env"
    echo Created server\.env - please update it with your credentials
)

REM Install dependencies
echo.
echo Installing frontend dependencies...
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install frontend dependencies
    pause
    exit /b 1
)

echo.
echo Installing backend dependencies...
cd server
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install backend dependencies
    cd ..
    pause
    exit /b 1
)
cd ..

echo.
echo ✓ All dependencies installed successfully!
echo.
echo Next steps:
echo 1. Update server\.env with your MongoDB URI and other credentials
echo 2. Run: npm run dev (in one terminal for frontend on port 5173)
echo 3. Run: cd server && npm start (in another terminal for backend on port 3000)
echo.
echo To deploy to Vercel:
echo - Push to GitHub: git push origin main
echo - Go to https://vercel.com and connect your repository
echo - Follow the deployment guide in DEPLOYMENT_GUIDE.md
echo.
pause
