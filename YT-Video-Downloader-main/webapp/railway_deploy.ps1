# Railway Deployment Script - Automated Setup
# This script prepares your project for Railway.app deployment

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Railway.app Deployment Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Navigate to webapp directory
$webappPath = "c:\Users\sijjux\Desktop\YT-Video-Downloader-main\YT-Video-Downloader-main\webapp"
Set-Location $webappPath

Write-Host "Step 1: Checking prerequisites..." -ForegroundColor Yellow
Write-Host ""

# Check if git is installed
try {
    $gitVersion = git --version
    Write-Host "  Git installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "  ERROR: Git is not installed!" -ForegroundColor Red
    Write-Host "  Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Step 2: Verifying deployment files..." -ForegroundColor Yellow
Write-Host ""

$requiredFiles = @{
    "Procfile" = "web: gunicorn server:app"
    "runtime.txt" = "python-3.11.7"
    "requirements.txt" = "Flask, yt-dlp, gunicorn"
    ".gitignore" = "Python ignore patterns"
    "railway.json" = "Railway configuration"
}

$allFilesOk = $true
foreach ($file in $requiredFiles.Keys) {
    if (Test-Path $file) {
        Write-Host "  $file - OK" -ForegroundColor Green
    } else {
        Write-Host "  $file - MISSING!" -ForegroundColor Red
        $allFilesOk = $false
    }
}

if (-not $allFilesOk) {
    Write-Host ""
    Write-Host "ERROR: Some required files are missing!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "Step 3: Initializing Git repository..." -ForegroundColor Yellow
Write-Host ""

if (Test-Path ".git") {
    Write-Host "  Git repository already exists" -ForegroundColor Yellow
    $reinit = Read-Host "  Do you want to reinitialize? (y/N)"
    if ($reinit -eq 'y' -or $reinit -eq 'Y') {
        Remove-Item -Recurse -Force .git
        git init
        Write-Host "  Repository reinitialized" -ForegroundColor Green
    }
} else {
    git init
    Write-Host "  Git repository initialized" -ForegroundColor Green
}

Write-Host ""
Write-Host "Step 4: Adding files to Git..." -ForegroundColor Yellow
Write-Host ""

git add .
Write-Host "  Files staged for commit" -ForegroundColor Green

Write-Host ""
Write-Host "Step 5: Creating initial commit..." -ForegroundColor Yellow
Write-Host ""

git commit -m "Initial commit - YouTube Video Downloader with real-time progress"
Write-Host "  Initial commit created" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Create a GitHub repository:" -ForegroundColor White
Write-Host "   Go to: https://github.com/new" -ForegroundColor Cyan
Write-Host "   Name: youtube-video-downloader" -ForegroundColor Cyan
Write-Host "   Make it Public or Private" -ForegroundColor Cyan
Write-Host "   DO NOT initialize with README" -ForegroundColor Cyan
Write-Host ""

Write-Host "2. Connect and push to GitHub:" -ForegroundColor White
Write-Host ""
Write-Host "   Copy and run these commands:" -ForegroundColor Cyan
Write-Host ""
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/youtube-video-downloader.git" -ForegroundColor Yellow
Write-Host "   git branch -M main" -ForegroundColor Yellow
Write-Host "   git push -u origin main" -ForegroundColor Yellow
Write-Host ""

Write-Host "3. Deploy on Railway.app:" -ForegroundColor White
Write-Host "   a. Go to: https://railway.app" -ForegroundColor Cyan
Write-Host "   b. Sign up/Login with GitHub" -ForegroundColor Cyan
Write-Host "   c. Click 'New Project'" -ForegroundColor Cyan
Write-Host "   d. Select 'Deploy from GitHub repo'" -ForegroundColor Cyan
Write-Host "   e. Choose 'youtube-video-downloader'" -ForegroundColor Cyan
Write-Host "   f. Wait 2-3 minutes for deployment" -ForegroundColor Cyan
Write-Host "   g. Click 'Settings' > 'Generate Domain'" -ForegroundColor Cyan
Write-Host "   h. Your app will be live!" -ForegroundColor Cyan
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Ready to Deploy!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Your local repository is ready." -ForegroundColor Green
Write-Host "Follow the steps above to deploy to Railway." -ForegroundColor Green
Write-Host ""

Read-Host "Press Enter to exit"
