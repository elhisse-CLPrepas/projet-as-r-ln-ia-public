# AMN-29 - Copie et verification de D:\VIDEO et D:\Koutoubia

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Copier vers `E:` les deux dossiers audites dans AMN-28 :

- `D:\VIDEO`
- `D:\Koutoubia`

Destination :

`E:\ARCHIVE-LN-IA-2026\13-D-VIDEO-Koutoubia-AMN28`

## 2. Execution

La premiere copie par script PowerShell a ete partielle :

- `VIDEO` a ete copie partiellement ;
- `Koutoubia` a signale un acces refuse.

Decision :

reprendre la copie avec `robocopy`, sans miroir destructif et sans suppression.

Commandes de reprise :

```powershell
robocopy "D:\VIDEO" "E:\ARCHIVE-LN-IA-2026\13-D-VIDEO-Koutoubia-AMN28\VIDEO" /E /COPY:DAT /DCOPY:DAT /XJ /R:1 /W:1 /NP /LOG:"menage-numerique-ln-ia\rapports\robocopy-D-VIDEO-AMN29.log"
```

```powershell
robocopy "D:\Koutoubia" "E:\ARCHIVE-LN-IA-2026\13-D-VIDEO-Koutoubia-AMN28\Koutoubia" /E /COPY:DAT /DCOPY:DAT /XJ /R:1 /W:1 /NP /LOG:"menage-numerique-ln-ia\rapports\robocopy-D-Koutoubia-AMN29.log"
```

## 3. Verification

| Source | Fichiers source | Fichiers destination | Taille | Verification |
|---|---:|---:|---:|---|
| `D:\VIDEO` | 4 | 4 | environ 16,71 Gio | OK |
| `D:\Koutoubia` | 4265 | 4265 | environ 12,54 Gio | OK |
| Total | 4269 | 4269 | environ 29,25 Gio | OK |

## 4. Etat apres copie

| Disque | Libre | Utilise |
|---|---:|---:|
| `D:` | environ 123,36 Gio | environ 72,44 Gio |
| `E:` | environ 495,30 Gio | environ 436,21 Gio |

## 5. Fichiers produits

- `rapports/journal-transfert-D-VIDEO-Koutoubia-AMN28.csv`
- `rapports/verification-D-VIDEO-Koutoubia-AMN29.csv`
- `rapports/robocopy-D-VIDEO-AMN29.log`
- `rapports/robocopy-D-Koutoubia-AMN29.log`
- `rapports/AMN-29-copie-verification-D-VIDEO-Koutoubia.md`

## 6. Conclusion

AMN-29 est validee.

Les deux dossiers sont copies et verifies sur `E:`.

Aucune suppression locale sur `D:` n a ete executee.

La liberation locale peut etre traitee dans une etape separee.
