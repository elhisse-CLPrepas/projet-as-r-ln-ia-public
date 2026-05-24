param(
    [string]$VerificationPath = "menage-numerique-ln-ia\rapports\verification-palier1-AMN23.csv",

    [string]$ExclusionPath = "menage-numerique-ln-ia\rapports\exclusions-palier1-Zoom-AMN23.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-palier1-AMN24.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $VerificationPath)) {
    throw "Fichier de verification introuvable : $VerificationPath"
}

$allowedRoots = @(
    (Resolve-Path -LiteralPath "$env:USERPROFILE\Documents\Zoom").Path,
    (Resolve-Path -LiteralPath "$env:USERPROFILE\Documents\LIVRES FACTORY").Path
)

$items = Import-Csv -Path $VerificationPath
$protectedSources = @()

if (Test-Path -LiteralPath $ExclusionPath) {
    $protectedSources = @(Import-Csv -Path $ExclusionPath | ForEach-Object { $_.source })
}

$protectedZoomDatePrefixes = @(
    "$env:USERPROFILE\Documents\Zoom\2026-05-19",
    "$env:USERPROFILE\Documents\Zoom\2026-05-12",
    "$env:USERPROFILE\Documents\Zoom\2026-05-05"
)

$log = @()

Write-Host "AMN-24 - Liberation locale controlee du palier 1"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION SUPPRESSION LOCALE' } else { 'SIMULATION' })"
Write-Host "Elements verifies : $($items.Count)"
Write-Host ""

foreach ($item in $items) {
    $status = "simulation"
    $message = "suppression locale simulee"
    $source = $item.source
    $destination = $item.destination

    if ($item.verification -ne "OK_TAILLE_FICHIERS") {
        $status = "refuse"
        $message = "verification non OK"
    }
    elseif ($protectedSources -contains $source) {
        $status = "refuse"
        $message = "source protegee par fichier exclusions"
    }
    elseif ($protectedZoomDatePrefixes | Where-Object { $source.StartsWith($_, [System.StringComparison]::OrdinalIgnoreCase) }) {
        $status = "refuse"
        $message = "source protegee par date Zoom recente"
    }
    elseif (-not (Test-Path -LiteralPath $destination)) {
        $status = "refuse"
        $message = "destination E absente"
    }
    elseif (-not (Test-Path -LiteralPath $source)) {
        $status = "deja_absent"
        $message = "source deja absente"
    }
    else {
        $resolvedSource = (Resolve-Path -LiteralPath $source).Path
        $isAllowed = $false

        foreach ($root in $allowedRoots) {
            if ($resolvedSource.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase)) {
                $isAllowed = $true
                break
            }
        }

        if (-not $isAllowed) {
            $status = "refuse"
            $message = "source hors racines autorisees"
        }
        elseif ($Execute) {
            try {
                Remove-Item -LiteralPath $resolvedSource -Recurse -Force -ErrorAction Stop
                $status = "supprime_localement"
                $message = "source retiree de C:, archive conservee sur E:"
            }
            catch {
                $status = "non_supprime"
                $message = $_.Exception.Message
            }
        }
    }

    Write-Host "$status : $source"

    $log += [PSCustomObject]@{
        date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        mode=$(if ($Execute) { "execution" } else { "simulation" })
        source=$source
        destination=$destination
        source_octets=$item.source_octets
        verification=$item.verification
        statut=$status
        message=$message
    }
}

$log | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle AMN-24 : suppression limitee aux elements copies et verifies du palier 1."
