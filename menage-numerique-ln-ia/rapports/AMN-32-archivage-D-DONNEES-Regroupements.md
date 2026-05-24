# AMN-32 - Archivage de D:\DONNEES et D:\Dossiers_Regroupements vers E

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : copie realisee et verifiee

## 1. Objectif

Archiver vers `E:` deux dossiers anciens du disque `D:` :

- `D:\DONNEES`
- `D:\Dossiers_Regroupements`

Raison :

ces dossiers semblent contenir de nombreuses archives anciennes, copies de telechargements, anciens installateurs, documents et regroupements non consultes depuis longtemps.

## 2. Etat avant action

| Disque | Libre | Utilise |
|---|---:|---:|
| `D:` | environ 152,61 Gio | environ 43,19 Gio |
| `E:` | environ 495,30 Gio | environ 436,21 Gio |

## 3. Perimetre

| Source | Fichiers | Taille |
|---|---:|---:|
| `D:\DONNEES` | 24195 | environ 10,08 Gio |
| `D:\Dossiers_Regroupements` | 5266 | environ 8,61 Gio |
| Total | 29461 | environ 18,70 Gio |

## 4. Destination

`E:\ARCHIVE-LN-IA-2026\14-D-DONNEES-Regroupements-AMN32`

## 5. Regle AMN-32

AMN-32 est une copie/archive.

Aucune suppression locale sur `D:` ne doit etre faite avant verification.

## 6. Copie realisee

Destination racine :

`E:\ARCHIVE-LN-IA-2026\14-D-DONNEES-Regroupements-AMN32`

Copies effectuees :

| Source | Destination |
|---|---|
| `D:\DONNEES` | `E:\ARCHIVE-LN-IA-2026\14-D-DONNEES-Regroupements-AMN32\DONNEES` |
| `D:\Dossiers_Regroupements` | `E:\ARCHIVE-LN-IA-2026\14-D-DONNEES-Regroupements-AMN32\Dossiers_Regroupements` |

Logs `robocopy` :

| Source | Fichiers copies | Echecs | Fin |
|---|---:|---:|---|
| `D:\DONNEES` | 24195 | 0 | 2026-05-24 16:04:08 |
| `D:\Dossiers_Regroupements` | 5266 | 0 | 2026-05-24 16:11:23 |

## 7. Verification

Verification par nombre de fichiers et taille totale.

| Source | Destination | Fichiers source | Fichiers destination | Octets source | Octets destination | Statut |
|---|---|---:|---:|---:|---:|---|
| `D:\DONNEES` | `E:\...\DONNEES` | 24195 | 24195 | 10824440197 | 10824440197 | OK |
| `D:\Dossiers_Regroupements` | `E:\...\Dossiers_Regroupements` | 5266 | 5266 | 9250110271 | 9250110271 | OK |

Total archive verifiee : 29461 fichiers, 20074550468 octets, soit environ 18,70 Gio.

## 8. Etat disque apres copie

| Disque | Libre | Utilise |
|---|---:|---:|
| `D:` | environ 152,61 Gio | environ 43,19 Gio |
| `E:` | environ 476,49 Gio | environ 455,02 Gio |

## 9. Fichiers produits

- `rapports/manifeste-D-DONNEES-Regroupements-AMN32.csv`
- `rapports/AMN-32-archivage-D-DONNEES-Regroupements.md`
- `rapports/robocopy-D-DONNEES-AMN32.log`
- `rapports/robocopy-D-Dossiers-Regroupements-AMN32.log`
- `rapports/verification-D-DONNEES-Regroupements-AMN32.csv`

## 10. Decision

AMN-32 est cloturee cote copie/archive.

Au moment de la cloture AMN-32, les dossiers sources restaient presents sur `D:` :

- `D:\DONNEES`
- `D:\Dossiers_Regroupements`

Aucune suppression locale n'avait ete effectuee dans AMN-32.

Suite :

la liberation locale a ete validee explicitement et executee dans `AMN-33 - Liberation locale controlee de D:\DONNEES et D:\Dossiers_Regroupements`.
