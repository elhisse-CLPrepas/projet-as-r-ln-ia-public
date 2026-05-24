param(
    [Parameter(Mandatory = $true)]
    [string]$DestinationRoot,

    [string]$ManifestPath = "menage-numerique-ln-ia\rapports\manifeste-transfert-AMN.csv",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-transfert-AMN.csv",

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $ManifestPath)) {
    throw "Manifeste introuvable : $ManifestPath"
}

$manifest = Import-Csv -Path $ManifestPath

Write-Host "AMN - Transfert controle"
Write-Host "Destination racine : $DestinationRoot"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION COPIE' } else { 'SIMULATION' })"
Write-Host "Nombre d elements : $($manifest.Count)"
Write-Host ""

$log = @()

foreach ($item in $manifest) {
    $status = "simulation"
    $message = ""

    if ($item.decision -ne "a_valider") {
        $status = "ignore"
        $message = "decision non validee"
        Write-Host "Ignore, decision non validee : $($item.source)"
        $log += [PSCustomObject]@{date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss"); mode=$(if ($Execute) { "execution" } else { "simulation" }); source=$item.source; destination=""; statut=$status; message=$message}
        continue
    }

    if (-not (Test-Path -LiteralPath $item.source)) {
        $status = "introuvable"
        $message = "source introuvable"
        Write-Host "Source introuvable : $($item.source)"
        $log += [PSCustomObject]@{date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss"); mode=$(if ($Execute) { "execution" } else { "simulation" }); source=$item.source; destination=""; statut=$status; message=$message}
        continue
    }

    $destination = Join-Path $DestinationRoot $item.destination_relative
    $destinationDir = Split-Path -Parent $destination

    if ($Execute) {
        New-Item -ItemType Directory -Force -Path $destinationDir | Out-Null
        if (Test-Path -LiteralPath $destination) {
            $sourceSize = (Get-Item -LiteralPath $item.source).Length
            $destinationSize = (Get-Item -LiteralPath $destination).Length
            if ($sourceSize -eq $destinationSize) {
                $status = "deja_present"
                $message = "destination deja presente avec meme taille"
                Write-Host "Deja present : $destination"
            }
            else {
                $status = "conflit"
                $message = "destination existe avec taille differente"
                Write-Host "Conflit, non copie : $destination"
            }
        }
        else {
            try {
                Copy-Item -LiteralPath $item.source -Destination $destination -ErrorAction Stop
                $status = "copie"
                $message = "copie effectuee"
                Write-Host "Copie : $($item.source) -> $destination"
            }
            catch {
                $status = "erreur_copie"
                $message = $_.Exception.Message
                Write-Host "Erreur copie : $($item.source) -> $message"
            }
        }
    }
    else {
        Write-Host "Simulation : $($item.source) -> $destination"
    }

    $log += [PSCustomObject]@{date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss"); mode=$(if ($Execute) { "execution" } else { "simulation" }); source=$item.source; destination=$destination; statut=$status; message=$message}
}

$log | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle AMN : ne pas supprimer les sources apres copie sans validation humaine."
