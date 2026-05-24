# AMN-39 - Liberation fichiers temporaires utilisateur

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Liberer de l'espace sur `C:` en nettoyant le dossier temporaire utilisateur :

`C:\Users\Utilisateur\AppData\Local\Temp`

Cette action suit la recommandation AMN-38 pour progresser vers l'objectif `150 Gio` libres sur `C:`.

## 2. Etat avant action

| Indicateur | Valeur |
|---|---:|
| Espace libre `C:` avant AMN-39 | environ 106,31 Gio |
| Taille de `AppData\Local\Temp` avant action | environ 10,67 Gio |
| Fichiers dans Temp avant action | environ 29252 |

## 3. Regles

Suppression limitee a :

- `C:\Users\Utilisateur\AppData\Local\Temp` ;
- fichiers temporaires candidats ;
- fichiers non verrouilles par Windows ou une application.

Ne pas toucher :

- `AppData` hors `Local\Temp` ;
- profils applicatifs ;
- caches de comptes ;
- OneDrive ;
- fichiers systeme.

## 4. Simulation

Commande de simulation :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-temp-AMN16.ps1" -DaysOld 0 -LogPath "menage-numerique-ln-ia\rapports\journal-simulation-temp-AMN39.csv"
```

Resultat simulation :

| Indicateur | Valeur |
|---|---:|
| Fichiers candidats | 23080 |
| Volume candidat | environ 9,81 Gio |

## 5. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-temp-AMN16.ps1" -DaysOld 0 -LogPath "menage-numerique-ln-ia\rapports\journal-liberation-temp-AMN39.csv" -Execute
```

Resultat :

| Statut | Fichiers | Volume |
|---|---:|---:|
| supprime localement | 23064 | environ 9,81 Gio |
| non supprime | 6196 | environ 0,86 Gio |

Les fichiers non supprimes sont laisses en place, probablement verrouilles ou proteges par des processus actifs.

## 6. Etat apres action

| Indicateur | Valeur |
|---|---:|
| Espace libre `C:` apres AMN-39 | environ 116,09 Gio |
| Taille restante de `AppData\Local\Temp` | environ 0,86 Gio |
| Fichiers restants dans Temp | environ 6192 |

Gain observe sur `C:` : environ 9,78 Gio.

## 7. Fichiers produits

- `rapports/journal-simulation-temp-AMN39.csv`
- `rapports/journal-liberation-temp-AMN39.csv`
- `rapports/AMN-39-liberation-temp-utilisateur.md`

## 8. Conclusion

AMN-39 est validee.

Le principal bloc temporaire utilisateur a ete libere sans forcer les fichiers verrouilles.

Il reste environ 33,91 Gio a liberer pour atteindre `150 Gio` libres sur `C:`.
