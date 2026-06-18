Write-Host "===================================================" -ForegroundColor Cyan
Write-Host "  pi-gui Windows Installer Builder" -ForegroundColor Cyan
Write-Host "===================================================" -ForegroundColor Cyan
Write-Host ""

# Check for Git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git is not installed or not in your PATH. Please install Git from https://git-scm.com/ and try again."
    Read-Host "Press Enter to exit"
    exit 1
}

# Check for Node.js
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Error "Node.js is not installed or not in your PATH. Please install Node.js from https://nodejs.org/ and try again."
    Read-Host "Press Enter to exit"
    exit 1
}

# Check for pnpm
if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
    Write-Host "[INFO] pnpm not found in PATH. Attempting to install pnpm globally..." -ForegroundColor Yellow
    npm install -g pnpm
    if (-not (Get-Command pnpm -ErrorAction SilentlyContinue)) {
        Write-Error "Failed to install pnpm automatically. Please install it manually with 'npm install -g pnpm'."
        Read-Host "Press Enter to exit"
        exit 1
    }
}

# Clean up old clone if exists
if (Test-Path "pi-gui") {
    Write-Host "[INFO] Existing 'pi-gui' folder found." -ForegroundColor Yellow
    $choice = Read-Host "Do you want to delete it and re-clone? (Y/N)"
    if ($choice -eq "Y" -or $choice -eq "y") {
        Write-Host "[INFO] Deleting existing folder..." -ForegroundColor Yellow
        Remove-Item -Recurse -Force "pi-gui"
    } else {
        Write-Host "[INFO] Proceeding using existing folder..." -ForegroundColor Yellow
        goto BuildStep
    }
}

Write-Host "[INFO] Cloning SpookySandwich's Windows-port branch..." -ForegroundColor Green
git clone -b windows-port https://github.com/SpookySandwich/pi-gui.git
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to clone the repository."
    Read-Host "Press Enter to exit"
    exit 1
}

:BuildStep
Set-Location "pi-gui"

Write-Host "[INFO] Enabling Corepack..." -ForegroundColor Green
corepack enable

Write-Host "[INFO] Installing package dependencies (this may take a few minutes)..." -ForegroundColor Green
pnpm install
if ($LASTEXITCODE -ne 0) {
    Write-Error "pnpm install failed."
    Set-Location ..
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[INFO] Building workspace dependencies..." -ForegroundColor Green
pnpm build
if ($LASTEXITCODE -ne 0) {
    Write-Error "Build failed."
    Set-Location ..
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "[INFO] Packaging Windows installer (.exe)..." -ForegroundColor Green
pnpm --filter @pi-gui/desktop package:win
if ($LASTEXITCODE -ne 0) {
    Write-Error "Packaging failed."
    Set-Location ..
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "===================================================" -ForegroundColor Green
Write-Host "  BUILD COMPLETED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Green
Write-Host ""
Write-Host "Your Windows installer can be found in:"
Write-Host "  pi-gui\apps\desktop\dist\" -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter to exit"
Set-Location ..
