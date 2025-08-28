# Facebook Login Project - Automated Deployment Setup
# Run this script to automatically set up GitHub repository and deployment

Write-Host "🚀 Facebook Login Project - Automated Deployment Setup" -ForegroundColor Cyan
Write-Host "=" * 60

# Check if we're in the right directory
if (!(Test-Path "index.html")) {
    Write-Host "❌ Error: Please run this script from the facebook-login-deploy directory" -ForegroundColor Red
    exit 1
}

# Function to check if GitHub CLI is available
function Test-GitHubCLI {
    try {
        $null = Get-Command gh -ErrorAction Stop
        return $true
    }
    catch {
        return $false
    }
}

Write-Host "📋 Step 1: Checking GitHub CLI..." -ForegroundColor Yellow

if (!(Test-GitHubCLI)) {
    Write-Host "📥 GitHub CLI not found. Installing via winget..." -ForegroundColor Yellow
    try {
        winget install --id GitHub.cli
        Write-Host "✅ GitHub CLI installed successfully!" -ForegroundColor Green
        Write-Host "⚠️  Please restart your PowerShell and run this script again." -ForegroundColor Yellow
        exit 0
    }
    catch {
        Write-Host "❌ Failed to install GitHub CLI automatically." -ForegroundColor Red
        Write-Host "📝 Please install manually from: https://cli.github.com/" -ForegroundColor Yellow
        Write-Host "   Or run: winget install --id GitHub.cli" -ForegroundColor Yellow
        exit 1
    }
}

Write-Host "✅ GitHub CLI is available!" -ForegroundColor Green

# Step 2: Check Git configuration
Write-Host "`n📋 Step 2: Checking Git configuration..." -ForegroundColor Yellow

$gitUser = git config user.name 2>$null
$gitEmail = git config user.email 2>$null

if (!$gitUser -or !$gitEmail) {
    Write-Host "⚠️  Git user configuration missing. Setting up..." -ForegroundColor Yellow
    if (!$gitUser) {
        git config user.name "HP"
    }
    if (!$gitEmail) {
        git config user.email "hp@example.com"
    }
    Write-Host "✅ Git configuration updated!" -ForegroundColor Green
}

# Step 3: GitHub Authentication
Write-Host "`n📋 Step 3: GitHub Authentication..." -ForegroundColor Yellow

try {
    $authStatus = gh auth status 2>&1
    if ($authStatus -match "Logged in") {
        Write-Host "✅ Already authenticated with GitHub!" -ForegroundColor Green
    }
    else {
        throw "Not authenticated"
    }
}
catch {
    Write-Host "🔐 Please authenticate with GitHub..." -ForegroundColor Yellow
    Write-Host "   This will open your browser for authentication." -ForegroundColor Cyan
    gh auth login --web
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ GitHub authentication failed!" -ForegroundColor Red
        exit 1
    }
    Write-Host "✅ GitHub authentication successful!" -ForegroundColor Green
}

# Step 4: Create GitHub Repository
Write-Host "`n📋 Step 4: Creating GitHub repository..." -ForegroundColor Yellow

$repoName = "facebook-login-deploy"
$repoDescription = "Facebook login page clone with automatic deployment"

try {
    # Check if repository already exists
    $existingRepo = gh repo view $repoName 2>$null
    if ($existingRepo) {
        Write-Host "⚠️  Repository '$repoName' already exists!" -ForegroundColor Yellow
        $response = Read-Host "Do you want to use the existing repository? (y/n)"
        if ($response -ne "y" -and $response -ne "Y") {
            exit 1
        }
    }
    else {
        # Create new repository
        gh repo create $repoName --description $repoDescription --public --confirm
        Write-Host "✅ GitHub repository created successfully!" -ForegroundColor Green
    }
}
catch {
    Write-Host "❌ Failed to create GitHub repository!" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Step 5: Push code to GitHub
Write-Host "`n📋 Step 5: Pushing code to GitHub..." -ForegroundColor Yellow

try {
    # Check if we have a remote
    $remoteUrl = git remote get-url origin 2>$null
    if (!$remoteUrl) {
        $username = gh api user --jq '.login'
        git remote add origin "https://github.com/$username/$repoName.git"
        Write-Host "✅ Remote origin added!" -ForegroundColor Green
    }
    
    # Ensure we're on main branch
    git branch -M main
    
    # Push to GitHub
    git push -u origin main
    Write-Host "✅ Code pushed to GitHub successfully!" -ForegroundColor Green
}
catch {
    Write-Host "❌ Failed to push code to GitHub!" -ForegroundColor Red
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Step 6: Deployment Instructions
Write-Host "`n📋 Step 6: Setting up automatic deployment..." -ForegroundColor Yellow

$username = gh api user --jq '.login'
$repoUrl = "https://github.com/$username/$repoName"

Write-Host "✅ Your code is now on GitHub!" -ForegroundColor Green
Write-Host "🔗 Repository URL: $repoUrl" -ForegroundColor Cyan

Write-Host "`n🚀 AUTOMATIC DEPLOYMENT OPTIONS:" -ForegroundColor Green
Write-Host "=" * 50

Write-Host "`n1️⃣  NETLIFY (Recommended):" -ForegroundColor Yellow
Write-Host "   • Go to: https://netlify.com" -ForegroundColor Cyan
Write-Host "   • Sign up/Login with GitHub" -ForegroundColor Cyan
Write-Host "   • Click 'New site from Git'" -ForegroundColor Cyan
Write-Host "   • Select your repository: $repoName" -ForegroundColor Cyan
Write-Host "   • Click Deploy (settings auto-detected from netlify.toml)" -ForegroundColor Cyan

Write-Host "`n2️⃣  VERCEL:" -ForegroundColor Yellow
Write-Host "   • Go to: https://vercel.com" -ForegroundColor Cyan
Write-Host "   • Sign up/Login with GitHub" -ForegroundColor Cyan
Write-Host "   • Click 'New Project'" -ForegroundColor Cyan
Write-Host "   • Import your repository: $repoName" -ForegroundColor Cyan
Write-Host "   • Click Deploy (settings auto-detected from vercel.json)" -ForegroundColor Cyan

Write-Host "`n3️⃣  GITHUB PAGES:" -ForegroundColor Yellow
Write-Host "   • Go to: $repoUrl/settings/pages" -ForegroundColor Cyan
Write-Host "   • Source: 'Deploy from a branch'" -ForegroundColor Cyan
Write-Host "   • Branch: 'main'" -ForegroundColor Cyan
Write-Host "   • Your site: https://$username.github.io/$repoName" -ForegroundColor Cyan

Write-Host "`n🎉 SETUP COMPLETE!" -ForegroundColor Green
Write-Host "📝 All configuration files are ready for automatic deployment!" -ForegroundColor Green
Write-Host "🔄 Future updates: just run 'git add . && git commit -m `"update`" && git push'" -ForegroundColor Yellow

Write-Host "`n📱 Opening GitHub repository in browser..." -ForegroundColor Yellow
Start-Process $repoUrl

Write-Host "`nPress any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
