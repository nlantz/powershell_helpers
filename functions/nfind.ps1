function nfind {
    <#
    .SYNOPSIS
    Searches files recursively for a literal text string.
    .EXAMPLE
    nfind "test string"
    .EXAMPLE
    nfind "entity" -Include *.vhd,*.vhdl
    .EXAMPLE
    nfind "TODO" -Path C:\Projects -CaseSensitive
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$Pattern,

        [string]$Path = '.',

        [string[]]$Include = @('*'),

        [switch]$CaseSensitive
    )

    Get-ChildItem -LiteralPath $Path -Recurse -File |
        Where-Object {
            foreach ($glob in $Include) {
                if ($_.Name -like $glob) { return $true }
            }
            return $false
        } |
        Select-String -Pattern $Pattern -SimpleMatch -CaseSensitive:$CaseSensitive
}
