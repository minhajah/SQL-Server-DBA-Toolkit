param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Path,

    [ValidateRange(1, 1000)]
    [int]$Top = 20
)

if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
    Write-Error "Invalid drive or directory: $Path"
    return
}

Write-Host "`nScanning: $Path" -ForegroundColor Cyan
Write-Host "Calculating folder sizes. Please wait..." -ForegroundColor Yellow

$Results = Get-ChildItem -LiteralPath $Path -Directory -Force `
    -ErrorAction SilentlyContinue |
    Where-Object {
        ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) -eq 0
    } |
    ForEach-Object {

        $Folder = $_

        $Size = (
            Get-ChildItem -LiteralPath $Folder.FullName `
                -Recurse -File -Force -ErrorAction SilentlyContinue |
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
