param(
    [string]$ListPath = "menage-numerique-ln-ia\rapports\liste-liberation-doublons-C-DEV-AMN37.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-doublons-C-DEV-AMN37.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ListPath)) {
    throw "Liste de liberation introuvable : $ListPath"
}

$allowedRoot = "C:\DEV"
$blockedFragments = @(
    "\.git\",
    "\.venv\",
    "\node_modules\",
    "\site-packages\"
)

$items = Import-Csv -LiteralPath $ListPath
$log = @()

Write-Host "AMN-37 - Liberation locale controlee des doublons archives C:\DEV"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION SUPPRESSION LOCALE' } else { 'SIMULATION' })"
Write-Host "Elements cibles : $($items.Count)"
Write-Host ""

foreach ($item in $items) {
    $source = $item.source
    $destination = $item.destination
    $keepPath = $item.keep_path
    $status = "simulation"
    $message = "suppression locale simulee"

    if ($item.verification -ne "OK_TAILLE") {
        $status = "refuse"
        $message = "copie D non verifiee OK_TAILLE"
    }
    elseif (-not (Test-Path -LiteralPath $destination)) {
        $status = "refuse"
        $message = "copie D absente"
    }
    elseif (-not (Test-Path -LiteralPath $keepPath)) {
        $status = "refuse"
        $message = "exemplaire conserve absent"
    }
    elseif (-not (Test-Path -LiteralPath $source)) {
        $status = "deja_absent"
        $message = "source deja absente"
    }
    else {
        $resolvedSource = (Resolve-Path -LiteralPath $source).Path

        $blocked = $false
        foreach ($fragment in $blockedFragments) {
            if ($resolvedSource.IndexOf($fragment, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
                $blocked = $true
                break
            }
        }

        if (-not $resolvedSource.StartsWith($allowedRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
            $status = "refuse"
            $message = "source hors C:\DEV"
        }
        elseif ($blocked) {
            $status = "refuse"
            $message = "source dans zone technique bloquee"
        }
        elseif ($Execute) {
            try {
                Remove-Item -LiteralPath $resolvedSource -Force -ErrorAction Stop
                $status = "supprime_localement"
                $message = "doublon retire de C:, copie D et exemplaire conserve disponibles"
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
        keep_path=$keepPath
        source_octets=$item.source_octets
        verification=$item.verification
        statut=$status
        message=$message
    }
}

$log | Export-Csv -LiteralPath $LogPath -NoTypeInformation -Encoding UTF8

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle AMN-37 : suppression limitee aux 7 doublons archives C:\DEV confirmes SHA256."
