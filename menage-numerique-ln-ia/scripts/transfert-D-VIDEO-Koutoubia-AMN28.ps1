param(
    [string]$ManifestPath = "menage-numerique-ln-ia\rapports\manifeste-D-VIDEO-Koutoubia-AMN28.csv",

    [string]$DestinationRoot = "E:\ARCHIVE-LN-IA-2026\13-D-VIDEO-Koutoubia-AMN28",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-transfert-D-VIDEO-Koutoubia-AMN28.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ManifestPath)) {
    throw "Manifeste introuvable : $ManifestPath"
}

$items = Import-Csv -Path $ManifestPath
$log = @()

Write-Host "AMN-28 - Transfert controle D:\VIDEO et D:\Koutoubia vers E:"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION COPIE' } else { 'SIMULATION' })"
Write-Host "Destination : $DestinationRoot"
Write-Host "Elements : $($items.Count)"
Write-Host ""

foreach ($item in $items) {
    $source = $item.source
    $destination = Join-Path $DestinationRoot $item.nom
    $status = "simulation"
    $message = "copie simulee"

    if (-not (Test-Path -LiteralPath $source)) {
        $status = "absent"
        $message = "source absente"
    }
    elseif ($Execute) {
        try {
            New-Item -ItemType Directory -Path $DestinationRoot -Force | Out-Null
            Copy-Item -LiteralPath $source -Destination $destination -Recurse -Force -ErrorAction Stop
            $status = "copie"
            $message = "copie vers E realisee"
        }
        catch {
            $status = "erreur"
            $message = $_.Exception.Message
        }
    }

    $log += [PSCustomObject]@{
        date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        mode=$(if ($Execute) { "execution" } else { "simulation" })
        source=$source
        destination=$destination
        type=$item.type
        fichiers=$item.fichiers
        taille_octets=$item.taille_octets
        statut=$status
        message=$message
    }
}

$log | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8

Write-Host "Journal : $LogPath"
Write-Host "Regle AMN-28 : copie/archive uniquement, aucune suppression locale sur D:."
