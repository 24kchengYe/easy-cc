# Easy CC - One-click installer for PowerShell
# Adds 'cc' alias to launch Claude Code with --dangerously-skip-permissions

$profileDir = Split-Path $PROFILE -Parent
if (-not (Test-Path $profileDir)) {
    New-Item -ItemType Directory -Path $profileDir -Force | Out-Null
}

if (-not (Test-Path $PROFILE)) {
    New-Item -ItemType File -Path $PROFILE -Force | Out-Null
}

$profileContent = Get-Content $PROFILE -Raw -ErrorAction SilentlyContinue
$alias = 'function cc { claude --dangerously-skip-permissions @args }'

if ($profileContent -and $profileContent.Contains('function cc {')) {
    Write-Host "[Easy CC] 'cc' alias already exists in your PowerShell profile. Skipping." -ForegroundColor Yellow
} else {
    Add-Content -Path $PROFILE -Value "`n# Easy CC - Claude Code quick launch (skip permissions)`n$alias"
    Write-Host "[Easy CC] Successfully added 'cc' alias to $PROFILE" -ForegroundColor Green
    Write-Host "[Easy CC] Run '. `$PROFILE' or restart PowerShell to use it." -ForegroundColor Cyan
}
