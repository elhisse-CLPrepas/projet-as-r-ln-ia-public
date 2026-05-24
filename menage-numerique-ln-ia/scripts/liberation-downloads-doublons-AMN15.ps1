param(
    [string]$ListPath = "menage-numerique-ln-ia\rapports\liste-liberation-downloads-AMN15.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-downloads-AMN15.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ListPath)) {
    throw "Liste introuvable : $ListPath"
}

$downloadsRoot = (Resolve-Path -LiteralPath "$env:USERPROFILE\Downloads").Path
$items = Import-Csv -Path $ListPath

Write-Host "AMN-15 - Liberation controlee des doublons Downloads"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION SUPPRESSION LOCALE' } else { 'SIMULATION' })"
Write-Host "Racine protegee : $downloadsRoot"
Write-Host "Nombre d elements : $($items.Count)"
Write-Host ""

$log = @()

foreach ($item in $items) {
    $status = "simulation"
    $message = ""
    $referenceRetenue = ""

    if ($item.verification -ne "OK_SHA256") {
        $status = "refuse"
        $message = "verification SHA256 non OK"
    }
    else {
        $references = @($item.copie_reference.Split("|") | ForEach-Object { $_.Trim() } | Where-Object { $_ })
        foreach ($reference in $references) {
            if (Test-Path -LiteralPath $reference) {
                $referenceRetenue = $reference
                break
            }
        }

        if (-not $referenceRetenue) {
            $status = "refuse"
            $message = "copie de reference introuvable"
        }
    }

    if ($status -ne "refuse") {
        if (-not (Test-Path -LiteralPath $item.source)) {
            $status = "deja_absent"
            $message = "source deja absente de Downloads"
        }
        else {
            $sourcePath = (Resolve-Path -LiteralPath $item.source).Path
            if (-not $sourcePath.StartsWith($downloadsRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
                $status = "refuse"
                $message = "source hors du dossier Downloads"
            }
            elseif ((Get-Item -LiteralPath $sourcePath).PSIsContainer) {
                $status = "refuse"
                $message = "source est un dossier, suppression refusee"
            }
            elseif ($Execute) {
                Remove-Item -LiteralPath $sourcePath -Force
                $status = "supprime_localement"
                $message = "doublon retire de Downloads, copie identique conservee"
            }
            else {
                $status = "simulation"
                $message = "suppression locale simulee"
            }
        }
    }

    Write-Host "$status : $($item.source)"

    $log += [PSCustomObject]@{
        date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        mode=$(if ($Execute) { "execution" } else { "simulation" })
        source=$item.source
        copie_reference=$referenceRetenue
        taille_octets=$item.taille_octets
        statut=$status
        message=$message
    }
}

$log | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle AMN-15 : suppression limitee aux fichiers de Downloads ayant une copie SHA256 identique dans Bureau/Documents."
