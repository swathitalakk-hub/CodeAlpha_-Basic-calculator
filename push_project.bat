@echo off
echo Initializing Git repo...
git init

echo Configuring local Git author...
git config user.name "swathitalakk-hub"
git config user.email "swathitalakk-hub@users.noreply.github.com"

echo Setting remote origin...
git remote remove origin 2>nul
git remote add origin https://swathitalakk-hub@github.com/swathitalakk-hub/CodeAlpha_-Basic-calculator.git

echo Adding files...
git add .

echo Committing changes...
git commit -m "Update calculator UI and buttons to Dark theme" 2>nul
if errorlevel 1 (
    echo No changes to commit or commit failed.
)

echo Pushing to main branch...
git branch -M main
git push -u origin main
echo Done!
pause
