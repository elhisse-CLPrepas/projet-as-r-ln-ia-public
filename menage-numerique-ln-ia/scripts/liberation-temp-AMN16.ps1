param(
    [string]$TempRoot = "$env:USERPROFILE\AppData\Local\Temp",

    [int]$DaysOld = 7,

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-temp-AMN16.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $TempRoot)) {
    throw "Dossier temporaire introuvable : $TempRoot"
}

$root = (Resolve-Path -LiteralPath $TempRoot).Path
$limit = (Get-Date).AddDays(-1 * $DaysOld)

Write-Host "AMN-16 - Liberation controlee des fichiers temporaires"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION SUPPRESSION LOCALE' } else { 'SIMULATION' })"
Write-Host "Racine protegee : $root"
Write-Host "Anciennete minimale : $DaysOld jours"
Write-Host "Date limite : $limit"
Write-Host ""

$files = Get-ChildItem -LiteralPath $root -File -Recurse -Force -ErrorAction SilentlyContinue |
    Where-Object { $_.LastWriteTime -le $limit }

$totalBytes = ($files | Measure-Object Length -Sum).Sum
Write-Host "Fichiers candidats : $($files.Count)"
Write-Host "Volume candidat : $([math]::Round($totalBytes / 1GB, 2)) Gio"
Write-Host ""

function ConvertTo-CsvField {
    param([object]$Value)
    $text = [string]$Value
    '"' + $text.Replace('"', '""') + '"'
}

$writer = [System.IO.StreamWriter]::new((Join-Path (Get-Location) $LogPath), $false, [System.Text.UTF8Encoding]::new($true))
$writer.WriteLine('"date","mode","path","taille_octets","last_write_time","statut","message"')

foreach ($file in $files) {
    $status = "simulation"
    $message = "suppression locale simulee"
    $path = $file.FullName

    if (-not $path.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase)) {
        $status = "refuse"
        $message = "fichier hors racine protegee"
    }
    elseif ($Execute) {
        try {
            Remove-Item -LiteralPath $path -Force -ErrorAction Stop
            $status = "supprime_localement"
            $message = "fichier temporaire ancien supprime"
        }
        catch {
            $status = "non_supprime"
            $message = $_.Exception.Message
        }
    }

    $line = @(
        ConvertTo-CsvField (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        ConvertTo-CsvField $(if ($Execute) { "execution" } else { "simulation" })
        ConvertTo-CsvField $path
        ConvertTo-CsvField $file.Length
        ConvertTo-CsvField $file.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss")
        ConvertTo-CsvField $status
        ConvertTo-CsvField $message
    ) -join ","
    $writer.WriteLine($line)
}

$writer.Close()

if ($Execute) {
    Get-ChildItem -LiteralPath $root -Directory -Recurse -Force -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending |
        ForEach-Object {
            try {
                if (-not (Get-ChildItem -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue)) {
                    Remove-Item -LiteralPath $_.FullName -Force -ErrorAction Stop
                }
            }
            catch {
                # Les dossiers temporaires verrouilles sont laisses en place.
            }
        }
}

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle AMN-16 : suppression limitee aux fichiers temporaires anciens sous la racine protegee."
