# AMN-43 - Audit dossiers anciens et doublons sur C:

Date : 2026-05-24

Objectif : identifier les prochains leviers raisonnables pour continuer vers l'objectif de 150 Gio libres sur C:, sans suppression immediate.

## Situation disque

| Lecteur | Libre approx. | Taille approx. |
|---|---:|---:|
| C: | 125,58 Gio | 279,80 Gio |
| D: | 156,76 Gio | 195,80 Gio |
| E: | 476,52 Gio | 931,51 Gio |

Objectif C: : 150 Gio libres.

Reste a gagner : environ 24,42 Gio.

## Dossiers anciens ou de travail reperes

Ces dossiers sont des candidats a deplacer vers D: apres copie et verification. Ils ne doivent pas etre supprimes directement.

| Priorite | Dossier | Taille approx. | Fichiers | Remarque |
|---:|---|---:|---:|---|
| 1 | `C:\DEV\CLPrepas` | 6,484 Gio | 11898 | Plus gros candidat raisonnable dans DEV |
| 2 | `C:\DEV\projects` | 0,947 Gio | 18528 | Dossier projets non actif a confirmer |
| 3 | `C:\Users\Utilisateur\Desktop\0001Mars 2026` | 0,386 Gio | 5991 | Ancien dossier de bureau |
| 4 | `C:\Users\Utilisateur\Downloads\SAMI 2024-2025` | 0,376 Gio | 573 | Ancien dossier telechargements |
| 5 | `C:\Users\Utilisateur\Desktop\0001-Mai-2026` | 0,318 Gio | 429 | Dossier recent, prudence |
| 6 | `C:\DEV\mec-quantique` | 0,280 Gio | 7804 | Projet DEV a confirmer |
| 7 | `C:\Users\Utilisateur\Desktop\0001Avril-2026` | 0,210 Gio | 425 | Ancien dossier de bureau |
| 8 | `C:\Users\Utilisateur\Desktop\001 JANVIER 2026 le tout nouveau travail IA` | 0,166 Gio | 159 | Ancien dossier de bureau |
| 9 | `C:\Users\Utilisateur\Desktop\001 FORMATION AUX OUTILS DE IA` | 0,142 Gio | 566 | Ancien dossier de bureau |
| 10 | `C:\Users\Utilisateur\Desktop\0001 Février 2026` | 0,109 Gio | 1064 | Ancien dossier de bureau |

Gain potentiel de cette liste : environ 9,42 Gio si tout est deplace puis libere de C:.

Note : `C:\DEV\Projet-as-R-ln-ia` est l'espace de travail actif. Il est exclu des candidats de deplacement.

## Doublons filtres

Fichier de detail : `menage-numerique-ln-ia\rapports\doublons-personnels-C-AMN43-filtres.csv`

Le filtrage exclut les zones techniques sensibles comme `.git`, `.venv`, `node_modules`, `site-packages` et les fichiers internes d'applications portables.

Synthese :

| Indicateur | Valeur |
|---|---:|
| Groupes de hash | 27 |
| Fichiers doublons supprimables potentiels | 50 |
| Gain potentiel | 0,668 Gio |

Repartition par type :

| Extension | Fichiers | Gain approx. |
|---|---:|---:|
| `.mp4` | 8 | 0,230 Gio |
| `.pdf` | 9 | 0,136 Gio |
| `.pptx` | 7 | 0,119 Gio |
| `.docx` | 15 | 0,089 Gio |
| `.mp3` | 4 | 0,055 Gio |
| `.zip` | 7 | 0,041 Gio |

## Lecture AMN

Les doublons filtres sont propres et utiles pour un petit gain controle, mais ils ne suffisent pas pour atteindre 150 Gio.

Le levier le plus efficace reste le deplacement archive de certains dossiers anciens vers D:, en commencant par :

1. `C:\DEV\CLPrepas`
2. `C:\DEV\projects`
3. les anciens dossiers mensuels du Bureau

## Recommandation prochaine etape

Faire une operation AMN-44 en deux temps :

1. Copier `C:\DEV\CLPrepas` vers `D:\ARCHIVE-C-LN-IA-2026\AMN-44-DEV-anciens\CLPrepas`.
2. Verifier le nombre de fichiers et les octets copies.
3. Demander validation explicite avant liberation de `C:\DEV\CLPrepas`.

Gain attendu pour cette premiere etape : environ 6,48 Gio.

Apres cela, le C: devrait passer d'environ 125,58 Gio libres a environ 132 Gio libres.
