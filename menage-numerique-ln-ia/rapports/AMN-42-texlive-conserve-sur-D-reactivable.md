# AMN-42 - TeX Live conserve sur D: et reactivable

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : preparation future, aucune modification systeme

## 1. Objectif

Conserver TeX Live sur `D:` pour pouvoir le reutiliser un jour, sans le remettre maintenant sur `C:`.

## 2. Etat actuel

TeX Live a ete retire de `C:` dans AMN-41.

Archive complete conservee :

`D:\ARCHIVE-C-LN-IA-2026\AMN-41-texlive\texlive`

Chemin executable :

`D:\ARCHIVE-C-LN-IA-2026\AMN-41-texlive\texlive\2025\bin\windows`

## 3. Verification

Tests realises :

| Test | Resultat |
|---|---|
| `pdflatex.exe --version` depuis `D:` | OK |
| `kpsewhich texmf.cnf` depuis `D:` | OK |

La configuration detectee pointe vers :

`d:/ARCHIVE-C-LN-IA-2026/AMN-41-texlive/texlive/2025/texmf.cnf`

## 4. Utilisation future sans installation permanente

Script cree :

`scripts/activer-texlive-D-session-AMN42.ps1`

Commande :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\activer-texlive-D-session-AMN42.ps1"
```

Effet :

- ajoute TeX Live au `PATH` de la session PowerShell courante seulement ;
- ne modifie pas le PATH Windows permanent ;
- permet d'utiliser `pdflatex`, `xelatex`, `lualatex`, etc. dans cette session.

## 5. Decision

TeX Live reste stocke sur `D:` comme installation reactivable.

On ne remet pas TeX Live dans le PATH systeme maintenant afin de garder `C:` propre et eviter les traces permanentes.

## 6. Fichiers produits

- `scripts/activer-texlive-D-session-AMN42.ps1`
- `rapports/AMN-42-texlive-conserve-sur-D-reactivable.md`
