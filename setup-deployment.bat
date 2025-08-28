@echo off
echo.
echo 🚀 Facebook Login Project - Automated Setup
echo ==========================================
echo.
echo This will automatically:
echo ✅ Install GitHub CLI (if needed)
echo ✅ Set up GitHub repository  
echo ✅ Push your code to GitHub
echo ✅ Prepare for automatic deployment
echo.
pause
echo.
echo Running setup script...
echo.
powershell -ExecutionPolicy Bypass -File "setup-deployment.ps1"
pause
