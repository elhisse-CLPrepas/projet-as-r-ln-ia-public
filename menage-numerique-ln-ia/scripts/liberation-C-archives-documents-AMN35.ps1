param(
    [string]$VerificationPath = "menage-numerique-ln-ia\rapports\verification-C-archives-documents-AMN34.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-C-archives-documents-AMN35.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $VerificationPath)) {
    throw "Fichier de verification introuvable : $VerificationPath"
}

$allowedRoots = @(
    "C:\Users\Utilisateur\Desktop",
    "C:\Users\Utilisateur\Downloads",
    "C:\Users\Utilisateur\Documents"
)

$items = Import-Csv -LiteralPath $VerificationPath
$log = @()

Write-Host "AMN-35 - Liberation locale controlee des archives/documents AMN-34 sur C:"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION SUPPRESSION LOCALE' } else { 'SIMULATION' })"
Write-Host "Elements verifies : $($items.Count)"
Write-Host ""

foreach ($item in $items) {
    $source = $item.source
    $destination = $item.destination
    $status = "simulation"
    $message = "suppression locale simulee"

    if ($item.verification -ne "OK_TAILLE") {
        $status = "refuse"
        $message = "verification non OK"
    }
    elseif (-not (Test-Path -LiteralPath $destination)) {
        $status = "refuse"
        $message = "archive D absente"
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
                Remove-Item -LiteralPath $resolvedSource -Force -ErrorAction Stop
                $status = "supprime_localement"
                $message = "source retiree de C:, archive conservee sur D:"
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

$log | Export-Csv -LiteralPath $LogPath -NoTypeInformation -Encoding UTF8

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle AMN-35 : suppression limitee aux fichiers AMN-34 verifies et archives sur D:."
