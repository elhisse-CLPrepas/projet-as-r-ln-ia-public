# AMN-36 - Audit et copie C:\DEV archives et doublons vers D:

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : copie preparee et verifiee, doublons liberes dans AMN-37

## 1. Objectif

Chercher de nouveaux fichiers a deplacer de `C:` vers `D:`, avec focus sur :

- les archives dans `C:\DEV` ;
- les doublons confirmes dans `C:\DEV`.

## 2. Etat disque avant action

| Disque | Libre | Utilise |
|---|---:|---:|
| `C:` | environ 105,72 Gio | environ 174,08 Gio |
| `D:` | environ 168,82 Gio | environ 26,98 Gio |

## 3. Audit C:\DEV

Principaux dossiers :

| Dossier | Taille approx. |
|---|---:|
| `C:\DEV\CLPrepas` | environ 7,02 Gio |
| `C:\DEV\projects` | environ 0,99 Gio |
| `C:\DEV\mec-quantique` | environ 0,28 Gio |
| `C:\DEV\Archive-LN-IA-edition` | environ 0,11 Gio |
| `C:\DEV\Projet-as-R-ln-ia` | environ 0,04 Gio |

## 4. Filtrage prudent

Archives retenues :

- extensions : `.zip`, `.rar`, `.7z`, `.tar`, `.gz`, `.iso` ;
- taille minimale : 1 Mio ;
- racine : `C:\DEV`.

Exclusions :

- `.git` ;
- `.venv` ;
- `node_modules` ;
- `site-packages` ;
- fichiers internes de `Calibre Portable\Calibre\app`.

## 5. Resultats

| Categorie | Fichiers | Taille |
|---|---:|---:|
| archives filtrees dans `C:\DEV` | 29 | environ 2,19 Gio |
| doublons archives confirmes SHA256 | 7 | environ 0,58 Gio |

Plus gros candidats :

| Fichier | Taille |
|---|---:|
| `C:\DEV\CLPrepas\LIVRES FACTORY_V1.zip` | environ 1,14 Gio |
| `Calibre.zip` sous `C:\DEV\CLPrepas\LIVRES FACTORY` | environ 0,26 Gio |
| deux autres `Calibre.zip` identiques sous `C:\DEV\CLPrepas` | environ 0,52 Gio total |

## 6. Copie vers D:

Destination :

`D:\ARCHIVE-C-LN-IA-2026\AMN-36-DEV-archives-doublons`

Verification :

| Indicateur | Valeur |
|---|---:|
| Fichiers copies | 29 |
| Fichiers verifies OK taille | 29 |
| Echecs de verification | 0 |
| Volume copie | environ 2,19 Gio |

## 7. Etat disque apres copie

| Disque | Libre | Utilise |
|---|---:|---:|
| `C:` | environ 105,72 Gio | environ 174,08 Gio |
| `D:` | environ 166,63 Gio | environ 29,17 Gio |

`C:` n'a pas ete libere dans AMN-36.

Suite : la liberation locale des 7 doublons confirmes a ete executee dans AMN-37.

## 8. Fichiers produits

- `rapports/manifeste-C-DEV-archives-AMN36.csv`
- `rapports/doublons-C-DEV-archives-filtres-AMN36.csv`
- `rapports/verification-C-DEV-archives-AMN36.csv`
- `rapports/AMN-36-audit-copie-C-DEV-archives-doublons-vers-D.md`
- `D:\ARCHIVE-C-LN-IA-2026\AMN-36-DEV-archives-doublons`

## 9. Decision suivante

Deux options :

1. AMN-37 execute : suppression locale des 7 doublons archives confirmes par SHA256, gain environ 0,58 Gio ;
2. option restante : supprimer les archives non dupliquees deja copiees vers `D:` apres validation explicite, gain complementaire potentiel environ 1,61 Gio.

Recommandation : commencer par les 7 doublons confirmes, puis decider separement pour les archives non dupliquees.
