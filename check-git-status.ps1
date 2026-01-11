# Check what files are tracked in git

Write-Host "Checking git repository status..." -ForegroundColor Cyan
Write-Host ""

# Check if this is a git repository
if (-not (Test-Path ".git")) {
    Write-Host "WARNING: This is not a git repository!" -ForegroundColor Red
    Write-Host "Initialize git with: git init" -ForegroundColor Yellow
    Write-Host ""
    exit 1
}

Write-Host "Checking if app directory is tracked..." -ForegroundColor Yellow
$appFiles = git ls-files app/ 2>&1

if ($appFiles -and $appFiles.Count -gt 0 -and $appFiles[0] -notmatch "fatal") {
    Write-Host "OK: app directory is tracked in git" -ForegroundColor Green
    Write-Host "  Found $($appFiles.Count) files in app/" -ForegroundColor Gray
    Write-Host ""
    Write-Host "First few files:" -ForegroundColor Gray
    $appFiles | Select-Object -First 5 | ForEach-Object { Write-Host "  $_" -ForegroundColor Gray }
} else {
    Write-Host "ERROR: app directory is NOT tracked in git!" -ForegroundColor Red
    Write-Host ""
    Write-Host "To fix this, run:" -ForegroundColor Yellow
    Write-Host "  git add app/" -ForegroundColor White
    Write-Host "  git commit -m Add app directory" -ForegroundColor White
    Write-Host "  git push" -ForegroundColor White
    Write-Host ""
}

Write-Host ""
Write-Host "Checking other important files..." -ForegroundColor Yellow
$importantFiles = @("package.json", "next.config.js", "tsconfig.json", "middleware.ts", "vercel.json")
foreach ($file in $importantFiles) {
    $tracked = git ls-files $file 2>&1
    if ($tracked -and $tracked[0] -notmatch "fatal") {
        Write-Host "  OK $file" -ForegroundColor Green
    } else {
        Write-Host "  MISSING $file - NOT tracked!" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Checking for untracked files..." -ForegroundColor Yellow
$untracked = git status --porcelain 2>&1
if ($untracked -and $untracked.Count -gt 0) {
    Write-Host "Untracked/modified files:" -ForegroundColor Yellow
    $untracked | ForEach-Object { Write-Host "  $_" -ForegroundColor Gray }
    Write-Host ""
    Write-Host "To add all files:" -ForegroundColor Yellow
    Write-Host "  git add ." -ForegroundColor White
    Write-Host "  git commit -m Add all files" -ForegroundColor White
    Write-Host "  git push" -ForegroundColor White
} else {
    Write-Host "  OK: All files are tracked" -ForegroundColor Green
}
