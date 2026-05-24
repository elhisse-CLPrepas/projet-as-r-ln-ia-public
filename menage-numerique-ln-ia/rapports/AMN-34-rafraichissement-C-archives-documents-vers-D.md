# AMN-34 - Rafraichissement C: archives et documents lourds vers D:

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : copie archive preparee, liberation locale executee dans AMN-35

## 1. Objectif

Revenir sur `C:` pour preparer un rafraichissement ciblant :

- archives et installateurs (`.zip`, `.rar`, `.7z`, `.iso`, `.msi`, `.exe`, `.msix`) ;
- documents et medias lourds isoles (`.pdf`, `.docx`, `.pptx`, `.mp4`, `.mp3`, `.m4a`) ;
- principalement dans `Desktop`, `Downloads` et `Documents`.

La demande utilisateur vise un deplacement vers `D:`, possiblement sous forme ZIP.

## 2. Etat disque avant action

| Disque | Libre | Utilise |
|---|---:|---:|
| `C:` | environ 104,43 Gio | environ 175,37 Gio |
| `D:` | environ 171,36 Gio | environ 24,44 Gio |

## 3. Perimetre retenu

Zones auditees :

- `C:\Users\Utilisateur\Desktop`
- `C:\Users\Utilisateur\Downloads`
- `C:\Users\Utilisateur\Documents`

Zones exclues de ce palier :

- `C:\Users\Utilisateur\AppData`, a traiter separement ;
- `C:\Users\Utilisateur\OneDrive`, a traiter uniquement par methode OneDrive officielle ;
- fichiers systeme et profils applicatifs actifs.

## 4. Candidats identifies

| Categorie | Fichiers | Taille |
|---|---:|---:|
| archives et installateurs | 17 | environ 0,92 Gio |
| documents et medias lourds | 6 | environ 0,38 Gio |
| Total | 23 | environ 1,30 Gio |

## 5. Destination D:

Copie structuree :

`D:\ARCHIVE-C-LN-IA-2026\AMN-34-rafraichissement-C`

Archive ZIP :

`D:\ARCHIVE-C-LN-IA-2026\AMN-34-rafraichissement-C.zip`

Taille du ZIP : environ 1,25 Gio.

## 6. Verification

Verification par taille fichier a fichier :

| Indicateur | Valeur |
|---|---:|
| Fichiers copies | 23 |
| Fichiers verifies OK taille | 23 |
| Echecs de verification | 0 |

## 7. Etat disque apres copie/archive

| Disque | Libre | Utilise |
|---|---:|---:|
| `C:` | environ 104,43 Gio | environ 175,37 Gio |
| `D:` | environ 168,82 Gio | environ 26,98 Gio |

`C:` n'a pas ete libere dans AMN-34.

Suite : la liberation locale des 23 fichiers sources a ete validee explicitement et executee dans AMN-35.

## 8. Fichiers produits

- `rapports/manifeste-C-archives-documents-AMN34.csv`
- `rapports/verification-C-archives-documents-AMN34.csv`
- `rapports/AMN-34-rafraichissement-C-archives-documents-vers-D.md`
- `D:\ARCHIVE-C-LN-IA-2026\AMN-34-rafraichissement-C`
- `D:\ARCHIVE-C-LN-IA-2026\AMN-34-rafraichissement-C.zip`

## 9. Decision suivante

Deux suites possibles :

1. AMN-35 execute : liberation locale des 23 fichiers sources sur `C:` ;
2. prochain levier possible : cibler un gain plus fort via `AppData\Local\Temp`.

Le potentiel de gain immediat de ce palier est environ 1,30 Gio.

Le potentiel principal observe sur `C:` est `AppData\Local\Temp`, environ 10,67 Gio, a traiter dans une etape separee.
