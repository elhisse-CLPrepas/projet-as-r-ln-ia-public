# AMN-17 - Caches navigateurs et dossiers techniques Docker/WSL

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine, objectif 100 Gio atteint

## 1. Objectif

Approcher ou atteindre `100 Gio` libres sur `C:` apres AMN-16.

Situation de depart :

`C:` dispose d environ `92,21 Gio` libres.

Ecart restant :

environ `7,79 Gio`.

## 2. Constats

| Zone | Taille estimee | Statut |
|---|---:|---|
| Chrome `User Data` | environ 5,56 Gio | navigateur ouvert |
| Edge `User Data` | environ 1,34 Gio | navigateur ouvert |
| Caches Chrome/Edge detectes | environ 4 Gio maximum observable | possible sans cookies |
| Docker local | environ 3,02 Gio | Docker non lance |
| Docker Roaming | environ 0,03 Gio | technique |
| WSL local | environ 2,38 Gio | aucune distribution WSL installee |
| Caches navigateurs apres archivage Docker/WSL | environ 5,42 Gio | suppression executee |
| Espace libre `C:` apres AMN-17b | environ 103,17 Gio | objectif atteint |

## 3. Decision technique

### Navigateurs

Ne pas supprimer :

- cookies ;
- mots de passe ;
- historique ;
- favoris.

Supprimer seulement :

- `Cache` ;
- `Code Cache` ;
- `GPUCache` ;
- `Service Worker\CacheStorage` ;
- caches techniques similaires.

Condition :

fermer Chrome et Edge avant execution pour reduire les fichiers verrouilles.

### Docker / WSL

Comme Docker/WSL ne sont pas utilises pour le moment :

- ne pas supprimer brutalement ;
- deplacer les dossiers techniques vers `E:` ;
- garder une archive reversible.

Destination proposee :

`E:\ARCHIVE-LN-IA-2026\10-caches-techniques-AMN17`

## 4. Fichiers produits

- `scripts/liberation-caches-techniques-AMN17.ps1`
- `rapports/AMN-17-caches-docker-wsl.md`
- `rapports/journal-liberation-caches-techniques-AMN17.csv`
- `rapports/journal-simulation-caches-navigateurs-AMN17.csv`

## 4.1 Execution Docker/WSL

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-caches-techniques-AMN17.ps1" -IncludeDockerWsl -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Dossiers techniques deplaces vers `E:` | 4 |
| Volume archive | environ 5,43 Gio |
| Espace libre `C:` apres archivage Docker/WSL | environ 97,65 Gio |
| Ecart restant avant 100 Gio | environ 2,35 Gio |

Archive :

`E:\ARCHIVE-LN-IA-2026\10-caches-techniques-AMN17`

Controle :

- `C:\Users\Utilisateur\AppData\Local\Docker` absent apres deplacement ;
- `C:\Users\Utilisateur\AppData\Local\wsl` absent apres deplacement ;
- dossiers conserves sur `E:`.

## 4.2 Simulation caches navigateurs

Commande de simulation :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-caches-techniques-AMN17.ps1" -IncludeBrowserCaches -LogPath ".\menage-numerique-ln-ia\rapports\journal-simulation-caches-navigateurs-AMN17.csv"
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Cibles caches navigateurs | 146 |
| Volume candidat | environ 5,42 Gio |
| Processus Chrome ouverts | 18 |
| Processus Edge ouverts | 5 |

Decision :

fermer Chrome et Edge avant execution.

## 4.3 Execution AMN-17b caches navigateurs

Commande de fermeture forcee :

```powershell
Stop-Process -Name chrome,msedge -Force -ErrorAction SilentlyContinue
```

Commande de liberation :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-caches-techniques-AMN17.ps1" -IncludeBrowserCaches -LogPath ".\menage-numerique-ln-ia\rapports\journal-liberation-caches-navigateurs-AMN17b.csv" -Execute
```

Resultat :

| Indicateur | Valeur |
|---|---:|
| Caches navigateurs supprimes | 145 |
| Volume supprime | environ 5,42 Gio |
| Chrome apres liberation | environ 1,34 Gio |
| Edge apres liberation | environ 0,15 Gio |
| Espace libre `C:` apres AMN-17b | environ 103,17 Gio |

Donnees conservees :

- cookies ;
- mots de passe ;
- favoris ;
- historique.

## 5. Strategie recommandee

Ordre :

1. Docker/WSL ont ete deplaces vers `E:`.
2. Chrome et Edge ont ete fermes.
3. Les caches Chrome/Edge ont ete supprimes sans cookies.
4. L espace libre de `C:` a ete controle.

Gain attendu :

environ `5,42 Gio` supplementaires pour les caches navigateurs.

Conclusion :

L objectif `100 Gio` est atteint apres AMN-17b.

`C:` dispose d environ `103,17 Gio` libres.

La suite logique n est plus le nettoyage intensif.

La suite logique est le bilan de sortie AMN et la preparation de l installation de R, RStudio et Quarto.
