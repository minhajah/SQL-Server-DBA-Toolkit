
param(
    [string]$Path = "C:\",
    [int]$Top = 30
)

if (-not (Test-Path -LiteralPath $Path)) {
    Write-Error "Path does not exist: $Path"
    return
}

Get-ChildItem -LiteralPath $Path -Recurse -File -Force `
    -ErrorAction SilentlyContinue |
    Sort-Object Length -Descending |
    Select-Object -First $Top FullName,
        @{Name="SizeGB"; Expression={
            [math]::Round($_.Length / 1GB, 2)
        }} |
    Format-Table -AutoSize
