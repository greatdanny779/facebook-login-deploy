# Push to GitHub Script
Write-Host "🚀 Pushing Facebook Login Project to GitHub" -ForegroundColor Cyan
Write-Host "=" * 50

# Get GitHub username
Write-Host "`n📝 First, I need your GitHub username..." -ForegroundColor Yellow
$githubUsername = Read-Host "Enter your GitHub username"

if ([string]::IsNullOrEmpty($githubUsername)) {
    Write-Host "❌ GitHub username is required!" -ForegroundColor Red
    exit 1
}

Write-Host "`n✅ Using GitHub username: $githubUsername" -ForegroundColor Green

# Repository details
$repoName = "facebook-login-deploy"
$repoUrl = "https://github.com/$githubUsername/$repoName.git"

Write-Host "`n📋 Repository URL: $repoUrl" -ForegroundColor Cyan

# Check if repository exists on GitHub (optional check)
Write-Host "`n⚠️  IMPORTANT: Make sure you have created the repository on GitHub first!" -ForegroundColor Yellow
Write-Host "   1. Go to: https://github.com/new" -ForegroundColor Cyan
Write-Host "   2. Repository name: $repoName" -ForegroundColor Cyan
Write-Host "   3. Set to Public" -ForegroundColor Cyan
Write-Host "   4. DO NOT add README (we have one)" -ForegroundColor Cyan
Write-Host "   5. Click 'Create repository'" -ForegroundColor Cyan

$continue = Read-Host "`nHave you created the repository on GitHub? (y/n)"
if ($continue -ne "y" -and $continue -ne "Y") {
    Write-Host "❌ Please create the repository first, then run this script again." -ForegroundColor Red
    exit 1
}

# Add remote origin
Write-Host "`n📡 Setting up remote repository..." -ForegroundColor Yellow

try {
    $existingRemote = git remote get-url origin 2>$null
    if ($existingRemote) {
        Write-Host "⚠️  Remote origin already exists: $existingRemote" -ForegroundColor Yellow
        $updateRemote = Read-Host "Update remote to new repository? (y/n)"
        if ($updateRemote -eq "y" -or $updateRemote -eq "Y") {
            git remote set-url origin $repoUrl
            Write-Host "✅ Remote origin updated!" -ForegroundColor Green
        }
    } else {
        git remote add origin $repoUrl
        Write-Host "✅ Remote origin added!" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ Failed to set remote origin!" -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
    exit 1
}

# Push to GitHub
Write-Host "`n⬆️  Pushing code to GitHub..." -ForegroundColor Yellow

try {
    # Ensure we're on main branch
    git branch -M main
    Write-Host "✅ Branch set to main" -ForegroundColor Green
    
    # Push to GitHub
    Write-Host "`n🚀 Pushing to GitHub... This may ask for your GitHub credentials." -ForegroundColor Cyan
    git push -u origin main
    
    Write-Host "`n🎉 SUCCESS! Code pushed to GitHub!" -ForegroundColor Green
    Write-Host "🔗 Repository URL: https://github.com/$githubUsername/$repoName" -ForegroundColor Cyan
    
} catch {
    Write-Host "❌ Failed to push to GitHub!" -ForegroundColor Red
    Write-Host "This might be due to:" -ForegroundColor Yellow
    Write-Host "  - Authentication needed (username/password or token)" -ForegroundColor Yellow
    Write-Host "  - Repository doesn't exist on GitHub" -ForegroundColor Yellow
    Write-Host "  - Network connectivity issues" -ForegroundColor Yellow
    Write-Host "`nError: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Show next steps
Write-Host "`n🚀 NEXT STEPS - AUTOMATIC DEPLOYMENT:" -ForegroundColor Green
Write-Host "=" * 50

Write-Host "`n1️⃣  NETLIFY (Recommended):" -ForegroundColor Yellow
Write-Host "   • Go to: https://netlify.com" -ForegroundColor Cyan
Write-Host "   • Sign up/Login with GitHub" -ForegroundColor Cyan
Write-Host "   • Click 'New site from Git'" -ForegroundColor Cyan
Write-Host "   • Select your repository: $repoName" -ForegroundColor Cyan
Write-Host "   • Click Deploy!" -ForegroundColor Cyan

Write-Host "`n2️⃣  GITHUB PAGES (Free):" -ForegroundColor Yellow
Write-Host "   • Go to: https://github.com/$githubUsername/$repoName/settings/pages" -ForegroundColor Cyan
Write-Host "   • Source: 'Deploy from a branch'" -ForegroundColor Cyan
Write-Host "   • Branch: 'main'" -ForegroundColor Cyan
Write-Host "   • Your site: https://$githubUsername.github.io/$repoName" -ForegroundColor Cyan

Write-Host "`n3️⃣  VERCEL:" -ForegroundColor Yellow
Write-Host "   • Go to: https://vercel.com" -ForegroundColor Cyan
Write-Host "   • Import project from GitHub" -ForegroundColor Cyan
Write-Host "   • Select: $repoName" -ForegroundColor Cyan

Write-Host "`n🎯 Opening GitHub repository in browser..." -ForegroundColor Yellow
Start-Process "https://github.com/$githubUsername/$repoName"

Write-Host "`nPress any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
