@echo off
REM Assure-toi d'avoir installé Git et d'être connecté à GitHub.
cd /d "%~dp0"
if not exist .git (
  git init
)
git add .
git commit -m "Initial commit"
git branch -M main
git remote remove origin >nul 2>&1
git remote add origin https://github.com/Davidknkt90/Globe-tamatave.git
git push -u origin main
pause
