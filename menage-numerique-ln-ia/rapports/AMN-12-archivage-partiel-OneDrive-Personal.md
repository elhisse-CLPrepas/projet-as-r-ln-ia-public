# AMN-12 - Archivage partiel de OneDrive Personal vers E:

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24

## Objectif

Archiver le contenu de OneDrive Personal vers le disque externe `E:`.

Source :

`C:\Users\Utilisateur\OneDrive`

Destination :

`E:\ARCHIVE-LN-IA-2026\09-onedrive-personal`

## Attention OneDrive

OneDrive est un dossier synchronise avec le cloud.

Une suppression locale peut se repercuter dans le cloud selon la configuration.

AMN-12 ne supprime donc rien localement.

## Audit initial

| Indicateur | Valeur |
|---|---:|
| Fichiers detectes | 4090 |
| Taille totale estimee | 3,85 Gio |
| Fichiers utilisateur retenus | 4087 |
| Fichiers techniques OneDrive exclus | 3 |

## Execution

Deux methodes ont ete tentees :

1. script AMN `transfert-controle-AMN.ps1` ;
2. `robocopy` pour mieux gerer les dossiers volumineux.

Les deux methodes ont rencontre des limites liees aux fichiers OneDrive :

- fichiers verrouilles ;
- fichiers cloud non rapatries localement ;
- delais d attente lors de la copie.

Le processus `robocopy` a ete arrete pour eviter une copie non surveillee.

## Resultat partiel fiable

| Indicateur | Valeur |
|---|---:|
| Fichiers copies avec taille conforme | 3440 |
| Volume copie avec taille conforme | 3,19 Gio |
| Fichiers non copies | 647 |
| Suppressions locales | 0 |

## Fichiers produits

- `rapports/manifeste-transfert-OneDrive-Personal-AMN.csv`
- `rapports/exclusions-techniques-OneDrive-Personal-AMN.csv`
- `rapports/journal-transfert-OneDrive-Personal-AMN.csv`
- `rapports/robocopy-OneDrive-Personal-AMN.log`
- `rapports/verification-partielle-OneDrive-Personal-AMN.csv`

## Decision

AMN-12 est un archivage partiel.

Il ne faut pas liberer localement OneDrive maintenant.

Avant toute liberation de `C:\Users\Utilisateur\OneDrive`, il faut choisir une strategie OneDrive :

1. utiliser l option OneDrive `Liberer de l espace` si disponible ;
2. ou rapatrier d abord tous les fichiers cloud localement ;
3. ou traiter seulement des sous-dossiers confirmes comme copies et non sensibles.

## Prochaine etape conseillee

`AMN-13 - Strategie OneDrive sans risque cloud`

Objectif :

Decider comment reduire l espace local OneDrive sans supprimer les fichiers du cloud par erreur.
