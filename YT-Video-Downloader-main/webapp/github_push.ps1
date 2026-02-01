# GitHub Repository Setup Script
# This script will help you create and push to your GitHub repository

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GitHub Repository Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "IMPORTANT: Before running this script, you need to:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Go to: https://github.com/new" -ForegroundColor White
Write-Host "2. Repository name: yt-downloader-fixed-version" -ForegroundColor White
Write-Host "3. Description: Professional YouTube video downloader with real-time progress" -ForegroundColor White
Write-Host "4. Choose Public or Private" -ForegroundColor White
Write-Host "5. DO NOT check 'Initialize with README'" -ForegroundColor White
Write-Host "6. Click 'Create repository'" -ForegroundColor White
Write-Host ""

$continue = Read-Host "Have you created the repository on GitHub? (y/N)"

if ($continue -ne 'y' -and $continue -ne 'Y') {
    Write-Host ""
    Write-Host "Please create the repository first, then run this script again." -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit
}

Write-Host ""
Write-Host "Great! Now let's push your code..." -ForegroundColor Green
Write-Host ""

# Navigate to webapp directory
$webappPath = "c:\Users\sijjux\Desktop\YT-Video-Downloader-main\YT-Video-Downloader-main\webapp"
Set-Location $webappPath

Write-Host "Step 1: Checking Git status..." -ForegroundColor Yellow
git status

Write-Host ""
Write-Host "Step 2: Adding remote repository..." -ForegroundColor Yellow

# Remove existing remote if any
git remote remove origin 2>$null

# Add new remote
git remote add origin https://github.com/sijjux/yt-downloader-fixed-version.git
Write-Host "  Remote added: https://github.com/sijjux/yt-downloader-fixed-version.git" -ForegroundColor Green

Write-Host ""
Write-Host "Step 3: Setting branch to main..." -ForegroundColor Yellow
git branch -M main
Write-Host "  Branch renamed to main" -ForegroundColor Green

Write-Host ""
Write-Host "Step 4: Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "  (You may need to authenticate in your browser)" -ForegroundColor Cyan
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "  SUCCESS!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Your code has been pushed to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Repository URL:" -ForegroundColor Yellow
    Write-Host "https://github.com/sijjux/yt-downloader-fixed-version" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "1. Visit your repository on GitHub" -ForegroundColor White
    Write-Host "2. Deploy to Railway.app (https://railway.app)" -ForegroundColor White
    Write-Host "3. Your app will be live in minutes!" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "  Push Failed" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Possible issues:" -ForegroundColor Yellow
    Write-Host "1. Repository doesn't exist - create it at https://github.com/new" -ForegroundColor White
    Write-Host "2. Authentication failed - try again and complete browser login" -ForegroundColor White
    Write-Host "3. Wrong repository name - check the URL" -ForegroundColor White
    Write-Host ""
}

Write-Host ""
Read-Host "Press Enter to exit"
