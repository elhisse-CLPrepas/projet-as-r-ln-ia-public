# AMN-40 - Audit C:\texlive

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : audit realise, liberation executee dans AMN-41

## 1. Objectif

Revoir le dossier :

`C:\texlive`

Contexte : objectif d'approcher `150 Gio` libres sur `C:`.

## 2. Etat observe

| Chemin | Fichiers | Taille |
|---|---:|---:|
| `C:\texlive\2025` | 244349 | environ 9,17 Gio |
| `C:\texlive\texmf-local` | 0 | 0 |

TeX Live est installe en version 2025.

Le profil d'installation indique :

- scheme : `scheme-full` ;
- repertoire principal : `C:/texlive/2025` ;
- integration Windows active ;
- ajout au PATH actif.

## 3. Utilisation systeme

Les commandes suivantes pointent vers `C:\texlive\2025\bin\windows` :

- `pdflatex.exe`
- `xelatex.exe`
- `lualatex.exe`
- `tlmgr.bat`

Le PATH contient :

`C:\texlive\2025\bin\windows`

Il apparait deux fois dans le PATH courant.

## 4. Desinstallation officielle

Une entree Windows existe :

| Nom | Version | Commande |
|---|---|---|
| TeX Live 2025 | 2025 | `C:\texlive\2025\tlpkg\installer\uninst.bat` |

Le script local `uninst.bat` appelle :

`C:\texlive\2025\texmf-dist\scripts\texlive\uninstall-windows.pl`

Puis `uninst2.bat` supprime les principaux sous-dossiers de `C:\texlive\2025`.

## 5. Analyse risque

Un deplacement manuel brut de `C:\texlive` vers `D:` est deconseille.

Raisons :

- TeX Live est reference dans le PATH ;
- les chemins internes du profil pointent vers `C:/texlive/2025` ;
- l'installation a cree une integration Windows ;
- un deplacement casserait probablement `pdflatex`, `xelatex`, `lualatex`, `tlmgr` et les associations.

## 6. Options

### Option A - Desinstallation officielle

Gain potentiel : environ 9,17 Gio.

Methode :

```powershell
& "C:\texlive\2025\tlpkg\installer\uninst.bat"
```

Avantage : propre cote Windows et TeX Live.

Inconvenient : TeX Live ne sera plus disponible sur `C:`. Il faudra le reinstaller plus tard, idealement sur `D:`.

### Option B - Archive puis desinstallation

Gain potentiel apres desinstallation : environ 9,17 Gio.

Methode :

1. copier `C:\texlive` vers `D:\ARCHIVE-C-LN-IA-2026\AMN-40-texlive` ;
2. verifier taille/nombre de fichiers ;
3. lancer la desinstallation officielle ;
4. controler le PATH.

Avantage : conservation locale sur `D:`.

Inconvenient : copie longue, beaucoup de petits fichiers.

### Option C - Garder TeX Live

Gain : 0.

Justification possible :

- si LaTeX est utile pour Quarto, PDF, livres, rapports ou projets scientifiques ;
- si l'objectif `150 Gio` peut etre atteint par d'autres leviers.

## 7. Recommandation

Ne pas deplacer `C:\texlive` manuellement.

Si l'utilisateur accepte de perdre temporairement LaTeX sur `C:`, choisir :

AMN-41 : archive de securite vers `D:` puis desinstallation officielle.

Suite executee :

- AMN-41 a archive `C:\texlive` vers `D:`.
- La desinstallation officielle ayant echoue partiellement par `Acces refuse`, une reprise administrateur controlee a vide puis supprime `C:\texlive`.
- Le PATH systeme et l'entree programme TeX Live ont ete nettoyes.

Sinon, garder `C:\texlive` et poursuivre avec :

- deplacement de projets `C:\DEV` non actifs ;
- OneDrive via `Liberer de l'espace` ;
- caches applicatifs selectionnes ;
- hibernation Windows si acceptable.

## 8. Fichiers produits

- `rapports/AMN-40-audit-C-texlive.md`
