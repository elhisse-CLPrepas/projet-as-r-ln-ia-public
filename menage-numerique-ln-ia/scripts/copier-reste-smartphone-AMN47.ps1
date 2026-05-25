param(
    [string]$DeviceName = "GrandSUCCES",
    [string]$DestinationRoot = "D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES\00-COPIE-TOTALE-RESTE-PHONE-2026-05-25",
    [string]$LogPath = "menage-numerique-ln-ia\applications\02-smartphone\journaux\copie-totale-reste-phone-AMN47.csv"
)

$ErrorActionPreference = "Stop"
$copyFlags = 16 + 512 + 1024

New-Item -ItemType Directory -Force -Path $DestinationRoot | Out-Null
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $LogPath) | Out-Null

$shell = New-Object -ComObject Shell.Application
$computer = $shell.Namespace(17)
$device = $computer.Items() | Where-Object { $_.Name -eq $DeviceName -or $_.Name -like "*$DeviceName*" } | Select-Object -First 1

if (-not $device) {
    throw "Smartphone introuvable : $DeviceName"
}

$phone = @($device.GetFolder.Items()) | Where-Object { $_.Name -eq "Phone" } | Select-Object -First 1
if (-not $phone) {
    $phone = @($device.GetFolder.Items()) | Select-Object -First 1
}
if (-not $phone) {
    throw "Stockage interne Phone introuvable. Debloquer le telephone et verifier le mode MTP."
}

$phoneItems = @($phone.GetFolder.Items())
$destShell = $shell.Namespace($DestinationRoot)
if (-not $destShell) {
    throw "Destination Shell inaccessible : $DestinationRoot"
}

$rows = @()

Write-Host "AMN-47 - Copie totale du reste visible du smartphone"
Write-Host "Telephone : $DeviceName"
Write-Host "Destination : $DestinationRoot"
Write-Host "Elements racine visibles : $($phoneItems.Count)"
Write-Host "Suppression : aucune"
Write-Host ""

foreach ($item in ($phoneItems | Sort-Object Name)) {
    $count = ""
    try {
        $count = @($item.GetFolder.Items()).Count
    }
    catch {
        $count = "n/a"
    }

    Write-Host "Copie lancee : $($item.Name) [$($item.Type)]"

    try {
        $destShell.CopyHere($item, $copyFlags)
        $rows += [PSCustomObject]@{
            date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
            source = $item.Name
            type = $item.Type
            elements_directs = $count
            destination = $DestinationRoot
            statut = "copie_lancee"
            message = "Copie remise a Windows/MTP; verifier la progression dans l'Explorateur."
        }
    }
    catch {
        $rows += [PSCustomObject]@{
            date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
            source = $item.Name
            type = $item.Type
            elements_directs = $count
            destination = $DestinationRoot
            statut = "erreur"
            message = $_.Exception.Message
        }
    }

    $rows | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8
    Start-Sleep -Seconds 2
}

Write-Host ""
Write-Host "Journal : $LogPath"
Write-Host "Regle : ne rien supprimer tant que la copie D: n'est pas verifiee."
