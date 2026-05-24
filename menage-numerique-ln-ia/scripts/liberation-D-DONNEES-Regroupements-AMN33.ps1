param(
    [string]$VerificationPath = "menage-numerique-ln-ia\rapports\verification-D-DONNEES-Regroupements-AMN32.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-D-DONNEES-Regroupements-AMN33.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $VerificationPath)) {
    throw "Fichier de verification introuvable : $VerificationPath"
}

$allowedRoots = @(
    "D:\DONNEES",
    "D:\Dossiers_Regroupements"
)

$items = Import-Csv -Path $VerificationPath
$log = @()

Write-Host "AMN-33 - Liberation locale controlee de D:\DONNEES et D:\Dossiers_Regroupements"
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
Write-Host "Regle AMN-33 : suppression limitee a D:\DONNEES et D:\Dossiers_Regroupements copies et verifies sur E:."
