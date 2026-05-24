# AMN-20 - Defi moins 50 Go, analyse de faisabilite

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : analyse realisee, aucune suppression executee

## 1. Objectif

Reporter l installation de R, RStudio et Quarto.

Nouvel objectif :

chercher si `C:` peut encore etre soulage d environ `50 Go` supplementaires.

But methodologique :

appliquer l atelier AMN a une echelle plus ambitieuse, sans casser l environnement Windows.

## 2. Etat de depart

| Indicateur | Valeur |
|---|---:|
| Espace libre actuel `C:` | environ 103,17 Gio |
| Espace utilise actuel `C:` | environ 176,63 Gio |
| Objectif supplementaire souhaite | environ 50 Go |
| Cible theorique si objectif atteint | environ 150 Gio libres |

## 3. Conclusion rapide

L objectif `-50 Go` est ambitieux.

Il n est pas realiste avec seulement :

- cookies ;
- caches navigateurs ;
- fichiers temporaires ;
- doublons de `Downloads`.

Ces zones ont deja ete traitees.

Pour gagner encore fortement, il faut passer a des decisions d application :

- desinstaller proprement certains outils lourds ;
- deplacer certains projets ;
- garder les dossiers recents importants hors suppression ;
- eviter toute suppression manuelle dans Windows ou Program Files.

## 4. Cartographie des grandes masses

### Zones personnelles

| Zone | Taille |
|---|---:|
| `C:\Users\Utilisateur\AppData` | environ 27,43 Gio |
| `C:\DEV` | environ 8,45 Gio |
| `C:\Users\Utilisateur\Documents` | environ 5,66 Gio |
| `C:\Users\Utilisateur\OneDrive` | environ 3,85 Gio |
| `C:\Users\Utilisateur\.vscode` | environ 2,51 Gio |
| `C:\Users\Utilisateur\Desktop` | environ 2,22 Gio |
| `C:\Users\Utilisateur\Downloads` | environ 1,71 Gio |

### AppData Local

| Zone | Taille | Decision preliminaire |
|---|---:|---|
| `Temp` | environ 6,09 Gio | anciens fichiers verrouilles, ne pas forcer |
| `Programs` | environ 3,38 Gio | contient applications utilisateur |
| `Packages` | environ 2,05 Gio | apps Windows, prudence |
| `Perplexity` / Comet | environ 1,96 Gio | candidat si non utilise |
| `Microsoft` | environ 1,78 Gio | prudence |
| `Google` | environ 1,37 Gio | caches deja nettoyes, conserver donnees |
| `AzureFunctionsTools` | environ 0,90 Gio | candidat developpement |
| `ms-playwright` | environ 0,67 Gio | candidat si tests navigateur non utilises |
| `Postman` | environ 0,50 Gio | candidat si non utilise |

### Program Files

| Zone | Taille | Decision preliminaire |
|---|---:|---|
| Microsoft Visual Studio | environ 9,05 Gio | candidat fort si non utilise |
| dotnet | environ 4,80 Gio | lie a Visual Studio / .NET |
| Docker | environ 3,67 Gio | candidat fort si Docker non utilise |
| Common Files | environ 2,52 Gio | ne pas traiter manuellement |
| Adobe | environ 1,37 Gio | candidat seulement via desinstallation officielle |
| WSL | environ 0,80 Gio | candidat si WSL non utilise |

### ProgramData

| Zone | Taille | Decision preliminaire |
|---|---:|---|
| `C:\ProgramData\Microsoft\VisualStudio\Packages` | environ 10,03 Gio | cache Visual Studio, a traiter via outils officiels |
| `C:\ProgramData\Package Cache` | environ 0,83 Gio | cache installateurs, prudence |

## 5. Gros bloc identifie : Visual Studio

Visual Studio represente approximativement :

| Composant | Taille |
|---|---:|
| `C:\Program Files\Microsoft Visual Studio` | environ 9,05 Gio |
| `C:\ProgramData\Microsoft\VisualStudio` | environ 10,04 Gio |
| total visible | environ 19,09 Gio |

Elements detectes :

- Visual Studio Community 2026 ;
- Visual Studio Build Tools 2022 ;
- nombreux composants .NET / Windows SDK / MAUI / Android / iOS ;
- `dotnet` environ 4,80 Gio.

Decision AMN :

ne pas supprimer manuellement.

Option correcte :

desinstallation ou modification via Visual Studio Installer.

## 6. Docker / WSL

Deja fait :

- les donnees locales Docker/WSL ont ete archivees vers `E:`.

Reste :

| Zone | Taille |
|---|---:|
| `C:\Program Files\Docker` | environ 3,67 Gio |
| `C:\Program Files\WSL` | environ 0,80 Gio |

Decision AMN :

si Docker/WSL ne sont pas utilises, utiliser la desinstallation officielle.

Ne pas supprimer manuellement ces dossiers.

## 7. Estimation des gains possibles

| Scenario | Gain probable | Risque |
|---|---:|---|
| Desinstaller Docker Desktop | environ 3 a 4 Gio | faible si Docker non utilise |
| Desinstaller WSL composant utilisateur | environ 0,8 Gio | faible si aucune distribution WSL |
| Desinstaller Visual Studio Community / Build Tools | environ 15 a 25 Gio | moyen a fort pour developpement .NET/C++ |
| Nettoyer/retirer caches VS via outil officiel | environ 5 a 10 Gio | moyen |
| Desinstaller Comet/Perplexity | environ 2 Gio | faible si non utilise |
| Desinstaller Postman | environ 0,5 Gio | faible si non utilise |
| Deplacer `C:\DEV\CLPrepas` | environ 7 Gio | non recommande pour l instant, dossier recent |
| Deplacer `Documents` partiellement | jusqu a 5,66 Gio | a auditer, risque metier |

Gain total realiste sans toucher aux projets recents :

environ `25 a 35 Gio`.

Gain `50 Go` possible seulement avec decisions fortes :

- Visual Studio / Build Tools ;
- Docker / WSL ;
- certains outils utilisateur ;
- eventuellement deplacement de projets.

## 8. Regles de securite pour la suite

1. Ne pas supprimer manuellement `Program Files`.
2. Ne pas supprimer manuellement `ProgramData\Microsoft`.
3. Utiliser uniquement les desinstallateurs officiels.
4. Documenter avant/apres chaque desinstallation.
5. Garder `CLPrepas` hors action tant que l utilisateur le considere recent.
6. Ne pas toucher a Windows Installer directement.
7. Conserver une trace AMN de chaque decision.

## 9. Prochaine decision proposee

AMN-21 doit choisir une piste :

1. Desinstaller Docker Desktop officiellement.
2. Evaluer Visual Studio Installer pour retirer workloads inutiles.
3. Desinstaller Comet/Perplexity si non utilise.
4. Auditer `Documents` avant tout deplacement.

Recommandation :

commencer par Docker Desktop et WSL, car l utilisateur indique qu ils ne sont pas utilises pour le moment.

Puis seulement ensuite examiner Visual Studio.
