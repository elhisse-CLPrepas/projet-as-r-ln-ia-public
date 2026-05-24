# AMN-19 - Budget disque pour R, RStudio et Quarto

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : prevention avant installation

## 1. Objectif

Prevoir l espace que peuvent occuper R, RStudio, Quarto et les premiers packages R.

L objectif n est pas seulement d installer, mais d eviter que `C:` se remplisse a nouveau sans controle.

## 2. Etat de depart

| Indicateur | Valeur |
|---|---:|
| Espace libre `C:` avant installation | environ 103,15 Gio |
| Seuil de confort vise apres installation | au moins 95 Gio libres |
| Budget maximal recommande pour la phase installation | environ 8 Gio |

## 3. Estimation d occupation

| Element | Taille probable | Commentaire |
|---|---:|---|
| R pour Windows | moins de 1 Gio installe | installateur actuel autour de 88 Mo |
| RStudio Desktop | environ 1 a 2 Gio | IDE + dependances locales |
| Quarto | moins de 1 Gio installe | installateur Windows actuel autour de 134 Mo |
| packages R de base atelier | 1 a 3 Gio | tidyverse, ggplot2, readr, dplyr, quarto, knitr, rmarkdown |
| caches et fichiers temporaires | 0,5 a 2 Gio | depend des installations et rendus |
| projets et premiers rapports | moins de 1 Gio au debut | doit rester organise dans le depot |

Budget realiste initial :

environ `4 a 7 Gio`.

Budget prudent :

environ `8 Gio`.

## 4. Zones qui vont grossir

| Zone | Role |
|---|---|
| `C:\Program Files\R` | installation principale de R |
| `C:\Program Files\RStudio` ou dossier Posit | installation RStudio |
| `C:\Program Files\Quarto` | installation Quarto |
| `C:\Users\Utilisateur\AppData\Local\R` | bibliotheques/cache possibles |
| `C:\Users\Utilisateur\Documents\R\win-library` | bibliotheque utilisateur R possible |
| dossier du Projet-As-R | scripts, donnees, rapports |

## 5. Regles de prevention

1. Installer uniquement R, RStudio et Quarto au depart.
2. Installer les packages R par petits lots.
3. Controler l espace apres chaque lot.
4. Ne pas installer Rtools au debut sauf besoin explicite de compilation.
5. Ne pas installer de gros jeux de donnees dans `Downloads`.
6. Garder les donnees scientifiques dans une architecture projet, pas en vrac.
7. Nettoyer les fichiers temporaires apres les rendus Quarto volumineux.

## 6. Seuils AMN

| Seuil | Decision |
|---|---|
| `C:` > 100 Gio libres | situation excellente |
| `C:` entre 95 et 100 Gio libres | situation correcte |
| `C:` entre 90 et 95 Gio libres | surveiller packages/caches |
| `C:` < 90 Gio libres | pause installation, audit avant suite |

## 7. Controle apres installation

Commandes de controle :

```powershell
Get-PSDrive C
```

```powershell
R --version
```

```powershell
quarto --version
```

Controle RStudio :

ouvrir RStudio, verifier que R est detecte, puis fermer.

## 8. Conclusion

Oui, l espace peut etre prevu.

Avec environ `103,15 Gio` libres, l installation de R, RStudio et Quarto est raisonnable.

La vraie prevention consiste a surveiller les packages R, les caches et les donnees de projet.

Decision :

passer a l installation seulement avec un controle apres chaque bloc.
