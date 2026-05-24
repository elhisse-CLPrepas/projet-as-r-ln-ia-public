# AMN-08 - Audit prudent du Bureau

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24

## Objectif

Observer le contenu du Bureau sans toucher a `C:\DEV\CLPrepas`, car ce dossier est recent.

## Perimetre

`C:\Users\Utilisateur\Desktop`

## Synthese

| Indicateur | Valeur |
|---|---:|
| Taille totale estimee du Bureau | 3,04 Go |
| Fichiers analyses | 9935 |
| Dossiers principaux observes | 19 |
| Fichiers de plus de 50 Mo | 7 |
| Volume des candidats de plus de 50 Mo | 829 Mo |

## Dossiers les plus lourds

| Dossier | Taille estimee | Commentaire |
|---|---:|---|
| `0001-Mai-2026` | 0,67 Go | dossier recent, a traiter prudemment |
| `0001Mars 2026` | 0,58 Go | nombreux fichiers |
| `01Decembre-2025 CONCSIENCE COLLECTIVE QUANTIQUE` | 0,42 Go | dossier projet |
| `001 JANVIER 2026 le tout nouveau travail IA` | 0,35 Go | dossier projet |
| `0001Avril-2026` | 0,27 Go | dossier projet |

## Candidats retenus

Le manifeste AMN-08 ne retient que les fichiers de plus de 50 Mo.

Fichier :

`rapports/manifeste-transfert-Bureau-AMN.csv`

## Decision

Le Bureau n est pas une zone prioritaire pour un gros gain disque.

Mais il est utile pour :

- reduire l encombrement visuel ;
- archiver les gros installateurs ;
- reperer les doublons de projets ;
- clarifier les dossiers mensuels.

## Prochaine action

Copier les 7 fichiers candidats vers :

`E:\ARCHIVE-LN-IA-2026\07-bureau-a-archiver`

Puis verifier par SHA256 avant toute liberation locale.

## Execution copie

Statut :

`TERMINE`

| Indicateur | Valeur |
|---|---:|
| Fichiers copies vers `E:` | 7 |
| Volume copie | 829 Mo |
| Verifications SHA256 OK | 7 |
| Echecs SHA256 | 0 |
| Suppressions locales | 0 |

Fichiers produits :

- `rapports/manifeste-transfert-Bureau-AMN.csv`
- `rapports/journal-transfert-Bureau-AMN.csv`
- `rapports/verification-copie-Bureau-E-AMN.csv`
- `rapports/liste-liberation-Bureau-C-AMN.csv`

## Decision apres copie

Ne pas supprimer automatiquement maintenant.

Raison :

Les 7 fichiers sont bien copies et verifies, mais plusieurs appartiennent a des dossiers projet du Bureau.

La liberation locale doit etre une decision separee.

## Prochaine etape proposee

`AMN-09 - Validation manuelle des 7 gros fichiers du Bureau`

Option :

Supprimer localement seulement les fichiers clairement inutiles au fonctionnement quotidien, par exemple des installateurs ou archives deja presentes ailleurs.
