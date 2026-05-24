# AMN-30 - Liberation locale controlee de D:\VIDEO et D:\Koutoubia

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Liberer localement :

- `D:\VIDEO`
- `D:\Koutoubia`

Condition :

les deux dossiers ont ete copies et verifies sur `E:` dans AMN-29.

## 2. Regles

Supprimer uniquement les sources :

- presentes dans `verification-D-VIDEO-Koutoubia-AMN29.csv` ;
- verifiees `OK_TAILLE_FICHIERS` ;
- dont l archive existe encore sur `E:`.

Ne pas toucher :

- `D:\pagefile.sys` ;
- `D:\DumpStack.log` ;
- `D:\System Volume Information` ;
- tout autre dossier de `D:` non verifie.

## 3. Resultat attendu

Liberer environ `29,25 Gio` sur `D:`.

## 4. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-D-VIDEO-Koutoubia-AMN30.ps1" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Elements supprimes localement | 2 |
| Volume libere sur `D:` | environ 29,25 Gio |
| `D:\VIDEO` | absent apres liberation |
| `D:\Koutoubia` | absent apres liberation |
| Archive `VIDEO` sur `E:` | 4 fichiers, environ 16,71 Gio |
| Archive `Koutoubia` sur `E:` | 4265 fichiers, environ 12,54 Gio |
| Espace libre `D:` apres AMN-30 | environ 152,61 Gio |
| Espace libre `E:` apres AMN-30 | environ 495,30 Gio |

## 5. Etat restant sur D

| Element restant | Taille | Decision |
|---|---:|---|
| `D:\pagefile.sys` | environ 24,00 Gio | ne pas toucher manuellement |
| `D:\DONNEES` | environ 10,08 Gio | prochain palier possible |
| `D:\Dossiers_Regroupements` | environ 8,61 Gio | prochain palier possible |
| `D:\DOSSIER 22-23` | environ 0,13 Gio | faible |
| `D:\DOSSIER 2023-2024` | environ 0,12 Gio | faible |
| `D:\Lecteur USB` | vide | racine conservee |

## 6. Conclusion

AMN-30 est validee.

`D:` dispose maintenant d environ `152,61 Gio` libres.

Le disque peut servir de zone de travail secondaire ou de relais propre pour les prochains paliers.
