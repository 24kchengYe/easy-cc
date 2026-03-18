# Easy CC - Uninstaller for PowerShell
# Removes 'cc' alias from PowerShell profile

if (-not (Test-Path $PROFILE)) {
    Write-Host "[Easy CC] No PowerShell profile found. Nothing to remove." -ForegroundColor Yellow
    exit
}

$lines = Get-Content $PROFILE
$filtered = $lines | Where-Object {
    $_ -notmatch 'function cc \{' -and $_ -notmatch '# Easy CC'
}

Set-Content -Path $PROFILE -Value $filtered
Write-Host "[Easy CC] Removed 'cc' alias from $PROFILE" -ForegroundColor Green
Write-Host "[Easy CC] Restart PowerShell for changes to take effect." -ForegroundColor Cyan
