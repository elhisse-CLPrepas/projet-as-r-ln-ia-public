# Rapport de doublons AMN

Projet : Projet-As-R  
Module : AMN - Etape zero  
Etape : AMN-02 bis - Detection ciblee des doublons  
Date : 2026-05-23  
Statut : detection realisee sur les candidats de `audit-disque-AMN.csv`

## Regle

Un doublon doit etre confirme par hash.

Le nom du fichier seul ne prouve pas un doublon.

Au moins une copie doit toujours etre conservee.

## Perimetre

La detection n a pas scanne tout le disque.

Elle a porte uniquement sur les 80 fichiers candidats deja listes dans :

`rapports/audit-disque-AMN.csv`

## Resultat

| Indicateur | Valeur |
|---|---:|
| Fichiers candidats hashes | 80 |
| Fichiers appartenant a un groupe de doublons confirmes | 27 |
| Methode | SHA256 |
| Suppression automatique | 0 |
| Deplacement automatique | 0 |

Fichiers produits :

- `rapports/hash-candidats-AMN.csv`
- `rapports/doublons-confirmes-AMN.csv`

## Groupes de doublons confirmes

| Groupe | Fichiers confirmes identiques | Decision AMN |
|---|---|---|
| GitHub Desktop | `GitHubDesktopSetup-x64.exe` et `GitHubDesktopSetup-x64 (1).exe` | garder une copie, archiver ou quarantainer l autre apres validation |
| Cursor 3.5.17 | `CursorUserSetup-x64-3.5.17.exe` et `(1)` | garder une copie, archiver ou quarantainer l autre apres validation |
| club-tir-maroc-v2 | `club-tir-maroc-v2.zip` et `(1)` | garder la version utile, verifier avant deplacer |
| tir_flashcards_app | `tir_flashcards_app.zip` et `(1)` | garder la version utile, verifier avant deplacer |
| Python installer | `python-3.14.2-amd64 (1).exe` et `(2)` | garder une seule copie si necessaire |
| phys-app v9 | `phys-app (3).zip` et `phys-app-v9.zip` | verifier le nom le plus parlant, conserver une copie |
| phys-app v8 | `phys-app (2).zip`, `phys-app-v8.zip`, `phys-app-v8 (1).zip`, `phys-app-v8 (2).zip` | groupe prioritaire, plusieurs copies identiques |
| phys-app v6 | `phys-app-v6.zip` et `phys-app-v6 (1).zip` | garder une copie |
| docs Python HTML | `python-3.14.2-docs-html.zip` et `(1)` | garder une copie si utile |
| phys-app 1 | `phys-app (1).zip` et `phys-app (1) (1).zip` | garder une copie |
| Archive articles blog | `Archive-articles blog.zip`, `(1)`, `(2)` | garder une copie |
| Bing Wallpaper | `BingWallpaper.exe` et `BingWallpaper (1).exe` | garder une copie si utile |

## Decision

Ces doublons sont des candidats forts au transfert vers archive ou quarantaine.

Ils ne doivent pas etre supprimes directement.

Action recommandee :

1. conserver une copie principale ;
2. copier les autres vers une archive AMN ;
3. verifier pendant quelques jours ;
4. supprimer localement seulement apres validation humaine.

## Conclusion

La detection confirme que `Downloads` contient des doublons reels.

La prochaine etape est :

`AMN-03 - Preparer le transfert controle vers D: ou disque externe`
