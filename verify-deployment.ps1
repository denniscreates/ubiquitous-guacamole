# PowerShell script to verify all required files exist before deployment

Write-Host "Checking required files for deployment..." -ForegroundColor Cyan

$requiredFiles = @(
    "app\layout.tsx",
    "app\page.tsx",
    "app\globals.css",
    "package.json",
    "package-lock.json",
    "next.config.js",
    "tsconfig.json",
    "vercel.json",
    "middleware.ts"
)

$requiredDirs = @(
    "app",
    "app\api",
    "components",
    "lib"
)

$allGood = $true

Write-Host ""
Write-Host "Checking files..." -ForegroundColor Yellow
foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        Write-Host "  OK $file" -ForegroundColor Green
    } else {
        Write-Host "  MISSING $file" -ForegroundColor Red
        $allGood = $false
    }
}

Write-Host ""
Write-Host "Checking directories..." -ForegroundColor Yellow
foreach ($dir in $requiredDirs) {
    if (Test-Path $dir) {
        Write-Host "  OK $dir" -ForegroundColor Green
    } else {
        Write-Host "  MISSING $dir" -ForegroundColor Red
        $allGood = $false
    }
}

if ($allGood) {
    Write-Host ""
    Write-Host "All required files and directories are present!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "1. Make sure all files are committed to git" -ForegroundColor White
    Write-Host "2. In Vercel Dashboard:" -ForegroundColor White
    Write-Host "   - Go to Project Settings -> General" -ForegroundColor Gray
    Write-Host "   - Ensure Root Directory is empty or set to /" -ForegroundColor Gray
    Write-Host "   - Framework Preset should be Next.js" -ForegroundColor Gray
    Write-Host "   - Redeploy the project" -ForegroundColor Gray
} else {
    Write-Host ""
    Write-Host "Some required files are missing. Please fix before deployment." -ForegroundColor Red
    exit 1
}
