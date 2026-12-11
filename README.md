# PowerShell Helpers

Personal PowerShell commands with the `n` prefix, to distinguish them from built-in commands. Designed for Windows PowerShell 5.1 and PowerShell 7.

## One-time setup

Requires Git and PowerShell. Run these commands in PowerShell as your normal user (no administrator rights required).

```powershell
git clone https://github.com/nlantz/powershell_helpers.git (Join-Path $HOME 'powershell_helpers')
```

Register the module in your current user's all-hosts PowerShell profile. This preserves existing profile content and does not duplicate the import if rerun.

```powershell
$profilePath = $PROFILE.CurrentUserAllHosts
if (-not (Test-Path -LiteralPath $profilePath)) {
    New-Item -ItemType File -Path $profilePath -Force | Out-Null
}

$importLine = "Import-Module (Join-Path `$HOME 'powershell_helpers/NHelpers.psm1') -DisableNameChecking"
if ((Get-Content -LiteralPath $profilePath) -notcontains $importLine) {
    Add-Content -LiteralPath $profilePath -Value ("`r`n" + $importLine)
}

Import-Module (Join-Path $HOME 'powershell_helpers/NHelpers.psm1') -DisableNameChecking
```

The commands are now available from any working directory. Future sessions automatically import the module. If you use both Windows PowerShell 5.1 and PowerShell 7, run the profile registration once in each edition; they use separate profiles but can share the same clone.

If your system blocks scripts, inspect `Get-ExecutionPolicy -List` and follow your organization's policy. The setup does not change execution policy.

## Commands

### nfind

Recursively search files for a literal string. By default, searches the current working directory, is case-insensitive, and includes ordinary visible files regardless of extension. Returns PowerShell MatchInfo objects containing paths, line numbers and matching lines. Binary files are not automatically excluded; use -Include when appropriate.

```powershell
nfind "test string"
nfind "entity" -Include *.vhd,*.vhdl
nfind "TODO" -CaseSensitive
nfind "test string" -Path C:\Projects
nfind "test string" | Select-Object -ExpandProperty Path -Unique
Get-Help nfind -Examples
```

## Updating

From any working directory:

```powershell
git -C (Join-Path $HOME 'powershell_helpers') pull --ff-only
Import-Module (Join-Path $HOME 'powershell_helpers/NHelpers.psm1') -Force -DisableNameChecking
```

New PowerShell sessions will automatically use the updated local files. No remote code is fetched automatically at shell startup.

## Adding helpers

Place a new `n*.ps1` file in the `functions/` directory with a function of the same name. For example, `functions/nexample.ps1` defines `function nexample { ... }`. Keep public helper names prefixed with `n` and include comment-based help. Avoid running commands at file scope: the module dot-sources these files when loaded. The module discovers new helpers automatically; no profile changes are necessary.

List installed helper commands:

```powershell
Get-Command -Module NHelpers
```

To remove the helpers, delete the module import line from `$PROFILE.CurrentUserAllHosts` (in each configured edition), run `Remove-Module NHelpers` if loaded, and optionally delete the local clone.
