# AMN-06 - Audit complementaire des zones personnelles

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-23

## Objectif

Chercher une deuxieme zone de liberation plus importante que `Downloads`, apres validation du processus AMN-05.

## Synthese des zones observees

| Zone | Fichiers | Taille estimee | Decision |
|---|---:|---:|---|
| `C:\Users\Utilisateur\Documents` | 3516 | 18,95 Go | priorite haute |
| `C:\DEV` | 38837 | 8,42 Go | priorite moyenne, prudence projets |
| `C:\Users\Utilisateur\Desktop` | 9935 | 3,04 Go | priorite moyenne |
| `C:\Users\Utilisateur\Pictures` | 8 | 0 Go | faible priorite |
| `C:\Users\Utilisateur\Music` | 1 | 0 Go | faible priorite |
| `C:\Users\Utilisateur\Videos` | 16 | 0 Go | faible priorite |

## Cible retenue

`C:\Users\Utilisateur\Documents\Zoom`

Raison :

- dossier personnel ;
- tres volumineux ;
- nombreux fichiers video ;
- bon candidat a l archivage sur disque externe ;
- peu de risque pour le fonctionnement local de Windows ou des logiciels.

## Resultats Zoom

| Indicateur | Valeur |
|---|---:|
| Taille estimee du dossier Zoom | 17,44 Go |
| Fichiers de plus de 100 Mo | 52 |
| Volume des fichiers Zoom copies | 13,3 Gio |
| Copies vers `E:` | 52 |
| Verifications SHA256 OK | 52 |
| Suppressions locales | 0 |

## Fichiers produits

- `rapports/manifeste-transfert-Zoom-AMN.csv`
- `rapports/journal-transfert-Zoom-AMN.csv`
- `rapports/verification-copie-Zoom-E-AMN.csv`
- `rapports/liste-liberation-Zoom-C-AMN.csv`

## Destination

`E:\ARCHIVE-LN-IA-2026\06-zoom-a-archiver`

## Decision

AMN-06 est valide.

Les gros fichiers Zoom sont maintenant copies et verifies sur `E:`.

## Prochaine etape

`AMN-07 - Liberation controlee des gros fichiers Zoom sur C:`

Condition :

Ne supprimer localement que les 52 fichiers presents dans :

`rapports/liste-liberation-Zoom-C-AMN.csv`

Ils sont copies sur `E:` et verifies par SHA256.
