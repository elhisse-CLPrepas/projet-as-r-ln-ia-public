# AMN-22 - Feuille de route par paliers de 5 a 6 Go

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : planification

## 1. Objectif

Liberer environ `50 Go` supplementaires, mais pas en une seule operation.

Nouvelle strategie :

travailler par paliers de `5 a 6 Go`.

Chaque palier doit etre :

- audite ;
- documente ;
- copie ou archive si necessaire ;
- verifie ;
- execute seulement apres validation ;
- controle apres action.

## 2. Etat de depart

| Indicateur | Valeur |
|---|---:|
| Espace libre `C:` | environ 103,16 Gio |
| Objectif supplementaire | environ 50 Go |
| Taille d un palier | environ 5 a 6 Go |
| Nombre de paliers attendus | environ 8 a 10 |

## 3. Candidats identifies dans C:\Users\Utilisateur

| Zone | Taille | Nature |
|---|---:|---|
| `Documents` | environ 5,66 Gio | donnees utilisateur |
| `.vscode` | environ 2,51 Gio | extensions/cache VS Code |
| `AppData\Roaming\Zoom` | environ 2,02 Gio | donnees application Zoom |
| `AppData\Local\Perplexity` | environ 1,96 Gio | application Comet/Perplexity |
| `.nuget` | environ 0,91 Gio | cache developpement |
| `AppData\Local\AzureFunctionsTools` | environ 0,90 Gio | outils developpement |
| `AppData\Local\ms-playwright` | environ 0,67 Gio | navigateurs de test |
| `Calibre Portable` | environ 0,61 Gio | application portable |
| `AppData\Local\Postman` | environ 0,50 Gio | application Postman |

## 4. Palier 1 propose

Zone :

`C:\Users\Utilisateur\Documents`

Composition principale :

| Sous-zone | Taille |
|---|---:|
| `Documents\Zoom` | environ 4,16 Gio |
| `Documents\LIVRES FACTORY` | environ 1,49 Gio |
| total | environ 5,65 Gio |

Attention :

l utilisateur a deja demande de conserver :

- le dossier `Zoom` ;
- les trois derniers dossiers Zoom.

Donc le palier 1 ne doit pas supprimer `Zoom` en bloc.

Action possible :

- auditer `Documents\Zoom` ;
- conserver les trois derniers dossiers ;
- copier/archiver les anciens elements vers `E:` ;
- liberer seulement les anciens elements verifies.

Alternative :

auditer `LIVRES FACTORY` et determiner s il peut etre deplace vers `E:`.

## 5. Palier 2 propose

Combinaison :

- `.vscode` : environ 2,51 Gio ;
- `AppData\Roaming\Zoom` : environ 2,02 Gio ;
- `.nuget` : environ 0,91 Gio.

Total theorique :

environ `5,44 Gio`.

Decision :

auditer avant action, car `.vscode` et `.nuget` peuvent etre reutilises par les outils de developpement.

## 6. Palier 3 propose

Combinaison :

- `AppData\Local\Perplexity` : environ 1,96 Gio ;
- `AzureFunctionsTools` : environ 0,90 Gio ;
- `ms-playwright` : environ 0,67 Gio ;
- `Calibre Portable` : environ 0,61 Gio ;
- `Postman` : environ 0,50 Gio.

Total theorique :

environ `4,64 Gio`.

Ce palier peut etre complete par un petit audit de `Downloads` ou de caches restants.

## 7. Paliers applicatifs lourds

Pour atteindre vraiment `-50 Go`, les paliers utilisateur ne suffiront pas.

Il faudra probablement ajouter :

- Docker Desktop ;
- WSL ;
- Visual Studio ;
- .NET SDK / workloads ;
- caches Visual Studio officiels.

Ces paliers doivent passer par des desinstallateurs officiels, pas par suppression manuelle.

## 8. Regle de progression

Un palier est valide seulement si :

1. le gain theorique est compris entre 5 et 6 Go ;
2. les elements sont listes ;
3. les elements sensibles sont exclus ;
4. une copie ou archive existe si necessaire ;
5. l espace libre `C:` est mesure avant et apres ;
6. un journal AMN est produit.

## 9. Prochaine etape

AMN-23 :

audit detaille du palier 1 :

`Documents\Zoom` + `Documents\LIVRES FACTORY`.

Objectif :

preparer un palier d environ `5,5 Go`, sans casser les regles de conservation Zoom.
