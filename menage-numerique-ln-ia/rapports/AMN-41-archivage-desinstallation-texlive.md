# AMN-41 - Archivage et desinstallation TeX Live

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Liberer `C:\texlive` apres validation utilisateur, tout en conservant une archive locale sur `D:`.

Gain vise : environ 9,17 Gio.

## 2. Etat initial

| Chemin | Fichiers | Taille |
|---|---:|---:|
| `C:\texlive` | 244349 | environ 9,17 Gio |

TeX Live 2025 etait reference dans le PATH systeme :

`C:\texlive\2025\bin\windows`

## 3. Archive de securite

Destination :

`D:\ARCHIVE-C-LN-IA-2026\AMN-41-texlive\texlive`

Verification finale :

| Chemin | Fichiers | Octets | Taille |
|---|---:|---:|---:|
| `C:\texlive` avant suppression | 244349 | 9850135175 | environ 9,17 Gio |
| Archive `D:` | 244349 | 9850135175 | environ 9,17 Gio |

Note : `robocopy` avait ignore 16 fichiers vides ; ils ont ete recrees dans l'archive pour obtenir une correspondance structurelle complete.

## 4. Desinstallation

La desinstallation officielle a ete tentee via :

```powershell
cmd /c "C:\texlive\2025\tlpkg\installer\uninst.bat"
```

Elle a echoue partiellement avec de nombreux `Acces refuse`.

Suite executee :

- prise de possession et correction de droits sur les sous-dossiers bloques ;
- vidage de `C:\texlive` par miroir vide `robocopy /MIR /B` en mode administrateur ;
- suppression de la racine vide `C:\texlive`.

## 5. Nettoyage systeme

Actions realisees :

- suppression de `C:\texlive\2025\bin\windows` du PATH systeme ;
- suppression de l'entree Windows `TeX Live 2025` dans la liste des programmes ;
- verification que `pdflatex`, `xelatex`, `lualatex` et `tlmgr` ne sont plus trouves.

## 6. Etat final

| Controle | Resultat |
|---|---|
| `C:\texlive` | absent |
| Archive sur `D:` | presente |
| PATH systeme | nettoye |
| Entree programme TeX Live | absente |

Espace disque :

| Disque | Libre | Utilise |
|---|---:|---:|
| `C:` | environ 125,59 Gio | environ 154,21 Gio |
| `D:` | environ 156,76 Gio | environ 39,04 Gio |

## 7. Fichiers produits

- `rapports/robocopy-C-texlive-AMN41.log`
- `rapports/ecarts-copie-C-texlive-AMN41.csv`
- `rapports/robocopy-mirror-empty-texlive-AMN41.log`
- `rapports/journal-nettoyage-registre-texlive-AMN41.txt`
- `rapports/AMN-41-archivage-desinstallation-texlive.md`
- `D:\ARCHIVE-C-LN-IA-2026\AMN-41-texlive\texlive`

Scripts de reprise produits :

- `scripts/reprise-admin-suppression-texlive-AMN41.ps1`
- `scripts/reprise-admin-suppression-texlive-AMN41-rapide.ps1`
- `scripts/reprise-admin-droits-texlive-docs-AMN41.ps1`
- `scripts/reprise-admin-droits-texlive-texmf-dist-AMN41.ps1`
- `scripts/reprise-admin-droits-texlive-dvipdfmx-AMN41.ps1`

## 8. Conclusion

AMN-41 est validee.

TeX Live a ete retire de `C:` apres archive complete sur `D:`.

L'objectif `150 Gio` libres sur `C:` progresse : il reste environ 24,41 Gio a liberer.
