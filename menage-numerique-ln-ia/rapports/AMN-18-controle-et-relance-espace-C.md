# AMN-18 - Controle final de C et relance des taches validees

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : controle realise, objectif maintenu

## 1. Objectif

Verifier l etat reel de `C:` et relancer uniquement les taches deja validees pour liberer l espace.

Taches autorisees :

- AMN-16 : suppression des fichiers temporaires de plus de 7 jours ;
- AMN-17b : controle des caches Chrome/Edge sans cookies.

Taches non autorisees dans cette relance :

- suppression manuelle Windows ;
- suppression OneDrive ;
- suppression de `CLPrepas` ;
- suppression cookies, mots de passe, favoris ou historique navigateur.

## 2. Etat de C

| Indicateur | Valeur |
|---|---:|
| Espace libre `C:` | environ 103,17 Gio |
| Espace utilise `C:` | environ 176,63 Gio |
| Objectif 100 Gio | atteint |
| Espace libre `E:` | environ 548,93 Gio |

## 3. Zones controlees

| Zone | Etat | Taille |
|---|---|---:|
| `C:\DEV` | present | environ 8,45 Gio |
| `Temp` utilisateur | present | environ 6,09 Gio |
| `Documents` | present | environ 5,66 Gio |
| `OneDrive` | present | environ 3,85 Gio |
| `Desktop` | present | environ 2,22 Gio |
| `Downloads` | present | environ 1,71 Gio |
| Chrome `User Data` | present | environ 1,34 Gio |
| Edge `User Data` | present | environ 0,15 Gio |
| Docker local | absent | 0 Gio |
| WSL local | absent | 0 Gio |

## 4. Relance AMN-16

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-temp-AMN16.ps1" -DaysOld 7 -LogPath ".\menage-numerique-ln-ia\rapports\journal-liberation-temp-AMN16-relance.csv" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Fichiers temporaires de plus de 7 jours candidats | 6174 |
| Volume candidat | environ 0,86 Gio |
| Fichiers supprimes | 0 |
| Fichiers non supprimes | 6174 |

Interpretation :

Les fichiers restants sont probablement verrouilles ou reutilises par le systeme ou des applications.

Decision :

ne pas forcer davantage.

## 5. Controle AMN-17b

Les caches Chrome/Edge deja traites ne montrent plus de volume significatif dans les cibles autorisees.

Decision :

ne pas toucher aux cookies, mots de passe, favoris ou historique.

## 6. Conclusion

L objectif de `100 Gio` libres sur `C:` est maintenu.

Etat confirme :

`C:` dispose d environ `103,17 Gio` libres.

La prochaine etape peut etre le bilan de sortie du menage numerique, puis l installation de R, RStudio et Quarto.
