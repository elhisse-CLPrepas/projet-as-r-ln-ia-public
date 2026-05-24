# AMN-23 - Audit palier 1 Documents Zoom et LIVRES FACTORY

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : audit realise, copie vers E effectuee et verifiee

## 1. Objectif

Preparer le premier palier de liberation supplementaire.

Taille visee :

environ `5 a 6 Gio`.

Perimetre :

- `C:\Users\Utilisateur\Documents\Zoom`
- `C:\Users\Utilisateur\Documents\LIVRES FACTORY`

## 2. Etat avant action

| Indicateur | Valeur |
|---|---:|
| Espace libre `C:` | environ 103,16 Gio |
| Espace libre `E:` | environ 548,93 Gio |
| Taille `Documents\Zoom` | environ 4,16 Gio |
| Taille `Documents\LIVRES FACTORY` | environ 1,49 Gio |
| Total brut | environ 5,65 Gio |

## 3. Regles de conservation

Ne pas supprimer :

- le dossier `C:\Users\Utilisateur\Documents\Zoom` lui-meme ;
- les trois dossiers Zoom les plus recents ;
- les fichiers non copies ou non verifies.

Les trois dossiers Zoom proteges sont listes dans :

`rapports/exclusions-palier1-Zoom-AMN23.csv`

## 4. Resultat du manifeste

| Indicateur | Valeur |
|---|---:|
| Dossiers/fichiers candidats | 68 |
| Volume Zoom protege | environ 0,40 Gio |
| Volume Zoom candidat | environ 4,02 Gio |
| Volume `LIVRES FACTORY` candidat | environ 1,49 Gio |
| Volume total candidat palier 1 | environ 5,51 Gio |

## 5. Fichiers produits

- `rapports/manifeste-palier1-AMN23.csv`
- `rapports/exclusions-palier1-Zoom-AMN23.csv`
- `scripts/transfert-palier1-AMN23.ps1`
- `rapports/AMN-23-audit-palier1-documents.md`
- `rapports/journal-transfert-palier1-AMN23.csv`
- `rapports/verification-palier1-AMN23.csv`
- `rapports/AMN-24-liberation-palier1.md`
- `rapports/journal-liberation-palier1-AMN24.csv`

## 6. Decision proposee

Action suivante :

copier les 68 elements candidats vers :

`E:\ARCHIVE-LN-IA-2026\11-palier1-documents-AMN23`

Important :

cette action est une archive/copie.

Elle ne supprime rien de `C:`.

## 7. Verification attendue

Apres copie :

- verifier que les elements existent sur `E:` ;
- verifier les tailles ;
- produire un journal de transfert ;
- seulement ensuite preparer une liberation locale controlee.

## 8. Conclusion

Le palier 1 est conforme a la strategie :

- il vise environ `5,5 Gio` ;
- il respecte les exclusions Zoom ;
- il ne touche pas au dossier Zoom en bloc ;
- il prepare une action reversible.

## 9. Execution de copie

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\transfert-palier1-AMN23.ps1" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Elements copies vers `E:` | 68 |
| Volume copie | environ 5,51 Gio |
| Elements verifies par taille/nombre de fichiers | 68 |
| Espace libre `C:` apres copie | environ 98,53 Gio |
| Espace libre `E:` apres copie | environ 543,41 Gio |

Destination :

`E:\ARCHIVE-LN-IA-2026\11-palier1-documents-AMN23`

Important :

aucune suppression locale n a ete executee pendant AMN-23.

La liberation locale doit etre traitee dans une etape separee.

## 10. Suite executee dans AMN-24

AMN-24 a execute la liberation locale controlee.

Resultat :

- 64 elements supprimes localement ;
- 4 elements Zoom recents refuses/proteges ;
- environ 5,11 Gio liberes ;
- archive de 5,51 Gio conservee sur `E:`.
