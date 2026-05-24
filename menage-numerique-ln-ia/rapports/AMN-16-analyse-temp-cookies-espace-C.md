# AMN-16 - Analyse fichiers temporaires, caches et objectif 100 Gio

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : liberation temporaire executee, analyse des leviers restants realisee

## 1. Objectif

Continuer le nettoyage de `C:` avec un objectif ambitieux :

atteindre environ `100 Gio` libres avant l installation de R, RStudio et Quarto.

## 2. Situation actuelle

| Indicateur | Valeur |
|---|---:|
| Espace libre `C:` avant AMN-16 | environ 56,45 Gio |
| Espace utilise `C:` | environ 223,34 Gio |
| Objectif vise | environ 100 Gio libres |
| Gain encore necessaire | environ 43,55 Gio |
| Espace libre `C:` apres liberation Temp | environ 92,21 Gio |
| Gain encore necessaire apres AMN-16 | environ 7,79 Gio |

## 3. Zones analysees

| Zone | Taille estimee |
|---|---:|
| `C:\Users\Utilisateur\AppData\Local` | environ 67,76 Gio |
| `C:\Users\Utilisateur\AppData\Local\Temp` | environ 41,64 Gio |
| Chrome - donnees utilisateur | environ 5,56 Gio |
| Edge - donnees utilisateur | environ 1,34 Gio |
| `C:\Windows\Installer` | environ 9,06 Gio |
| `C:\Windows\SoftwareDistribution\Download` | environ 0,07 Gio |
| Corbeille | environ 0 Gio |

## 4. Detail du dossier Temp

| Age des fichiers temporaires | Volume |
|---|---:|
| moins de 1 jour | environ 0,51 Gio |
| 1 a 7 jours | environ 4,73 Gio |
| 7 a 30 jours | environ 11,94 Gio |
| plus de 30 jours | environ 24,45 Gio |

Total `Temp` :

environ 41,64 Gio.

## 5. Decision prudente

La zone la plus rentable est `Temp`.

Action prioritaire recommandee :

supprimer les fichiers temporaires de plus de 7 jours.

Gain attendu :

environ 36,39 Gio maximum, avec certains fichiers possiblement verrouilles.

## 5.1 Execution AMN-16

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-temp-AMN16.ps1" -DaysOld 7 -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Fichiers temporaires candidats | 113109 |
| Volume candidat | environ 36,38 Gio |
| Fichiers supprimes localement | 106935 |
| Fichiers non supprimes | 6174 |
| Taille restante de `Temp` | environ 6,10 Gio |
| Espace libre `C:` apres operation | environ 92,21 Gio |

Les fichiers non supprimes correspondent probablement a des fichiers verrouilles ou reutilises par Windows ou des applications ouvertes.

## 6. Cookies et navigateurs

Les navigateurs peuvent liberer de l espace, mais il faut eviter de commencer par les cookies.

Raison :

- les cookies peuvent contenir les sessions de connexion ;
- leur suppression peut deconnecter les comptes ;
- le gain des cookies seuls est souvent faible.

Strategie recommandee :

- nettoyer d abord les caches navigateurs ;
- conserver les cookies sauf decision explicite ;
- traiter Chrome avant Edge, car Chrome est plus volumineux.

Analyse complementaire :

| Zone | Taille |
|---|---:|
| Chrome `User Data` | environ 5,56 Gio |
| Edge `User Data` | environ 1,34 Gio |
| principaux caches Chrome/Edge detectes | environ 4 Gio maximum observable |

Decision :

ne pas supprimer les cookies automatiquement.

## 6.1 Leviers restants pour atteindre 100 Gio

| Zone | Taille | Decision recommandee |
|---|---:|---|
| caches Chrome/Edge | environ 4 Gio maximum observable | possible, sans cookies |
| `C:\Users\Utilisateur\AppData\Local\Docker` | environ 3,02 Gio | a valider selon usage Docker |
| `C:\Users\Utilisateur\AppData\Local\wsl` | environ 2,38 Gio | a valider selon usage WSL/Linux |
| `C:\Users\Utilisateur\AppData\Local\Perplexity` | environ 1,96 Gio | a valider selon usage Comet/Perplexity |
| `C:\DEV\CLPrepas` | environ 7,02 Gio | conserver, dossier recent signale par utilisateur |

Conclusion :

L objectif `100 Gio` est atteignable, mais pas uniquement par les temporaires.

La prochaine etape doit choisir entre :

- nettoyage des caches navigateurs sans cookies ;
- nettoyage/archivage Docker et WSL ;
- traitement applicatif Perplexity/Comet ;
- conservation de `CLPrepas`.

## 7. Zones a ne pas traiter automatiquement

| Zone | Decision |
|---|---|
| `C:\Windows\Installer` | ne pas supprimer manuellement |
| `C:\Windows` | ne pas nettoyer par script maison |
| OneDrive | ne pas supprimer, utiliser seulement les options officielles |
| dossiers recents 2026 | conserver |

## 8. Fichiers produits

- `scripts/liberation-temp-AMN16.ps1`
- `rapports/AMN-16-analyse-temp-cookies-espace-C.md`
- `rapports/journal-liberation-temp-AMN16.csv`

## 9. Livrable attendu

AMN-16 doit produire :

- une simulation de nettoyage des temporaires anciens ;
- une execution controlee ;
- un journal de liberation ;
- un controle de l espace libre apres operation ;
- une decision sur le nettoyage cache navigateur sans cookies.
