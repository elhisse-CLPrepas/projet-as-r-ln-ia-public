# AMN-28 - Audit de D:\VIDEO et D:\Koutoubia

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : audit realise, copie executee dans AMN-29

## 1. Objectif

Auditer deux gros dossiers du disque `D:` :

- `D:\VIDEO`
- `D:\Koutoubia`

But :

preparer une copie controlee vers `E:` avant toute liberation locale.

## 2. Etat des disques avant AMN-28

| Disque | Libre | Utilise |
|---|---:|---:|
| `D:` | environ 123,36 Gio | environ 72,44 Gio |
| `E:` | environ 524,55 Gio | environ 406,96 Gio |

## 3. Resume du perimetre

| Source | Fichiers | Taille |
|---|---:|---:|
| `D:\VIDEO` | 4 | environ 16,71 Gio |
| `D:\Koutoubia` | 4265 | environ 12,54 Gio |
| Total | 4269 | environ 29,25 Gio |

## 4. Observation

`D:\VIDEO` est presque entierement porte par :

- `VIDEO.mp4` : environ 16,29 Gio ;
- `SESSION5 -TIR- V01.mp4` : environ 0,41 Gio.

`D:\Koutoubia` est une archive applicative/base de donnees ancienne avec beaucoup de fichiers `.mdb`, dossiers `Tmp`, photos et sauvegardes.

## 5. Fichiers produits

- `rapports/manifeste-D-VIDEO-Koutoubia-AMN28.csv`
- `scripts/transfert-D-VIDEO-Koutoubia-AMN28.ps1`
- `rapports/AMN-28-audit-D-VIDEO-Koutoubia.md`

## 6. Destination proposee

`E:\ARCHIVE-LN-IA-2026\13-D-VIDEO-Koutoubia-AMN28`

## 7. Regle AMN-28

AMN-28 est une copie/archive.

Aucune suppression sur `D:` ne doit etre executee dans cette etape.

La liberation locale de `D:\VIDEO` et `D:\Koutoubia` devra etre une etape separee, apres verification.

## 8. Suite AMN-29

AMN-29 a execute la copie et la verification.

Resultat :

- `D:\VIDEO` : 4 fichiers verifies ;
- `D:\Koutoubia` : 4265 fichiers verifies ;
- total : environ 29,25 Gio verifies sur `E:`.

Fichier de controle :

`rapports/verification-D-VIDEO-Koutoubia-AMN29.csv`
