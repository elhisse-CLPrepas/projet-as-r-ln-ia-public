param(
    [string]$DeviceName = "GrandSUCCES",
    [string]$DestinationRoot = "D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES",
    [string]$LogPath = "menage-numerique-ln-ia\applications\02-smartphone\journaux\copie-smartphone-AMN47.csv"
)

$ErrorActionPreference = "Stop"

$copyFlags = 16 + 512 + 1024

$jobs = @(
    @{ Source = "DCIM"; Destination = "01-Photos\DCIM"; Category = "photos_videos_camera" },
    @{ Source = "Pictures"; Destination = "01-Photos\Pictures"; Category = "photos" },
    @{ Source = "PHOTO SAMEDI 27.11.2021"; Destination = "01-Photos\PHOTO SAMEDI 27.11.2021"; Category = "photos_anciennes" },
    @{ Source = "PHOTOS MARDI 16 NOV 2021"; Destination = "01-Photos\PHOTOS MARDI 16 NOV 2021"; Category = "photos_anciennes" },
    @{ Source = "Movies"; Destination = "02-Videos\Movies"; Category = "videos" },
    @{ Source = "1Videoshow"; Destination = "02-Videos\1Videoshow"; Category = "videos_montage" },
    @{ Source = "FilmoraGo"; Destination = "02-Videos\FilmoraGo"; Category = "videos_montage" },
    @{ Source = "Music"; Destination = "03-Sons\Music"; Category = "sons" },
    @{ Source = "Recorders"; Destination = "03-Sons\Recorders"; Category = "sons" },
    @{ Source = "Voice Recorder"; Destination = "03-Sons\Voice Recorder"; Category = "sons" },
    @{ Source = "Sounds"; Destination = "03-Sons\Sounds"; Category = "sons" },
    @{ Source = "Documents"; Destination = "04-Documents\Documents"; Category = "documents" },
    @{ Source = "Download"; Destination = "04-Documents\Download"; Category = "documents_telechargements" },
    @{ Source = "CamScanner"; Destination = "04-Documents\CamScanner"; Category = "documents_scans" },
    @{ Source = "WhatsApp"; Destination = "05-WhatsApp\WhatsApp"; Category = "whatsapp" },
    @{ Source = "WhatsApp Business"; Destination = "05-WhatsApp\WhatsApp Business"; Category = "whatsapp_business" },
    @{ Source = "Telegram"; Destination = "06-A-trier\Telegram"; Category = "messagerie_a_trier" },
    @{ Source = "MEGA"; Destination = "06-A-trier\MEGA"; Category = "cloud_a_trier" },
    @{ Source = "Personal Branding"; Destination = "06-A-trier\Personal Branding"; Category = "dossier_a_trier" },
    @{ Source = "Sami"; Destination = "06-A-trier\Sami"; Category = "dossier_a_trier" },
    @{ Source = "TIR FAMILY GS"; Destination = "06-A-trier\TIR FAMILY GS"; Category = "dossier_a_trier" }
)

function Get-PhoneRoot {
    param([string]$Name)

    $shell = New-Object -ComObject Shell.Application
    $computer = $shell.Namespace(17)
    $device = $computer.Items() | Where-Object { $_.Name -eq $Name -or $_.Name -like "*$Name*" } | Select-Object -First 1
    if (-not $device) {
        throw "Smartphone introuvable : $Name"
    }

    $roots = @($device.GetFolder.Items())
    $phone = $roots | Where-Object { $_.Name -eq "Phone" } | Select-Object -First 1
    if (-not $phone) {
        $phone = $roots | Select-Object -First 1
    }
    if (-not $phone) {
        throw "Stockage interne non visible. Debloquer le telephone et verifier MTP."
    }

    return $phone
}

function Get-DirectItems {
    param($FolderItem)
    return @($FolderItem.GetFolder.Items())
}

New-Item -ItemType Directory -Force -Path (Split-Path -Parent $LogPath) | Out-Null
New-Item -ItemType Directory -Force -Path $DestinationRoot | Out-Null

$rows = @()

Write-Host "AMN-47 - Copie smartphone vers D:"
Write-Host "Telephone : $DeviceName"
Write-Host "Destination : $DestinationRoot"
Write-Host "Suppression : aucune"
Write-Host ""

foreach ($job in $jobs) {
    $now = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    $sourceName = $job.Source
    $destination = Join-Path $DestinationRoot $job.Destination
    New-Item -ItemType Directory -Force -Path $destination | Out-Null

    try {
        $phone = Get-PhoneRoot -Name $DeviceName
        $phoneItems = Get-DirectItems -FolderItem $phone
        $source = $phoneItems | Where-Object { $_.Name -eq $sourceName } | Select-Object -First 1

        if (-not $source) {
            Write-Host "Absent : $sourceName"
            $rows += [PSCustomObject]@{
                date = $now; source = $sourceName; destination = $destination; categorie = $job.Category
                statut = "absent"; message = "Dossier absent ou non visible"
            }
            continue
        }

        Write-Host "Copie lancee : $sourceName -> $destination"
        $destinationShell = (New-Object -ComObject Shell.Application).Namespace($destination)
        if (-not $destinationShell) {
            throw "Destination Shell inaccessible : $destination"
        }

        $destinationShell.CopyHere($source, $copyFlags)
        Start-Sleep -Seconds 3

        $rows += [PSCustomObject]@{
            date = $now; source = $sourceName; destination = $destination; categorie = $job.Category
            statut = "copie_lancee"; message = "Copie MTP lancee par Windows. Verifier la progression dans l'Explorateur."
        }
    }
    catch {
        Write-Host "Erreur : $sourceName -> $($_.Exception.Message)"
        $rows += [PSCustomObject]@{
            date = $now; source = $sourceName; destination = $destination; categorie = $job.Category
            statut = "erreur"; message = $_.Exception.Message
        }
    }

    $rows | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8
}

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle : ne rien supprimer du telephone avant verification sur D:."
