$ErrorActionPreference = "Continue"
$Path = "C:\texlive\2025\texmf-dist"
$LogPath = "C:\DEV\Projet-as-R-ln-ia\menage-numerique-ln-ia\rapports\journal-droits-texlive-texmf-dist-AMN41.txt"
Set-Content -LiteralPath $LogPath -Value "AMN-41 droits texlive texmf-dist"
$account = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$grantUser = $account + ":(OI)(CI)F"
Add-Content -LiteralPath $LogPath -Value "account=$account"
takeown.exe /F $Path /R /D O >> $LogPath 2>&1
icacls.exe $Path /grant $grantUser /T /C >> $LogPath 2>&1
attrib.exe -R -S -H "$Path\*" /S /D >> $LogPath 2>&1
Add-Content -LiteralPath $LogPath -Value "done"
