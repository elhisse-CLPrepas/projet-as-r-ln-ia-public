param(
    [switch]$Execute
)

$ErrorActionPreference = 'Stop'

$sourceRoot = 'C:\DEV'
$destRoot = 'D:\ARCHIVE-C-LN-IA-2026\AMN-44-DEV-image-consultable'
$activeWorkspace = 'C:\DEV\Projet-as-R-ln-ia'
$logPath = 'menage-numerique-ln-ia\rapports\journal-liberation-C-DEV-image-AMN45.csv'

$results = New-Object System.Collections.Generic.List[object]

if (-not (Test-Path -LiteralPath $sourceRoot)) {
    throw "Source absente: $sourceRoot"
}
if (-not (Test-Path -LiteralPath $destRoot)) {
    throw "Destination AMN-44 absente: $destRoot"
}

$sourceDirs = Get-ChildItem -LiteralPath $sourceRoot -Force -Directory |
    Where-Object { $_.FullName -ne $activeWorkspace }

foreach ($dir in $sourceDirs) {
    $dest = Join-Path $destRoot $dir.Name
    $status = 'Pending'
    $message = ''

    try {
        if (-not (Test-Path -LiteralPath $dest)) {
            throw "Copie D absente: $dest"
        }

        $srcMeasure = Get-ChildItem -LiteralPath $dir.FullName -Recurse -Force -File -ErrorAction SilentlyContinue |
            Measure-Object Length -Sum
        $dstMeasure = Get-ChildItem -LiteralPath $dest -Recurse -Force -File -ErrorAction SilentlyContinue |
            Measure-Object Length -Sum

        $srcBytes = [int64]($srcMeasure.Sum)
        $dstBytes = [int64]($dstMeasure.Sum)

        if ($srcMeasure.Count -ne $dstMeasure.Count -or $srcBytes -ne $dstBytes) {
            throw "Verification echouee: source=$($srcMeasure.Count) fichiers/$srcBytes octets; D=$($dstMeasure.Count) fichiers/$dstBytes octets"
        }

        if ($Execute) {
            Remove-Item -LiteralPath $dir.FullName -Recurse -Force
            $status = 'Deleted'
            $message = 'Supprime apres verification exacte'
        }
        else {
            $status = 'Simulated'
            $message = 'Simulation: verification exacte, suppression non executee'
        }

        $results.Add([pscustomobject]@{
            DateTime = (Get-Date).ToString('s')
            SourcePath = $dir.FullName
            DestPath = $dest
            Files = $srcMeasure.Count
            Bytes = $srcBytes
            GiB = [math]::Round($srcBytes / 1GB, 3)
            Status = $status
            Message = $message
        })
    }
    catch {
        $results.Add([pscustomobject]@{
            DateTime = (Get-Date).ToString('s')
            SourcePath = $dir.FullName
            DestPath = $dest
            Files = $null
            Bytes = $null
            GiB = $null
            Status = 'Skipped'
            Message = $_.Exception.Message
        })
    }
}

$results | Export-Csv -NoTypeInformation -Encoding UTF8 -Path $logPath
$results | Format-Table -AutoSize

if ($results.Status -contains 'Skipped') {
    throw 'AMN-45 interrompu: au moins un dossier a ete ignore. Voir le journal CSV.'
}
