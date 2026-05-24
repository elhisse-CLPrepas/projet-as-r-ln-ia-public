# AMN-24 - Liberation locale controlee du palier 1

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Liberer localement le palier 1 apres copie et verification.

Perimetre :

- anciens elements de `Documents\Zoom` ;
- elements de `Documents\LIVRES FACTORY` ;
- uniquement les elements listes et verifies dans `verification-palier1-AMN23.csv`.

## 2. Regle de securite

Un element peut etre supprime localement seulement si :

- il est present dans `verification-palier1-AMN23.csv` ;
- sa verification est `OK_TAILLE_FICHIERS` ;
- sa destination existe sur `E:` ;
- sa source est sous `Documents\Zoom` ou `Documents\LIVRES FACTORY` ;
- il n appartient pas aux exclusions Zoom.

## 3. Fichiers utilises

- `rapports/verification-palier1-AMN23.csv`
- `rapports/exclusions-palier1-Zoom-AMN23.csv`
- `scripts/liberation-palier1-AMN24.ps1`

## 4. Resultat attendu

Liberer environ `5,51 Gio` sur `C:`.

Le dossier `Documents\Zoom` doit rester present.

Les trois dossiers Zoom proteges doivent rester presents.

## 5. Correction de securite avant execution

La premiere simulation a montre que les dates `LastWriteTime` des dossiers Zoom n etaient pas fiables, car elles avaient ete uniformisees par des operations precedentes.

La protection a donc ete renforcee par date dans le nom du dossier.

Dossiers proteges :

- `2026-05-19`
- `2026-05-12`
- `2026-05-05`

Deux dossiers commencent par `2026-05-05`, donc quatre chemins ont ete proteges au total.

## 6. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-palier1-AMN24.ps1" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Elements supprimes localement | 64 |
| Elements refuses/proteges | 4 |
| Volume supprime localement | environ 5,11 Gio |
| Volume protege | environ 0,40 Gio |
| Sources supprimees encore presentes | 0 |
| Dossiers Zoom proteges encore presents | 4 |
| Espace libre `C:` apres AMN-24 | environ 103,65 Gio |
| Archive palier 1 sur `E:` | environ 5,51 Gio |

## 7. Etat apres liberation

| Zone | Etat |
|---|---:|
| `Documents\Zoom` restant | environ 0,54 Gio |
| `Documents\LIVRES FACTORY` restant | 0 Gio |
| Archive `E:\ARCHIVE-LN-IA-2026\11-palier1-documents-AMN23` | environ 5,51 Gio |

Conclusion :

AMN-24 a libere le palier 1 sans supprimer les dossiers Zoom recents proteges.
