param(
    [string]$Message = "Auto-save session $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
)

# Function to run Git commands and capture output cleanly
function Invoke-GitCommand {
    param([scriptblock]$Command)
    try {
        & $Command
    } catch {
        Write-Error $_
    }
}

$inGitRepo = (git rev-parse --is-inside-work-tree 2>$null) -eq "true"

if (-not $inGitRepo) {
    Write-Host "No Git repository found in the current directory." -ForegroundColor Yellow
    $init = Read-Host "Do you want to initialize a new Git repository? (y/n)"
    if ($init -match "^y") {
        git init
        $remote = Read-Host "Enter the GitHub repository URL (e.g., https://github.com/user/repo.git) or press Enter to skip"
        if (-not [string]::IsNullOrWhiteSpace($remote)) {
            git remote add origin $remote
            git branch -M main
        }
    } else {
        Write-Host "Operation cancelled." -ForegroundColor Red
        return
    }
}

Write-Host "Adding files to staging (including context.md if present)..." -ForegroundColor Cyan
git add .

$status = git status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host "No changes to save." -ForegroundColor Green
    return
}

Write-Host "Committing changes with message: '$Message'..." -ForegroundColor Cyan
git commit -m $Message

$remotes = git remote
if ([string]::IsNullOrWhiteSpace($remotes)) {
    Write-Host "No remote found. Your changes are committed locally, but not pushed." -ForegroundColor Yellow
    $addRemote = Read-Host "Do you want to add a remote now? (y/n)"
    if ($addRemote -match "^y") {
        $remote = Read-Host "Enter the GitHub repository URL"
        if (-not [string]::IsNullOrWhiteSpace($remote)) {
            git remote add origin $remote
            git branch -M main
            git push -u origin main
        }
    }
} else {
    Write-Host "Pushing to remote..." -ForegroundColor Cyan
    # Get the current branch
    $branch = git rev-parse --abbrev-ref HEAD
    git push origin $branch
}

Write-Host "gitsave complete! ✅" -ForegroundColor Green
