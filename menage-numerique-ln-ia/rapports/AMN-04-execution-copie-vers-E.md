# AMN-04 - Execution controlee vers disque externe E:

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-23

## Objectif

Copier les fichiers candidats deja audites depuis `C:\Users\Utilisateur\Downloads` vers le disque externe :

`E:\ARCHIVE-LN-IA-2026`

## Situation disque

| Disque | Etat |
|---|---:|
| `C:` | environ 35,2 Go libres sur 279 Go, soit environ 12,6 % |
| `E:` | environ 577 Go libres |

Lecture AMN :

`C:` est trop serre pour travailler confortablement. Le disque externe `E:` peut servir d archive de soulagement.

## Regle de securite

Cette etape copie vers `E:`.

Elle ne supprime rien sur `C:`.

La suppression locale eventuelle viendra seulement apres :

1. verification des copies ;
2. controle du journal ;
3. validation humaine explicite ;
4. eventuelle quarantaine ou suppression controlee.

## Perimetre

Manifest utilise :

`rapports/manifeste-transfert-AMN.csv`

Nombre de candidats :

`80`

Volume approximatif :

`4,1 Go`

## Commande d execution controlee

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\transfert-controle-AMN.ps1" -DestinationRoot "E:\ARCHIVE-LN-IA-2026" -Execute
```

## Journal attendu

`rapports/journal-transfert-AMN.csv`

## Apres execution

Verifier :

- le dossier `E:\ARCHIVE-LN-IA-2026` existe ;
- les sous-dossiers sont crees ;
- le journal indique les copies effectuees ;
- les fichiers sources existent encore sur `C:`.

## Execution realisee

Statut :

`TERMINE`

Resultats :

| Indicateur | Valeur |
|---|---:|
| Fichiers copies vers `E:` | 80 |
| Volume copie | 4,1 Go |
| Statuts `copie` dans le journal | 80 |
| Verifications SHA256 OK | 80 |
| Echecs SHA256 | 0 |
| Suppressions sur `C:` | 0 |

Fichiers de preuve :

- `rapports/journal-transfert-AMN.csv`
- `rapports/verification-copie-E-AMN.csv`

Destination creee :

`E:\ARCHIVE-LN-IA-2026`

Sous-dossiers crees :

- `01-a-verifier`
- `02-archives-projets`
- `03-installateurs-anciens`

## Prochaine etape

`AMN-05 - Liberation controlee de C:`

Cette etape devra selectionner les fichiers sources qui peuvent etre retires de `C:` parce que :

- ils sont copies sur `E:`;
- la copie est verifiee par SHA256;
- ils ne sont pas utiles au fonctionnement local;
- la suppression locale est validee humainement.

## Interdits

- ne pas supprimer automatiquement les originaux ;
- ne pas traiter `C:\Windows`, `Program Files`, `ProgramData`, `AppData` ;
- ne pas faire de nettoyage global de `C:`.
