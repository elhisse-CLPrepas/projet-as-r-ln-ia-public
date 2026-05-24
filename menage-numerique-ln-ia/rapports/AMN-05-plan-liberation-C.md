# AMN-05 - Plan de liberation controlee de C:

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-23

## Objectif

Liberer de l espace sur `C:` apres copie et verification des fichiers vers le disque externe `E:`.

## Situation

Les fichiers candidats ont ete copies vers :

`E:\ARCHIVE-LN-IA-2026`

Verification :

80 fichiers OK par SHA256.

Volume archive :

4,1 Go.

## Regle AMN

La copie ne suffit pas a autoriser une suppression automatique.

Une suppression locale doit etre :

- limitee aux fichiers copies ;
- verifiee par hash ;
- non systeme ;
- validee humainement ;
- journalisee.

## Priorite de liberation

Priorite 1 : doublons confirmes

- fichiers avec `(1)` ;
- installateurs en double ;
- archives ZIP identiques ;
- groupes confirmes dans `doublons-confirmes-AMN.csv`.

Priorite 2 : installateurs anciens

- `.exe`
- `.msi`

Priorite 3 : archives projets non actives

- `.zip`
- `.rar`
- `.7z`

## Interdits

- pas de suppression de dossiers systeme ;
- pas de suppression de fichiers non copies ;
- pas de suppression globale de `Downloads` ;
- pas de suppression de documents pedagogiques sans verification ;
- pas de suppression automatique de tout le manifeste.

## Prochaine action technique

Creer une liste `liste-liberation-C-AMN.csv`.

Cette liste devra contenir seulement les fichiers :

- presents dans `C:\Users\Utilisateur\Downloads` ;
- copies sur `E:`;
- verifies OK par SHA256;
- candidats a liberation locale.

La suppression reelle devra etre une etape separee.

## Liste creee

Fichier :

`rapports/liste-liberation-C-AMN.csv`

Contenu :

| Priorite | Nombre |
|---|---:|
| `1-doublon-confirme` | 27 |
| `2-installateur` | 10 |
| `3-archive` | 38 |
| `4-a-verifier` | 5 |

Volume total candidat :

`4,1 Go`

Interpretation :

Ces fichiers peuvent liberer de l espace sur `C:` seulement apres validation humaine, car ils sont deja copies sur `E:` et verifies par SHA256.

## Execution AMN-05

Statut :

`TERMINE`

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-C-AMN.ps1" -Execute
```

Resultats :

| Indicateur | Valeur |
|---|---:|
| Fichiers traites | 80 |
| Suppressions locales realisees | 80 |
| Sources encore presentes sur `C:` | 0 |
| Copies conservees sur `E:` | 80 |
| Volume conserve sur `E:` | 4,1 Go |
| Espace libre `C:` avant liberation | environ 35,3 Go |
| Espace libre `C:` apres liberation | environ 39,4 Gio |

Fichier de journal :

`rapports/journal-liberation-C-AMN.csv`

Controle :

Les fichiers supprimes localement etaient tous presents dans la liste de liberation, copies sur `E:` et verifies par SHA256 avant execution.

## Prochaine etape

`AMN-06 - Audit complementaire des autres zones personnelles`

Perimetres possibles :

- Bureau ;
- Documents ;
- Videos ;
- anciens dossiers de projet dans `C:\DEV`.

Regle :

On garde la meme methode : audit, copie vers `E:`, verification, puis liberation locale separee.
