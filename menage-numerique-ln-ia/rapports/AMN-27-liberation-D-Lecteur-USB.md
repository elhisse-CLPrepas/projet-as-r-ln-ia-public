# AMN-27 - Liberation locale controlee de D:\Lecteur USB

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Liberer localement le dossier :

`D:\Lecteur USB`

Condition :

les elements ont ete copies et verifies dans AMN-26.

Destination d archive :

`E:\ARCHIVE-LN-IA-2026\12-D-Lecteur-USB-AMN26`

## 2. Regles de securite

Un element peut etre supprime de `D:` seulement si :

- il est present dans `verification-D-Lecteur-USB-AMN26.csv` ;
- sa verification est `OK_TAILLE_FICHIERS` ;
- sa destination existe encore sur `E:` ;
- sa source est sous `D:\Lecteur USB` ;
- la racine `D:\Lecteur USB` elle-meme n est pas supprimee par securite.

## 3. Resultat attendu

Liberer environ `18,78 Gio` sur `D:`.

Aucune action sur `C:`.

Aucune action sur les fichiers systeme de `D:`.

## 4. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-D-Lecteur-USB-AMN27.ps1" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Elements supprimes localement | 154 |
| Volume libere sur `D:` | environ 18,78 Gio |
| Sources supprimees encore presentes | 0 |
| Racine `D:\Lecteur USB` | conservee, vide |
| Archive sur `E:` | presente, environ 18,78 Gio |
| Fichiers dans archive | 22938 |
| Espace libre `D:` apres AMN-27 | environ 123,36 Gio |
| Espace libre `E:` apres AMN-27 | environ 524,55 Gio |

## 5. Conclusion

AMN-27 a libere `D:\Lecteur USB` de maniere controlee.

La racine du dossier a ete conservee pour eviter toute suppression trop large.

L archive verifiee reste disponible sur :

`E:\ARCHIVE-LN-IA-2026\12-D-Lecteur-USB-AMN26`
