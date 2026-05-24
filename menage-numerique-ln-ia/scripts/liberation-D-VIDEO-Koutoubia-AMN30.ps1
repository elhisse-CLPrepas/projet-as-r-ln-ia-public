param(
    [string]$VerificationPath = "menage-numerique-ln-ia\rapports\verification-D-VIDEO-Koutoubia-AMN29.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-D-VIDEO-Koutoubia-AMN30.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $VerificationPath)) {
    throw "Fichier de verification introuvable : $VerificationPath"
}

$allowedRoots = @(
    "D:\VIDEO",
    "D:\Koutoubia"
)

$items = Import-Csv -Path $VerificationPath
$log = @()

Write-Host "AMN-30 - Liberation locale controlee de D:\VIDEO et D:\Koutoubia"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION SUPPRESSION LOCALE' } else { 'SIMULATION' })"
Write-Host "Elements verifies : $($items.Count)"
Write-Host ""

foreach ($item in $items) {
    $source = $item.source
    $destination = $item.destination
    $status = "simulation"
    $message = "suppression locale simulee"

    if ($item.verification -ne "OK_TAILLE_FICHIERS") {
        $status = "refuse"
        $message = "verification non OK"
    }
    elseif (-not (Test-Path -LiteralPath $destination)) {
        $status = "refuse"
        $message = "archive E absente"
    }
    elseif (-not (Test-Path -LiteralPath $source)) {
        $status = "deja_absent"
        $message = "source deja absente"
    }
    else {
        $resolvedSource = (Resolve-Path -LiteralPath $source).Path
        $isAllowed = $false

        foreach ($root in $allowedRoots) {
            if ($resolvedSource.Equals($root, [System.StringComparison]::OrdinalIgnoreCase)) {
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
                $message = "source retiree de D:, archive conservee sur E:"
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
Write-Host "Regle AMN-30 : suppression limitee a D:\VIDEO et D:\Koutoubia copies et verifies sur E:."
