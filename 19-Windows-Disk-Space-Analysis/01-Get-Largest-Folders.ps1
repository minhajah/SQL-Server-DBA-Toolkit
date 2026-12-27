
param(
    [string]$Path = "C:\",
    [int]$Top = 20
)

if (-not (Test-Path -LiteralPath $Path)) {
    Write-Error "Path does not exist: $Path"
    return
}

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

$Results |
    Sort-Object SizeGB -Descending |
    Select-Object -First $Top |
    Format-Table -AutoSize
