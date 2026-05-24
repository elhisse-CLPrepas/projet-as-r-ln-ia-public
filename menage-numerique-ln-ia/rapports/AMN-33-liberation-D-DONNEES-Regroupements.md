# AMN-33 - Liberation locale controlee de D:\DONNEES et D:\Dossiers_Regroupements

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Liberer localement sur `D:` les deux dossiers archives et verifies dans AMN-32 :

- `D:\DONNEES`
- `D:\Dossiers_Regroupements`

Validation explicite recue de l'utilisateur le 2026-05-24.

## 2. Condition prealable

Les deux dossiers ont ete copies vers :

`E:\ARCHIVE-LN-IA-2026\14-D-DONNEES-Regroupements-AMN32`

La verification AMN-32 indique :

| Source | Archive | Fichiers source | Fichiers archive | Octets source | Octets archive | Statut |
|---|---|---:|---:|---:|---:|---|
| `D:\DONNEES` | `E:\...\DONNEES` | 24195 | 24195 | 10824440197 | 10824440197 | OK |
| `D:\Dossiers_Regroupements` | `E:\...\Dossiers_Regroupements` | 5266 | 5266 | 9250110271 | 9250110271 | OK |

## 3. Regles

Supprimer uniquement les sources :

- presentes dans `verification-D-DONNEES-Regroupements-AMN32.csv` ;
- verifiees `OK_TAILLE_FICHIERS` ;
- dont l'archive existe encore sur `E:` ;
- exactement egales a `D:\DONNEES` ou `D:\Dossiers_Regroupements`.

Ne pas toucher :

- `D:\pagefile.sys` ;
- `D:\DumpStack.log` ;
- `D:\System Volume Information` ;
- tout autre dossier de `D:`.

## 4. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-D-DONNEES-Regroupements-AMN33.ps1" -Execute
```

Resultat :

| Source | Statut |
|---|---|
| `D:\DONNEES` | supprime localement |
| `D:\Dossiers_Regroupements` | supprime localement |

## 5. Verification post-liberation

| Chemin | Etat | Fichiers | Taille |
|---|---|---:|---:|
| `D:\DONNEES` | absent | 0 | 0 |
| `D:\Dossiers_Regroupements` | absent | 0 | 0 |
| `E:\ARCHIVE-LN-IA-2026\14-D-DONNEES-Regroupements-AMN32\DONNEES` | present | 24195 | environ 10,08 Gio |
| `E:\ARCHIVE-LN-IA-2026\14-D-DONNEES-Regroupements-AMN32\Dossiers_Regroupements` | present | 5266 | environ 8,61 Gio |

## 6. Etat disque apres liberation

| Disque | Libre | Utilise |
|---|---:|---:|
| `D:` | environ 171,36 Gio | environ 24,44 Gio |
| `E:` | environ 476,49 Gio | environ 455,02 Gio |

## 7. Fichiers produits

- `scripts/liberation-D-DONNEES-Regroupements-AMN33.ps1`
- `rapports/journal-liberation-D-DONNEES-Regroupements-AMN33.csv`
- `rapports/AMN-33-liberation-D-DONNEES-Regroupements.md`

## 8. Conclusion

AMN-33 est validee.

Les sources locales ont ete supprimees de `D:` apres verification.

L'archive AMN-32 reste conservee sur `E:` avec 29461 fichiers, environ 18,70 Gio.
