param(
    [string]$ListPath = "menage-numerique-ln-ia\rapports\liste-liberation-C-AMN.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-C-AMN.csv",

    [string]$Priority = "all",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ListPath)) {
    throw "Liste introuvable : $ListPath"
}

$items = Import-Csv -Path $ListPath

if ($Priority -ne "all") {
    $items = $items | Where-Object { $_.priorite -eq $Priority }
}

Write-Host "AMN - Liberation controlee de C:"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION SUPPRESSION LOCALE' } else { 'SIMULATION' })"
Write-Host "Priorite : $Priority"
Write-Host "Nombre d elements : $($items.Count)"
Write-Host ""

$log = @()

foreach ($item in $items) {
    $status = "simulation"
    $message = ""

    if ($item.verification -ne "OK") {
        $status = "refuse"
        $message = "copie E non verifiee"
        Write-Host "Refuse, verification non OK : $($item.source)"
        $log += [PSCustomObject]@{date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss"); mode=$(if ($Execute) { "execution" } else { "simulation" }); source=$item.source; copie_E=$item.copie_E; priorite=$item.priorite; statut=$status; message=$message}
        continue
    }

    if (-not (Test-Path -LiteralPath $item.copie_E)) {
        $status = "refuse"
        $message = "copie E introuvable"
        Write-Host "Refuse, copie E introuvable : $($item.copie_E)"
        $log += [PSCustomObject]@{date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss"); mode=$(if ($Execute) { "execution" } else { "simulation" }); source=$item.source; copie_E=$item.copie_E; priorite=$item.priorite; statut=$status; message=$message}
        continue
    }

    if (-not (Test-Path -LiteralPath $item.source)) {
        $status = "deja_absent"
        $message = "source deja absente de C:"
        Write-Host "Deja absent : $($item.source)"
        $log += [PSCustomObject]@{date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss"); mode=$(if ($Execute) { "execution" } else { "simulation" }); source=$item.source; copie_E=$item.copie_E; priorite=$item.priorite; statut=$status; message=$message}
        continue
    }

    if ($Execute) {
        Remove-Item -LiteralPath $item.source -Force
        $status = "supprime_localement"
        $message = "source supprimee de C:, copie E conservee"
        Write-Host "Supprime localement : $($item.source)"
    }
    else {
        Write-Host "Simulation suppression locale : $($item.source)"
    }

    $log += [PSCustomObject]@{date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss"); mode=$(if ($Execute) { "execution" } else { "simulation" }); source=$item.source; copie_E=$item.copie_E; priorite=$item.priorite; statut=$status; message=$message}
}

$log | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle AMN : seules les sources copiees et verifiees sur E: sont traitees."
