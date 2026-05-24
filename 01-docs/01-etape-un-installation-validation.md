# Etape 1 - Installation et validation de R, RStudio et Quarto

Date : 2026-05-24

## Objectif

Installer les trois outils de base du Projet-As-R et verifier qu ils repondent correctement.

## Etat avant installation

- `C:` libre avant validation finale : environ 135,87 Go.
- `R` non disponible dans le terminal.
- `quarto` non disponible dans le terminal.
- `winget` non disponible.

## Outils installes

| Outil | Version validee | Emplacement principal |
|---|---|---|
| R | 4.6.0 | `C:\Program Files\R\R-4.6.0` |
| RStudio | 2026.04.0+526 | `C:\Program Files\RStudio` |
| Quarto | 1.9.37 | `C:\Users\Utilisateur\AppData\Local\Apps\Quarto` |

## Installateurs conserves

Les installateurs officiels sont conserves dans :

`05-outputs\installers`

Fichiers :

- `R-4.6.0-win.exe`
- `RStudio-latest.exe`
- `quarto-1.9.37-win.msi`

## Points techniques observes

- PowerShell utilise `r` comme alias interne vers `Invoke-History`.
- Pour eviter l ambiguite, les validations utilisent `Rscript.exe`.
- Quarto a ete installe en mode utilisateur courant, car le mode tous utilisateurs demandait des droits administrateur complets.
- Le terminal courant ne voit pas toujours les changements de `PATH` immediatement apres installation. Un nouveau terminal ou RStudio les verra plus proprement.
- Les packages `knitr` et `rmarkdown` ont ete installes dans la bibliotheque utilisateur :
  `C:\Users\Utilisateur\Documents\R\win-library\4.6`
- Pour rendre Quarto dans la session courante, `R_LIBS_USER` a ete pointe vers cette bibliotheque.

## Commandes de validation

```powershell
& 'C:\Program Files\R\R-4.6.0\bin\Rscript.exe' --version
```

```powershell
& 'C:\Users\Utilisateur\AppData\Local\Apps\Quarto\bin\quarto.cmd' --version
```

```powershell
Get-Package -Name 'RStudio','Quarto','R for Windows 4.6.0'
```

## Resultats valides

- R repond : `R version 4.6.0`.
- Quarto repond : `1.9.37`.
- RStudio est inscrit comme programme installe : `2026.04.0+526`.
- `C:` libre apres installation : environ 133,21 Go.

## Livrables de validation

- Script d installation minimale des packages : `03-scripts\00-install-packages-minimaux.R`
- Script R minimal : `03-scripts\01-test-r-base.R`
- Rapport Quarto minimal : `06-reports\01-premier-rapport.qmd`
- Rapport HTML genere : `06-reports\01-premier-rapport.html`
- Figure de test : `05-outputs\figures\01-notes-test.png`
- Tableau de test : `05-outputs\tables\01-notes-test.csv`

## Decision

L etape 1 est validee :

- R execute un script simple.
- R produit un tableau et une figure.
- Quarto rend un rapport HTML minimal.
- RStudio est installe et pret a etre ouvert pour verifier visuellement la detection de R.

## Prochaine action

Passer a l etape 2 : premiere prise en main de R avec les objets simples, les donnees et les graphiques.
