
param(
    [string]$Path = "C:\",
    [ValidateRange(1, 1000)]
    [int]$Top = 20
)

# Validate the supplied path
if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
    Write-Error "Invalid drive or directory: $Path"
    return
}

$ResolvedPath = (Resolve-Path -LiteralPath $Path).Path

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host " WINDOWS DISK SPACE - FOLDER ANALYSIS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Selected Path : $ResolvedPath"
Write-Host "Top Folders   : $Top"
Write-Host "`nScanning folders. Please wait..." -ForegroundColor Yellow

$Results = foreach ($Folder in Get-ChildItem -LiteralPath $ResolvedPath -Directory -Force -ErrorAction SilentlyContinue) {

    # Skip junctions and symbolic links
    if (($Folder.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
        continue
    }

    $Size = (
        Get-ChildItem -LiteralPath $Folder.FullName -Recurse -File -Force -ErrorAction SilentlyContinue |
        Measure-Object -Property Length -Sum
    ).Sum

    [PSCustomObject]@{
        FullName = $Folder.FullName
        SizeGB   = [math]::Round(($Size / 1GB), 2)
    }
}

Write-Host "`nLargest $Top folders:" -ForegroundColor Green

$Results |
    Sort-Object SizeGB -Descending |
    Select-Object -First $Top |
    Format-Table -AutoSize

Write-Host "`nFolder analysis completed." -ForegroundColor Cyan
$Stopwatch.Stop()

Write-Host "`nExecution Time: $($Stopwatch.Elapsed.ToString())" `
    -ForegroundColor Yellow
