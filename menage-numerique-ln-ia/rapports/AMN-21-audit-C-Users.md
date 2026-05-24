# AMN-21 - Audit du dossier C:\Users

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : audit realise, aucune suppression executee

## 1. Objectif

Analyser le dossier :

`C:\Users`

But :

identifier ce qui peut encore etre nettoye, archive ou laisse intact dans la suite du defi AMN.

## 2. Etat de C

| Indicateur | Valeur |
|---|---:|
| Espace libre `C:` | environ 103,16 Gio |
| Espace utilise `C:` | environ 176,64 Gio |

## 3. Vue generale de C:\Users

| Dossier | Taille apparente | Decision |
|---|---:|---|
| `C:\Users\Utilisateur` | environ 45,76 Gio | vrai profil utilisateur, audit prioritaire |
| `C:\Users\All Users` | environ 11,41 Gio | jonction systeme vers `C:\ProgramData`, ne pas traiter ici |
| `C:\Users\Default` | negligeable | profil modele Windows, ne pas toucher |
| `C:\Users\Public` | negligeable | dossier public Windows, ne pas toucher |
| `C:\Users\Default User` | jonction systeme | ne pas toucher |
| `C:\Users\CodexSandboxOffline` | negligeable | dossier systeme/cache, ne pas toucher sans besoin |

## 4. Regle importante

`C:\Users\All Users` n est pas un dossier utilisateur normal.

Il est marque :

- cache ;
- systeme ;
- point de jonction ;
- non indexe.

Il pointe vers des donnees de type `ProgramData`.

Decision :

ne pas le nettoyer comme un dossier utilisateur.

## 5. Detail du profil Utilisateur

| Zone | Taille | Decision preliminaire |
|---|---:|---|
| `AppData` | environ 27,43 Gio | audit prioritaire, prudent |
| `Documents` | environ 5,66 Gio | possible audit metier avant archivage |
| `OneDrive` | environ 3,85 Gio | ne pas supprimer, utiliser options officielles |
| `.vscode` | environ 2,51 Gio | candidat cache/extensions, a auditer |
| `Desktop` | environ 2,22 Gio | deja traite partiellement |
| `Downloads` | environ 1,71 Gio | deja reduit, reste a auditer si besoin |
| `.nuget` | environ 0,91 Gio | candidat cache developpement |
| `Calibre Portable` | environ 0,61 Gio | candidat si non utilise |
| `.codex` | environ 0,50 Gio | conserver pour le travail Codex |
| `.docker` | environ 0,10 Gio | petit reste, prudence |

## 6. Zones interdites ou sensibles

Ne pas supprimer manuellement :

- `NTUSER.DAT` ;
- `ntuser.dat.LOG*` ;
- fichiers `.regtrans-ms` ;
- dossiers `Default`, `Default User`, `All Users` ;
- `AppData` en bloc ;
- OneDrive en bloc.

## 7. Potentiel realiste dans C:\Users

| Piste | Gain potentiel | Risque |
|---|---:|---|
| Audit `.vscode` | jusqu a 2,51 Gio | moyen, extensions/cache |
| Audit `.nuget` | jusqu a 0,91 Gio | faible a moyen |
| Audit `Documents` | jusqu a 5,66 Gio | depend du contenu |
| Audit `OneDrive` officiel | jusqu a 3,85 Gio | cloud, prudence |
| Audit `AppData\Local\Perplexity` | jusqu a 1,96 Gio | faible si Comet non utilise |
| Audit `AppData\Local\AzureFunctionsTools` | jusqu a 0,90 Gio | faible si non utilise |
| Audit `AppData\Local\ms-playwright` | jusqu a 0,67 Gio | faible si tests navigateur non utilises |
| Audit `Calibre Portable` | jusqu a 0,61 Gio | faible si non utilise |

Gain plausible dans `C:\Users` sans casser l environnement :

environ `5 a 12 Gio`, selon decisions.

Ce n est pas suffisant seul pour atteindre `-50 Go`.

## 8. Prochaine etape proposee

AMN-22 :

audit detaille de :

- `.vscode` ;
- `.nuget` ;
- `AppData\Local\Perplexity` ;
- `AppData\Local\AzureFunctionsTools` ;
- `AppData\Local\ms-playwright` ;
- `Documents`.

Objectif :

identifier les caches et dossiers de travail deplacables sans toucher au profil Windows.
