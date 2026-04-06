# deploy.ps1 - Simple Vercel Deployment for Coral Devops
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "   CORAL DEVOPS - VERCEL DEPLOYMENT" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Hello Kai! Let's deploy your website." -ForegroundColor Green
Write-Host "Current time: $(Get-Date)" -ForegroundColor Gray
Write-Host ""

# Clean up old files
Write-Host "[1/4] Cleaning up..." -ForegroundColor Yellow
Remove-Item "vercel.json" -ErrorAction SilentlyContinue
Remove-Item ".vercel" -Recurse -Force -ErrorAction SilentlyContinue

# Check Node.js
Write-Host "[2/4] Checking Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js not installed!" -ForegroundColor Red
    Write-Host "Download from: https://nodejs.org/" -ForegroundColor Yellow
    Write-Host "Choose: Windows Installer (.msi) - LTS Version" -ForegroundColor Yellow
    exit 1
}

# Install Vercel CLI
Write-Host "[3/4] Installing Vercel CLI..." -ForegroundColor Yellow
npm install -g vercel
Write-Host "✓ Vercel CLI installed" -ForegroundColor Green

# Deploy
Write-Host "[4/4] Starting deployment..." -ForegroundColor Yellow
Write-Host ""
Write-Host "IMPORTANT: A browser will open for login." -ForegroundColor Cyan
Write-Host "Login with GitHub, GitLab, or email." -ForegroundColor Cyan
Write-Host ""
Write-Host "Press any key to continue..." -ForegroundColor Cyan
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')

Write-Host ""
Write-Host "Deploying... This may take a minute." -ForegroundColor Yellow
vercel --prod

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "   DEPLOYMENT PROCESS COMPLETE!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan