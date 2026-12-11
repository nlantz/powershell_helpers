# Load helper definitions from the repository.
Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'functions') -File -Filter 'n*.ps1' |
    Sort-Object Name |
    ForEach-Object { . $_.FullName }

# Only expose personal helper functions.
Export-ModuleMember -Function 'n*'
