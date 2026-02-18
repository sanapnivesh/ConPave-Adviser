@echo off
echo ========================================
echo ConPave Adviser - GitHub Push Script
echo ========================================
echo.

REM Initialize git repository
echo [1/6] Initializing Git repository...
git init
if %errorlevel% neq 0 (
    echo ERROR: Git is not installed or not in PATH
    echo Please install Git from: https://git-scm.com/download/win
    pause
    exit /b 1
)

REM Add all files
echo [2/6] Adding all files...
git add .

REM Create initial commit
echo [3/6] Creating initial commit...
git commit -m "Initial commit: ConPave Adviser v3.5 - IRC-Based Concrete Pavement Recommendation System"

REM Set main branch
echo [4/6] Setting main branch...
git branch -M main

REM Add remote origin
echo [5/6] Adding remote repository...
git remote add origin https://github.com/sanapnivesh/ConPave-Adviser.git

REM Push to GitHub
echo [6/6] Pushing to GitHub...
git push -u origin main

echo.
echo ========================================
echo Push completed successfully!
echo ========================================
pause
