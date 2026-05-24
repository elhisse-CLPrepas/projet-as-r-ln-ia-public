# AMN-38 - Strategie objectif 150 Gio libres sur C:

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : strategie chiffree, AMN-39 execute

## 1. Objectif

Atteindre environ `150 Gio` libres sur `C:`.

Etat actuel :

| Indicateur | Valeur |
|---|---:|
| Libre actuel sur `C:` | environ 106,30 Gio |
| Objectif | 150,00 Gio |
| Gain restant necessaire | environ 43,70 Gio |

Apres AMN-39 :

| Indicateur | Valeur |
|---|---:|
| Libre sur `C:` apres nettoyage Temp | environ 116,09 Gio |
| Gain AMN-39 | environ 9,78 Gio |
| Gain restant necessaire | environ 33,91 Gio |

## 2. Reponse courte

Oui, c'est possible, mais probablement pas uniquement avec les fichiers miroirs de `C:\DEV`.

Les miroirs et archives de `C:\DEV` donnent quelques Gio. Pour atteindre `150 Gio`, il faut combiner plusieurs leviers :

- nettoyage des temporaires ;
- deplacement ou archivage de projets ;
- traitement prudent de OneDrive ;
- eventuellement `texlive`, hibernation Windows et caches applicatifs.

## 3. Leviers identifies

| Levier | Chemin | Gain estime | Risque | Methode |
|---|---|---:|---|---|
| Temp utilisateur | `C:\Users\Utilisateur\AppData\Local\Temp` | environ 10,67 Gio | faible a moyen | supprimer fichiers temporaires non verrouilles |
| `C:\DEV` hors workspace actif | `C:\DEV` | environ 7,87 Gio | moyen | copier vers `D:`, verifier, puis suppression selective |
| Archives `C:\DEV` non dupliquees deja copiees | `C:\DEV` | environ 1,61 Gio | faible | supprimer sources deja copiees dans AMN-36 apres validation |
| OneDrive | `C:\Users\Utilisateur\OneDrive` | environ 3,85 Gio | moyen | utiliser `Liberer de l'espace`, pas suppression manuelle |
| Hibernation Windows | `C:\hiberfil.sys` | environ 3,15 Gio | moyen | desactiver veille prolongee si acceptee |
| TeX Live | `C:\texlive` | environ 9,17 Gio | moyen a fort | deplacer/reinstaller/desinstaller officiellement |
| SWSetup | `C:\SWSetup` | environ 0,71 Gio | faible | copier vers `D:` puis supprimer |
| XAMPP | `C:\xampp` | environ 0,75 Gio | moyen | copier vers `D:` puis supprimer si non utilise |
| Caches applicatifs selectionnes | VS Code, Zoom, Perplexity, Google, etc. | environ 5 Gio | moyen | nettoyer caches, pas les comptes ni donnees |

Total estime : environ 42,78 Gio.

Cet ensemble approche l'objectif, mais il reste une marge faible. L'objectif `150 Gio` demandera peut-etre aussi des desinstallations officielles dans `Program Files`.

## 4. Focus C:\DEV

Audit `C:\DEV` :

| Element | Taille |
|---|---:|
| `C:\DEV\CLPrepas` | environ 7,02 Gio |
| `C:\DEV\projects` | environ 0,99 Gio |
| `C:\DEV\mec-quantique` | environ 0,28 Gio |
| autres dossiers/fichiers | environ 0,58 Gio |

Travail deja fait :

- AMN-36 : copie de 29 archives de `C:\DEV` vers `D:`, environ 2,19 Gio ;
- AMN-37 : suppression de 7 doublons confirmes SHA256, gain environ 0,58 Gio.

Reste prudent possible dans `C:\DEV` :

- supprimer les archives non dupliquees deja copiees vers `D:` : gain environ 1,61 Gio ;
- copier/deplacer certains dossiers projets entiers vers `D:` si l'utilisateur accepte que ces projets ne restent plus dans `C:\DEV`.

## 5. Ordre recommande

1. AMN-39 execute : liberer les fichiers temporaires utilisateurs, gain observe environ 9,78 Gio.
2. AMN-40 : traiter les archives `C:\DEV` non dupliquees deja copiees dans AMN-36, potentiel environ 1,61 Gio.
3. AMN-41 : copier/deplacer dossiers projets `C:\DEV` non actifs vers `D:`, potentiel jusqu'a environ 7 Gio.
4. AMN-42 : liberer OneDrive par methode officielle, potentiel environ 3,85 Gio.
5. AMN-43 : decision systeme sur hibernation et `texlive`.

## 6. Garde-fous

Ne pas deplacer manuellement :

- `C:\Windows` ;
- `C:\Program Files` ;
- `C:\Program Files (x86)` ;
- `C:\ProgramData` ;
- `AppData` applicatif actif hors caches/temp verifies ;
- OneDrive par `Remove-Item`.

Ne pas toucher au workspace actif :

- `C:\DEV\Projet-as-R-ln-ia`

## 7. Fichiers produits

- `rapports/strategie-objectif-150G-C-AMN38.csv`
- `rapports/AMN-38-strategie-objectif-150G-C.md`
