@echo off
echo ========================================
echo Git Setup Assistant
echo مساعد إعداد Git
echo ========================================
echo.

:: Check for git
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed!
    echo Please install Git from https://git-scm.com/downloads and try again.
    pause
    exit /b
)

echo 1. Initializing Git repository...
git init

echo.
echo 2. Adding files...
git add .

echo.
echo 3. Committing files...
git commit -m "Initial commit - Todo App Setup"
if %errorlevel% neq 0 (
    echo [INFO] Nothing to commit or files already committed.
)

echo.
echo ========================================
echo IMPORTANT: Check your browser now!
echo 1. Go to github.com -> New Repository
echo 2. Name it 'todo-app' (or similar)
echo 3. Copy the HTTPS URL (ends with .git)
echo ========================================
echo.
set /p REMOTE_URL="Enter the GitHub Repository URL here (Paste it): "

echo.
echo 4. Linking to GitHub...
git remote add origin %REMOTE_URL%
:: If remote already exists, set url
if %errorlevel% neq 0 (
    git remote set-url origin %REMOTE_URL%
)

echo.
echo 5. Branch renaming to main...
git branch -M main

echo.
echo 6. Pushing code...
echo (You might be asked to sign in to GitHub in a browser window)
git push -u origin main

echo.
echo ========================================
echo Done! Please check the output above for any errors.
echo تم الانتهاء! تأكد من عدم وجود أخطاء في الأعلى.
echo ========================================
pause
