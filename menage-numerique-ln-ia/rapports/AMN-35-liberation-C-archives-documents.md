# AMN-35 - Liberation locale C: archives et documents AMN-34

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Liberer localement sur `C:` les fichiers archives/documents lourds copies et verifies dans AMN-34.

Validation explicite recue de l'utilisateur le 2026-05-24.

## 2. Condition prealable

Les 23 fichiers sources AMN-34 ont ete copies vers :

`D:\ARCHIVE-C-LN-IA-2026\AMN-34-rafraichissement-C`

Une archive ZIP a aussi ete creee :

`D:\ARCHIVE-C-LN-IA-2026\AMN-34-rafraichissement-C.zip`

Verification AMN-34 :

| Indicateur | Valeur |
|---|---:|
| Fichiers verifies OK taille | 23 |
| Echecs de verification | 0 |
| Volume source | environ 1,30 Gio |
| Taille ZIP | environ 1,25 Gio |

## 3. Regles

Supprimer uniquement les fichiers :

- presents dans `verification-C-archives-documents-AMN34.csv` ;
- verifies `OK_TAILLE` ;
- dont la copie existe encore sur `D:` ;
- situes sous `Desktop`, `Downloads` ou `Documents`.

Ne pas toucher :

- `AppData` ;
- `OneDrive` ;
- dossiers systeme ;
- tout fichier non liste dans AMN-34.

## 4. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-C-archives-documents-AMN35.ps1" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Fichiers supprimes localement | 23 |
| Fichiers refuses | 0 |
| Fichiers non supprimes | 0 |

## 5. Verification post-liberation

| Controle | Resultat |
|---|---:|
| Sources encore presentes sur `C:` | 0 |
| Copies presentes sur `D:` | 23 |
| ZIP present sur `D:` | oui |

## 6. Etat disque apres liberation

| Disque | Libre | Utilise |
|---|---:|---:|
| `C:` | environ 105,73 Gio | environ 174,07 Gio |
| `D:` | environ 168,82 Gio | environ 26,98 Gio |

Gain observe sur `C:` : environ 1,30 Gio.

## 7. Fichiers produits

- `scripts/liberation-C-archives-documents-AMN35.ps1`
- `rapports/journal-liberation-C-archives-documents-AMN35.csv`
- `rapports/verification-post-liberation-C-archives-documents-AMN35.csv`
- `rapports/AMN-35-liberation-C-archives-documents.md`

## 8. Conclusion

AMN-35 est validee.

Le palier archives/documents AMN-34 a ete libere localement de `C:`.

Les copies structurees et le ZIP restent conserves sur `D:`.
