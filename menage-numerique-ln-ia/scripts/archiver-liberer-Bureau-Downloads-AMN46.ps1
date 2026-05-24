param(
    [ValidateSet('Copy','Delete')]
    [string]$Mode = 'Copy'
)

$ErrorActionPreference = 'Stop'

$candidatePath = 'menage-numerique-ln-ia\rapports\candidats-Bureau-Downloads-AMN46.csv'
$destRoot = 'D:\ARCHIVE-C-LN-IA-2026\AMN-46-Bureau-Downloads-anciens'
$copyLog = 'menage-numerique-ln-ia\rapports\journal-copie-Bureau-Downloads-AMN46.csv'
$deleteLog = 'menage-numerique-ln-ia\rapports\journal-liberation-Bureau-Downloads-AMN46.csv'

$desktopRoot = 'C:\Users\Utilisateur\Desktop'
$downloadsRoot = 'C:\Users\Utilisateur\Downloads'

function Get-ArchivePath {
    param([string]$SourcePath)

    if ($SourcePath.StartsWith($desktopRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
        $relative = $SourcePath.Substring($desktopRoot.Length).TrimStart('\')
        return (Join-Path (Join-Path $destRoot 'Desktop') $relative)
    }

    if ($SourcePath.StartsWith($downloadsRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
        $relative = $SourcePath.Substring($downloadsRoot.Length).TrimStart('\')
        return (Join-Path (Join-Path $destRoot 'Downloads') $relative)
    }

    throw "Chemin hors perimetre AMN-46: $SourcePath"
}

function Get-MeasureForPath {
    param([string]$Path, [string]$Type)

    if ($Type -eq 'Directory') {
        $measure = Get-ChildItem -LiteralPath $Path -Recurse -Force -File -ErrorAction SilentlyContinue |
            Measure-Object Length -Sum

        return [pscustomobject]@{
            Files = $measure.Count
            Bytes = [int64]($measure.Sum)
        }
    }

    $item = Get-Item -LiteralPath $Path -ErrorAction Stop
    return [pscustomobject]@{
        Files = 1
        Bytes = [int64]$item.Length
    }
}

function Test-Archived {
    param(
        [string]$SourcePath,
        [string]$DestPath,
        [string]$Type
    )

    if (-not (Test-Path -LiteralPath $DestPath)) {
        return [pscustomobject]@{ Match = $false; SourceFiles = $null; DestFiles = $null; SourceBytes = $null; DestBytes = $null; Message = 'Destination absente' }
    }

    $src = Get-MeasureForPath -Path $SourcePath -Type $Type
    $dst = Get-MeasureForPath -Path $DestPath -Type $Type

    return [pscustomobject]@{
        Match = ($src.Files -eq $dst.Files -and $src.Bytes -eq $dst.Bytes)
        SourceFiles = $src.Files
        DestFiles = $dst.Files
        SourceBytes = $src.Bytes
        DestBytes = $dst.Bytes
        Message = 'Verification effectuee'
    }
}

if (-not (Test-Path -LiteralPath $candidatePath)) {
    throw "Liste candidate absente: $candidatePath"
}

New-Item -ItemType Directory -Force -Path $destRoot | Out-Null

$candidates = Import-Csv -LiteralPath $candidatePath
$results = New-Object System.Collections.Generic.List[object]

foreach ($candidate in $candidates) {
    $source = $candidate.Path
    $type = $candidate.Type
    $dest = Get-ArchivePath -SourcePath $source

    try {
        if (-not (Test-Path -LiteralPath $source)) {
            $results.Add([pscustomobject]@{
                DateTime = (Get-Date).ToString('s')
                Mode = $Mode
                Type = $type
                SourcePath = $source
                DestPath = $dest
                Files = $null
                Bytes = $null
                Status = 'Skipped'
                Message = 'Source absente'
            })
            continue
        }

        if ($Mode -eq 'Copy') {
            if ($type -eq 'Directory') {
                New-Item -ItemType Directory -Force -Path $dest | Out-Null
                robocopy $source $dest /E /R:1 /W:1 /XJ /FFT /DCOPY:DAT /COPY:DAT /NP | Out-Null
                if ($LASTEXITCODE -gt 7) {
                    throw "Robocopy code $LASTEXITCODE"
                }
            }
            else {
                $parent = Split-Path -Parent $dest
                New-Item -ItemType Directory -Force -Path $parent | Out-Null
                Copy-Item -LiteralPath $source -Destination $dest -Force
            }

            $check = Test-Archived -SourcePath $source -DestPath $dest -Type $type
            if (-not $check.Match) {
                throw "Verification echouee: source=$($check.SourceFiles)/$($check.SourceBytes), D=$($check.DestFiles)/$($check.DestBytes)"
            }

            $results.Add([pscustomobject]@{
                DateTime = (Get-Date).ToString('s')
                Mode = $Mode
                Type = $type
                SourcePath = $source
                DestPath = $dest
                Files = $check.SourceFiles
                Bytes = $check.SourceBytes
                Status = 'Copied'
                Message = 'Copie verifiee'
            })
        }

        if ($Mode -eq 'Delete') {
            $check = Test-Archived -SourcePath $source -DestPath $dest -Type $type
            if (-not $check.Match) {
                throw "Suppression refusee: verification echouee"
            }

            Remove-Item -LiteralPath $source -Recurse -Force

            $results.Add([pscustomobject]@{
                DateTime = (Get-Date).ToString('s')
                Mode = $Mode
                Type = $type
                SourcePath = $source
                DestPath = $dest
                Files = $check.SourceFiles
                Bytes = $check.SourceBytes
                Status = 'Deleted'
                Message = 'Supprime apres verification exacte'
            })
        }
    }
    catch {
        $results.Add([pscustomobject]@{
            DateTime = (Get-Date).ToString('s')
            Mode = $Mode
            Type = $type
            SourcePath = $source
            DestPath = $dest
            Files = $null
            Bytes = $null
            Status = 'Failed'
            Message = $_.Exception.Message
        })
    }
}

$log = if ($Mode -eq 'Copy') { $copyLog } else { $deleteLog }
$results | Export-Csv -NoTypeInformation -Encoding UTF8 -Path $log
$results | Format-Table -AutoSize

if ($results.Status -contains 'Failed') {
    throw "AMN-46 $Mode incomplet: voir $log"
}
