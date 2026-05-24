$ErrorActionPreference = "Continue"
$Path = "C:\texlive\2025\texmf-dist\dvipdfmx"
$LogPath = "C:\DEV\Projet-as-R-ln-ia\menage-numerique-ln-ia\rapports\journal-droits-texlive-dvipdfmx-AMN41.txt"
Set-Content -LiteralPath $LogPath -Value "AMN-41 droits texlive dvipdfmx"
$account = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$grantUser = $account + ":(OI)(CI)F"
takeown.exe /F $Path /R /D O >> $LogPath 2>&1
icacls.exe $Path /grant $grantUser /T /C >> $LogPath 2>&1
attrib.exe -R -S -H "$Path\*" /S /D >> $LogPath 2>&1
Add-Content -LiteralPath $LogPath -Value "done"
