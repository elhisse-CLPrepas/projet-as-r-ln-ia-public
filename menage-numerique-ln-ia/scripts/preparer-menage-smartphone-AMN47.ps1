param(
    [string]$DeviceName = "GrandSUCCES",
    [string]$DestinationRoot = "D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES",
    [string]$AppRoot = "menage-numerique-ln-ia\applications\02-smartphone",
    [string]$LogPath = "menage-numerique-ln-ia\applications\02-smartphone\journaux\preparation-AMN47.csv"
)

$ErrorActionPreference = "Stop"

$folders = @(
    "01-Photos",
    "02-Videos",
    "03-Sons",
    "04-Documents",
    "04-Documents\Anciens-a-verifier",
    "05-WhatsApp",
    "06-A-trier",
    "99-Journaux"
)

$rows = @()

foreach ($folder in $folders) {
    $path = Join-Path $DestinationRoot $folder
    New-Item -ItemType Directory -Force -Path $path | Out-Null
    $rows += [PSCustomObject]@{
        date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        action = "creation_dossier"
        cible = $path
        statut = "ok"
        message = ""
    }
}

New-Item -ItemType Directory -Force -Path (Join-Path $AppRoot "journaux") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $AppRoot "manifestes") | Out-Null

$shell = New-Object -ComObject Shell.Application
$computer = $shell.Namespace(17)
$device = $computer.Items() | Where-Object { $_.Name -eq $DeviceName } | Select-Object -First 1

if ($device) {
    $rows += [PSCustomObject]@{
        date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        action = "detection_smartphone"
        cible = $DeviceName
        statut = "ok"
        message = $device.Type
    }

    try {
        $items = @($device.GetFolder.Items())
        if ($items.Count -gt 0) {
            foreach ($item in $items) {
                $rows += [PSCustomObject]@{
                    date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
                    action = "racine_smartphone"
                    cible = $item.Name
                    statut = "visible"
                    message = $item.Type
                }
            }
        }
        else {
            $rows += [PSCustomObject]@{
                date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
                action = "racine_smartphone"
                cible = $DeviceName
                statut = "vide_ou_verrouille"
                message = "Debloquer le telephone et choisir le mode USB Transfert de fichiers/MTP."
            }
        }
    }
    catch {
        $rows += [PSCustomObject]@{
            date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
            action = "lecture_smartphone"
            cible = $DeviceName
            statut = "erreur"
            message = $_.Exception.Message
        }
    }
}
else {
    $rows += [PSCustomObject]@{
        date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        action = "detection_smartphone"
        cible = $DeviceName
        statut = "introuvable"
        message = "Verifier le cable USB, debloquer le telephone et activer MTP."
    }
}

$manifestPath = Join-Path $AppRoot "manifestes\destinations-AMN47.csv"
$destinationRows = @(
    [PSCustomObject]@{ categorie = "photos"; destination = Join-Path $DestinationRoot "01-Photos"; sources_recommandees = "DCIM\Camera; Pictures" }
    [PSCustomObject]@{ categorie = "videos"; destination = Join-Path $DestinationRoot "02-Videos"; sources_recommandees = "DCIM\Camera; Movies; WhatsApp\Media\WhatsApp Video" }
    [PSCustomObject]@{ categorie = "sons"; destination = Join-Path $DestinationRoot "03-Sons"; sources_recommandees = "Music; Recordings; Voice Recorder; WhatsApp Audio" }
    [PSCustomObject]@{ categorie = "documents"; destination = Join-Path $DestinationRoot "04-Documents"; sources_recommandees = "Documents; Download; Bluetooth" }
    [PSCustomObject]@{ categorie = "whatsapp"; destination = Join-Path $DestinationRoot "05-WhatsApp"; sources_recommandees = "WhatsApp\Media" }
    [PSCustomObject]@{ categorie = "a_trier"; destination = Join-Path $DestinationRoot "06-A-trier"; sources_recommandees = "Tout dossier incertain" }
)
$destinationRows | Export-Csv -Path $manifestPath -NoTypeInformation -Encoding UTF8

$rows | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8

Write-Host "AMN-47 - Preparation menage smartphone"
Write-Host "Telephone attendu : $DeviceName"
Write-Host "Destination : $DestinationRoot"
Write-Host "Journal : $LogPath"
Write-Host "Manifeste destinations : $manifestPath"
Write-Host ""
Write-Host "Regle : copie d'abord, verification ensuite, suppression manuelle seulement apres controle."
