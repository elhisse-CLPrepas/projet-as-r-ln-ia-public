$ErrorActionPreference = "Stop"

$Target = "C:\texlive"
$Archive = "D:\ARCHIVE-C-LN-IA-2026\AMN-41-texlive\texlive"
$LogPath = "C:\DEV\Projet-as-R-ln-ia\menage-numerique-ln-ia\rapports\journal-reprise-admin-texlive-AMN41-rapide.txt"

function Write-Log {
    param([string]$Message)
    $line = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $Message"
    Add-Content -LiteralPath $LogPath -Value $line
    Write-Host $line
}

Set-Content -LiteralPath $LogPath -Value "AMN-41 reprise admin rapide suppression TeX Live"
Write-Log "Utilisateur courant=$([System.Security.Principal.WindowsIdentity]::GetCurrent().Name)"
Write-Log "IsAdmin=$(([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))"

if (-not (Test-Path -LiteralPath $Target)) {
    Write-Log "Cible deja absente : $Target"
    exit 0
}

$resolvedTarget = (Resolve-Path -LiteralPath $Target).Path
if ($resolvedTarget -ne "C:\texlive") {
    throw "Cible inattendue : $resolvedTarget"
}

if (-not (Test-Path -LiteralPath $Archive)) {
    throw "Archive absente : $Archive"
}

Write-Log "Archive presente : $Archive"
Write-Log "Arret eventuel tl-tray-menu"
try {
    taskkill.exe /IM tl-tray-menu.exe /F 2>> $LogPath | Out-Null
}
catch {
    Write-Log "tl-tray-menu absent ou deja arrete"
}

Write-Log "Prise de possession administrateurs"
takeown.exe /F $Target /A /R /D O >> $LogPath 2>&1

Write-Log "Attribution droits administrateurs"
icacls.exe $Target /grant "*S-1-5-32-544:(OI)(CI)F" /T /C >> $LogPath 2>&1

Write-Log "Normalisation attributs"
attrib.exe -R -S -H "$Target\*" /S /D >> $LogPath 2>&1

Write-Log "Suppression via cmd rmdir"
cmd.exe /c "rmdir /s /q ""$Target""" >> $LogPath 2>&1

Write-Log "Existe encore=$((Test-Path -LiteralPath $Target))"
