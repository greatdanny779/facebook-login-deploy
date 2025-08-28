# Simple GitHub Push Script
Write-Host "🚀 GitHub Push Script" -ForegroundColor Cyan
Write-Host "===================="

# Get GitHub username
$githubUsername = Read-Host "Enter your GitHub username"
$repoName = "facebook-login-deploy"
$repoUrl = "https://github.com/$githubUsername/$repoName.git"

Write-Host "`nRepository URL: $repoUrl" -ForegroundColor Green

# Instructions
Write-Host "`n⚠️  FIRST: Create repository on GitHub!" -ForegroundColor Yellow
Write-Host "1. Go to: https://github.com/new"
Write-Host "2. Repository name: $repoName"
Write-Host "3. Set to Public"
Write-Host "4. DO NOT add README"
Write-Host "5. Click 'Create repository'"

$ready = Read-Host "`nRepository created on GitHub? (y/n)"
if ($ready -ne "y") {
    Write-Host "Please create the repository first!" -ForegroundColor Red
    exit
}

# Set up and push
Write-Host "`n📡 Adding remote and pushing..." -ForegroundColor Yellow

git remote add origin $repoUrl
git branch -M main
git push -u origin main

Write-Host "`n✅ Done! Check: https://github.com/$githubUsername/$repoName" -ForegroundColor Green
