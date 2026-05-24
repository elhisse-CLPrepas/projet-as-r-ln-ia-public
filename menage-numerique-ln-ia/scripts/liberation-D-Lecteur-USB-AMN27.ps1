param(
    [string]$VerificationPath = "menage-numerique-ln-ia\rapports\verification-D-Lecteur-USB-AMN26.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-D-Lecteur-USB-AMN27.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $VerificationPath)) {
    throw "Fichier de verification introuvable : $VerificationPath"
}

$allowedRoot = (Resolve-Path -LiteralPath "D:\Lecteur USB").Path
$items = Import-Csv -Path $VerificationPath
$log = @()

Write-Host "AMN-27 - Liberation locale controlee de D:\Lecteur USB"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION SUPPRESSION LOCALE' } else { 'SIMULATION' })"
Write-Host "Racine autorisee : $allowedRoot"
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

        if (-not $resolvedSource.StartsWith($allowedRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
            $status = "refuse"
            $message = "source hors de D:\Lecteur USB"
        }
        elseif ($resolvedSource -eq $allowedRoot) {
            $status = "refuse"
            $message = "racine D:\Lecteur USB non supprimee par securite"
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
Write-Host "Regle AMN-27 : suppression limitee aux elements de D:\Lecteur USB copies et verifies sur E:."
