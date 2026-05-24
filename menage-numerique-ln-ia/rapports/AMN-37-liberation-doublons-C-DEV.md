# AMN-37 - Liberation locale doublons archives C:\DEV

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Supprimer uniquement les 7 doublons archives confirmes par SHA256 dans `C:\DEV`, apres copie et verification AMN-36 vers `D:`.

Validation explicite recue de l'utilisateur le 2026-05-24.

## 2. Condition prealable

Les archives candidates AMN-36 ont ete copiees vers :

`D:\ARCHIVE-C-LN-IA-2026\AMN-36-DEV-archives-doublons`

Verification AMN-36 :

| Indicateur | Valeur |
|---|---:|
| Archives copiees | 29 |
| Archives verifiees OK taille | 29 |
| Doublons archives confirmes SHA256 | 7 |
| Gain potentiel doublons | environ 0,58 Gio |

## 3. Regles

Supprimer uniquement les fichiers :

- presents dans `liste-liberation-doublons-C-DEV-AMN37.csv` ;
- verifies `OK_TAILLE` dans AMN-36 ;
- dont la copie existe sur `D:` ;
- dont un exemplaire original conserve existe encore sur `C:`.

Ne pas toucher :

- `.git` ;
- `.venv` ;
- `node_modules` ;
- `site-packages` ;
- tout fichier non liste.

## 4. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-doublons-C-DEV-AMN37.ps1" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Doublons supprimes localement | 7 |
| Refus | 0 |
| Non supprimes | 0 |
| Volume libere | environ 0,58 Gio |

## 5. Verification post-liberation

| Controle | Resultat |
|---|---:|
| Sources doublons encore presentes | 0 |
| Copies `D:` presentes | 7 |
| Exemplaires conserves sur `C:` presents | 7 |

## 6. Etat disque apres liberation

| Disque | Libre | Utilise |
|---|---:|---:|
| `C:` | environ 106,30 Gio | environ 173,50 Gio |
| `D:` | environ 166,63 Gio | environ 29,17 Gio |

## 7. Fichiers produits

- `rapports/liste-liberation-doublons-C-DEV-AMN37.csv`
- `scripts/liberation-doublons-C-DEV-AMN37.ps1`
- `rapports/journal-liberation-doublons-C-DEV-AMN37.csv`
- `rapports/verification-post-liberation-doublons-C-DEV-AMN37.csv`
- `rapports/AMN-37-liberation-doublons-C-DEV.md`

## 8. Conclusion

AMN-37 est validee.

Les 7 doublons archives confirmes ont ete supprimes localement de `C:\DEV`.

Pour chaque suppression, une copie sur `D:` et un exemplaire conserve sur `C:` restent disponibles.
