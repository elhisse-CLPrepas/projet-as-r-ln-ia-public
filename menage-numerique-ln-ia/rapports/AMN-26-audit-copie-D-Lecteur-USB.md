# AMN-26 - Audit et copie controlee de D:\Lecteur USB vers E

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : copie realisee et verifiee

## 1. Objectif

Traiter le premier palier du disque `D:`.

Source :

`D:\Lecteur USB`

Destination :

`E:\ARCHIVE-LN-IA-2026\12-D-Lecteur-USB-AMN26`

## 2. Etat des disques avant copie

| Disque | Libre | Utilise |
|---|---:|---:|
| `D:` | environ 104,53 Gio | environ 91,27 Gio |
| `E:` | environ 543,41 Gio | environ 388,10 Gio |

## 3. Audit du dossier source

| Indicateur | Valeur |
|---|---:|
| Elements racine | 154 |
| Fichiers totaux | 22938 |
| Volume total | environ 18,78 Gio |
| Derniere modification du dossier | 2025-02-20 |

## 4. Principaux sous-dossiers

| Element | Taille |
|---|---:|
| `ups 2017` | environ 7,74 Gio |
| `DOSSIERS DIVERS` | environ 2,83 Gio |
| `files` | environ 1,37 Gio |
| `KPM en Photos` | environ 0,68 Gio |
| `COURS PHYSIQUE` | environ 0,65 Gio |
| `cours  transfert thermique` | environ 0,63 Gio |
| `DOC KPM` | environ 0,62 Gio |
| `dossier pdf` | environ 0,47 Gio |
| `Downloads` | environ 0,37 Gio |
| `LATIS PRO WIN7` | environ 0,36 Gio |

## 5. Fichiers produits

- `rapports/manifeste-D-Lecteur-USB-AMN26.csv`
- `scripts/transfert-D-Lecteur-USB-AMN26.ps1`
- `rapports/AMN-26-audit-copie-D-Lecteur-USB.md`
- `rapports/journal-transfert-D-Lecteur-USB-AMN26.csv`
- `rapports/verification-D-Lecteur-USB-AMN26.csv`

## 6. Regle AMN-26

AMN-26 est une copie/archive.

Aucune suppression sur `D:` ne doit etre executee dans cette etape.

La liberation locale de `D:` devra etre une etape separee, apres verification.

## 7. Livrable attendu

1. Simulation de copie.
2. Copie controlee vers `E:`.
3. Verification par taille et nombre de fichiers.
4. Rapport de controle.
5. Decision separee pour la liberation locale de `D:`.

## 8. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\transfert-D-Lecteur-USB-AMN26.ps1" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Elements copies | 154 |
| Fichiers copies | 22938 |
| Volume copie | environ 18,78 Gio |
| Verification taille/nombre fichiers | 154 OK |
| Source `D:\Lecteur USB` | encore presente |
| Destination `E:` | presente et conforme |
| Espace libre `D:` apres copie | environ 104,53 Gio |
| Espace libre `E:` apres copie | environ 524,55 Gio |

## 9. Conclusion

AMN-26 a archive `D:\Lecteur USB` vers `E:` sans suppression locale.

La liberation locale de `D:\Lecteur USB` peut etre preparee dans une etape separee, uniquement si l utilisateur valide.
