$ErrorActionPreference = "Stop"

$Target = "C:\texlive"
$Archive = "D:\ARCHIVE-C-LN-IA-2026\AMN-41-texlive\texlive"
$LogPath = "C:\DEV\Projet-as-R-ln-ia\menage-numerique-ln-ia\rapports\journal-reprise-admin-texlive-AMN41.txt"

function Write-Log {
    param([string]$Message)
    $line = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') $Message"
    Add-Content -LiteralPath $LogPath -Value $line
    Write-Host $line
}

Set-Content -LiteralPath $LogPath -Value "AMN-41 reprise admin suppression TeX Live"
Write-Log "Utilisateur courant=$([System.Security.Principal.WindowsIdentity]::GetCurrent().Name)"
Write-Log "IsAdmin=$(([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator))"

$resolvedTarget = (Resolve-Path -LiteralPath $Target).Path
if ($resolvedTarget -ne "C:\texlive") {
    throw "Cible inattendue : $resolvedTarget"
}

if (-not (Test-Path -LiteralPath $Archive)) {
    throw "Archive absente : $Archive"
}

$sourceFiles = Get-ChildItem -LiteralPath $Target -Recurse -File -Force -ErrorAction SilentlyContinue
$archiveFiles = Get-ChildItem -LiteralPath $Archive -Recurse -File -Force -ErrorAction SilentlyContinue
$sourceBytes = ($sourceFiles | Measure-Object Length -Sum).Sum
$archiveBytes = ($archiveFiles | Measure-Object Length -Sum).Sum

Write-Log "Source fichiers=$($sourceFiles.Count) octets=$sourceBytes"
Write-Log "Archive fichiers=$($archiveFiles.Count) octets=$archiveBytes"

if ($archiveBytes -lt $sourceBytes) {
    throw "Archive non conforme, suppression refusee."
}

Write-Log "Archive conforme. Correction des droits sur $Target"

Write-Log "takeown /A /D O"
& takeown.exe /F $Target /A /R /D O *>> $LogPath
$account = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$grantUser = $account + ":(OI)(CI)F"
$grantAdmins = "*S-1-5-32-544:(OI)(CI)F"
Write-Log "icacls grant admins"
& icacls.exe $Target /grant $grantAdmins /T /C *>> $LogPath
Write-Log "icacls grant user $account"
& icacls.exe $Target /grant $grantUser /T /C *>> $LogPath

Write-Log "Suppression de $Target"

Remove-Item -LiteralPath $Target -Recurse -Force -ErrorAction Stop

Write-Log "Suppression terminee. Existe encore=$((Test-Path -LiteralPath $Target))"
