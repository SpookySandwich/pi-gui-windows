@echo off
setlocal enabledelayedexpansion
title pi-gui Windows Builder

echo ===================================================
echo   pi-gui Windows Installer Builder
echo ===================================================
echo.

:: Check for Git
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed or not in your PATH.
    echo Please install Git from https://git-scm.com/ and try again.
    pause
    exit /b 1
)

:: Check for Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed or not in your PATH.
    echo Please install Node.js from https://nodejs.org/ and try again.
    pause
    exit /b 1
)

:: Check for pnpm
where pnpm >nul 2>nul
if %errorlevel% neq 0 (
    echo [INFO] pnpm not found in PATH. Attempting to install pnpm globally...
    call npm install -g pnpm
    where pnpm >nul 2>nul
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to install pnpm automatically. Please install it manually with "npm install -g pnpm".
        pause
        exit /b 1
    )
)

:: Clean up old clone if exists
if exist pi-gui (
    echo [INFO] Existing "pi-gui" folder found.
    set /p choice="Do you want to delete it and re-clone? (Y/N): "
    if /i "!choice!"=="Y" (
        echo [INFO] Deleting existing folder...
        rmdir /s /q pi-gui
    ) else (
        echo [INFO] Proceeding using existing folder...
        goto build_step
    )
)

echo [INFO] Cloning SpookySandwich's Windows-port branch...
git clone -b windows-port https://github.com/SpookySandwich/pi-gui.git
if %errorlevel% neq 0 (
    echo [ERROR] Failed to clone the repository.
    pause
    exit /b 1
)

:build_step
cd pi-gui

echo [INFO] Enabling Corepack...
call corepack enable

echo [INFO] Installing package dependencies (this may take a few minutes)...
call pnpm install
if %errorlevel% neq 0 (
    echo [ERROR] pnpm install failed.
    pause
    exit /b 1
)

echo [INFO] Building workspace dependencies...
call pnpm build
if %errorlevel% neq 0 (
    echo [ERROR] Build failed.
    pause
    exit /b 1
)

echo [INFO] Packaging Windows installer (.exe)...
call pnpm --filter @pi-gui/desktop package:win
if %errorlevel% neq 0 (
    echo [ERROR] Packaging failed.
    pause
    exit /b 1
)

echo.
echo ===================================================
echo   BUILD COMPLETED SUCCESSFULLY!
echo ===================================================
echo.
echo Your Windows installer can be found in:
echo   pi-gui\apps\desktop\dist\
echo.
pause
cd ..
exit /b 0
