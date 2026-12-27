param(
    [string]$Path = "C:\",
    [ValidateRange(1, 1000)]
    [int]$Top = 30
)

# Validate the supplied path
if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
    Write-Error "Invalid drive or directory: $Path"
    return
}

$ResolvedPath = (Resolve-Path -LiteralPath $Path).Path

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " WINDOWS DISK SPACE - FILE ANALYSIS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Selected Path : $ResolvedPath"
Write-Host "Top Files     : $Top"
Write-Host "`nSearching for large files. Please wait..." -ForegroundColor Yellow

$Results = Get-ChildItem -LiteralPath $ResolvedPath `
    -Recurse -File -Force -ErrorAction SilentlyContinue |
    Sort-Object Length -Descending |
    Select-Object -First $Top |
    Select-Object FullName,
        @{Name="SizeGB"; Expression={
            [math]::Round($_.Length / 1GB, 2)
        }},
        Extension,
        LastWriteTime

Write-Host "`nLargest $Top files:" -ForegroundColor Green

$Results | Format-Table -AutoSize

Write-Host "`nFile analysis completed." -ForegroundColor Cyan
$Stopwatch.Stop()

Write-Host "`nExecution Time: $($Stopwatch.Elapsed.ToString())" `
    -ForegroundColor Yellow
