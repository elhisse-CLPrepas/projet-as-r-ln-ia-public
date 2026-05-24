param(
    [string]$TexLiveRoot = "D:\ARCHIVE-C-LN-IA-2026\AMN-41-texlive\texlive\2025"
)

$ErrorActionPreference = "Stop"

$bin = Join-Path $TexLiveRoot "bin\windows"
$pdflatex = Join-Path $bin "pdflatex.exe"
$kpsewhich = Join-Path $bin "kpsewhich.exe"

if (-not (Test-Path -LiteralPath $pdflatex)) {
    throw "pdflatex introuvable : $pdflatex"
}

if (-not (Test-Path -LiteralPath $kpsewhich)) {
    throw "kpsewhich introuvable : $kpsewhich"
}

$env:PATH = "$bin;$env:PATH"

Write-Host "TeX Live active pour cette session PowerShell uniquement."
Write-Host "Bin : $bin"
Write-Host ""

& $pdflatex --version | Select-Object -First 3
Write-Host ""
Write-Host "Configuration detectee :"
& $kpsewhich texmf.cnf
