param(
    [string]$ArchiveRoot = "E:\ARCHIVE-LN-IA-2026\10-caches-techniques-AMN17",

    [string]$LogPath = "menage-numerique-ln-ia\rapports\journal-liberation-caches-techniques-AMN17.csv",

    [switch]$IncludeDockerWsl,

    [switch]$IncludeBrowserCaches,

    [switch]$Execute
)

$ErrorActionPreference = "Stop"

function Get-SizeBytes {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        return 0
    }
    $item = Get-Item -LiteralPath $Path -Force
    if ($item.PSIsContainer) {
        return (Get-ChildItem -LiteralPath $Path -File -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum
    }
    return $item.Length
}

function Add-Log {
    param(
        [string]$Path,
        [string]$Action,
        [long]$Bytes,
        [string]$Status,
        [string]$Message,
        [string]$Destination = ""
    )
    $script:Log += [PSCustomObject]@{
        date=(Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        mode=$(if ($Execute) { "execution" } else { "simulation" })
        path=$Path
        destination=$Destination
        action=$Action
        taille_octets=$Bytes
        taille_gio=[math]::Round($Bytes / 1GB, 3)
        statut=$Status
        message=$Message
    }
}

$Log = @()

Write-Host "AMN-17 - Liberation caches techniques"
Write-Host "Mode : $(if ($Execute) { 'EXECUTION' } else { 'SIMULATION' })"
Write-Host "Docker/WSL : $IncludeDockerWsl"
Write-Host "Caches navigateurs : $IncludeBrowserCaches"
Write-Host ""

if ($IncludeDockerWsl) {
    $technicalTargets = @(
        "$env:USERPROFILE\AppData\Local\Docker",
        "$env:USERPROFILE\AppData\Roaming\Docker",
        "$env:USERPROFILE\AppData\Roaming\Docker Desktop",
        "$env:USERPROFILE\AppData\Local\wsl"
    )

    foreach ($target in $technicalTargets) {
        if (-not (Test-Path -LiteralPath $target)) {
            Add-Log -Path $target -Action "archive_vers_E" -Bytes 0 -Status "absent" -Message "dossier absent"
            continue
        }

        $bytes = Get-SizeBytes -Path $target
        $destination = Join-Path $ArchiveRoot ($target -replace '^[A-Za-z]:\\', '' -replace '[\\:]', '_')

        if ($Execute) {
            New-Item -ItemType Directory -Path (Split-Path -Parent $destination) -Force | Out-Null
            try {
                Move-Item -LiteralPath $target -Destination $destination -Force -ErrorAction Stop
                Add-Log -Path $target -Destination $destination -Action "archive_vers_E" -Bytes $bytes -Status "deplace_vers_E" -Message "dossier technique archive sur E:"
            }
            catch {
                Add-Log -Path $target -Destination $destination -Action "archive_vers_E" -Bytes $bytes -Status "non_deplace" -Message $_.Exception.Message
            }
        }
        else {
            Add-Log -Path $target -Destination $destination -Action "archive_vers_E" -Bytes $bytes -Status "simulation" -Message "deplacement vers E simule"
        }
    }
}

if ($IncludeBrowserCaches) {
    $browserRoots = @(
        "$env:USERPROFILE\AppData\Local\Google\Chrome\User Data",
        "$env:USERPROFILE\AppData\Local\Microsoft\Edge\User Data"
    )

    $cacheNames = @("Cache", "Code Cache", "GPUCache", "GrShaderCache", "ShaderCache", "DawnCache", "CacheStorage", "ScriptCache", "component_crx_cache")

    foreach ($root in $browserRoots) {
        if (-not (Test-Path -LiteralPath $root)) {
            Add-Log -Path $root -Action "supprimer_cache_navigateur" -Bytes 0 -Status "absent" -Message "racine navigateur absente"
            continue
        }

        $targets = Get-ChildItem -LiteralPath $root -Directory -Recurse -Force -ErrorAction SilentlyContinue |
            Where-Object { $cacheNames -contains $_.Name }

        foreach ($target in $targets) {
            $bytes = Get-SizeBytes -Path $target.FullName
            if ($bytes -eq 0) {
                continue
            }

            if ($Execute) {
                try {
                    Remove-Item -LiteralPath $target.FullName -Recurse -Force -ErrorAction Stop
                    Add-Log -Path $target.FullName -Action "supprimer_cache_navigateur" -Bytes $bytes -Status "supprime_localement" -Message "cache navigateur supprime sans cookies"
                }
                catch {
                    Add-Log -Path $target.FullName -Action "supprimer_cache_navigateur" -Bytes $bytes -Status "non_supprime" -Message $_.Exception.Message
                }
            }
            else {
                Add-Log -Path $target.FullName -Action "supprimer_cache_navigateur" -Bytes $bytes -Status "simulation" -Message "suppression cache simulee sans cookies"
            }
        }
    }
}

$Log | Export-Csv -Path $LogPath -NoTypeInformation -Encoding UTF8

$summary = $Log | Group-Object statut | ForEach-Object {
    [PSCustomObject]@{
        statut=$_.Name
        count=$_.Count
        gio=[math]::Round(($_.Group | Measure-Object taille_octets -Sum).Sum / 1GB, 2)
    }
}

$summary | Format-Table -AutoSize
Write-Host ""
Write-Host "Journal : $LogPath"
