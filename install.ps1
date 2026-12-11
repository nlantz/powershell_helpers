# Register the local helper module for the current user and PowerShell edition.
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$modulePath = Join-Path $PSScriptRoot 'NHelpers.psm1'
$profilePath = $PROFILE.CurrentUserAllHosts

# Preserve the original profile import if installed in the recommended location.
$defaultModulePath = Join-Path $HOME 'powershell_helpers/NHelpers.psm1'
if ($modulePath -eq $defaultModulePath) {
    $importLine = 'Import-Module (Join-Path $HOME ''powershell_helpers/NHelpers.psm1'') -DisableNameChecking'
} else {
    $escapedPath = $modulePath.Replace("'", "''")
    $importLine = "Import-Module '$escapedPath' -DisableNameChecking"
}

# Load successfully before modifying the profile. Global scope makes the
# commands available in the calling session, even when run as a script.
Import-Module -Name $modulePath -Global -Force -DisableNameChecking

if (-not (Test-Path -LiteralPath $profilePath)) {
    New-Item -ItemType File -Path $profilePath -Force | Out-Null
}

if ((Get-Content -LiteralPath $profilePath) -notcontains $importLine) {
    Add-Content -LiteralPath $profilePath -Value ("`r`n" + $importLine)
    Write-Host "Registered helpers in $profilePath"
} else {
    Write-Host "Helpers already registered in $profilePath"
}

Write-Host 'Helpers are ready. Try: nfind "test string"'
