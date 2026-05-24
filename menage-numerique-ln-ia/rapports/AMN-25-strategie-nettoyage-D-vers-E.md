# AMN-25 - Strategie nettoyage du disque D vers E

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : analyse strategique

## 1. Objectif

Evaluer la proposition :

nettoyer le disque `D:` en deplacant ses donnees vers `E:`, puis utiliser cette clarification pour poursuivre la liberation progressive de `C:`.

## 2. Etat des disques

| Disque | Libre | Utilise |
|---|---:|---:|
| `C:` | environ 103,65 Gio | environ 176,15 Gio |
| `D:` | environ 104,53 Gio | environ 91,27 Gio |
| `E:` | environ 543,41 Gio | environ 388,10 Gio |

## 3. Contenu principal de D

| Element | Taille | Decision preliminaire |
|---|---:|---|
| `D:\pagefile.sys` | environ 24,00 Gio | fichier systeme, ne pas toucher manuellement |
| `D:\Lecteur USB` | environ 18,78 Gio | candidat archive vers `E:` |
| `D:\VIDEO` | environ 16,71 Gio | candidat archive vers `E:` |
| `D:\Koutoubia` | environ 12,54 Gio | candidat archive vers `E:` |
| `D:\DONNEES` | environ 10,08 Gio | candidat archive vers `E:` |
| `D:\Dossiers_Regroupements` | environ 8,61 Gio | candidat archive vers `E:` |
| autres dossiers | environ 0,28 Gio | faible |

Volume de donnees candidates :

environ `66,7 Gio`.

## 4. Analyse strategique

La proposition est bonne, mais il faut distinguer deux effets :

### Effet 1 : nettoyer D

Deplacer les donnees de `D:` vers `E:` libere `D:`.

Cela ne libere pas directement `C:`.

### Effet 2 : preparer la suite

Une fois `D:` clarifie, on peut :

- garder `E:` comme grande archive externe ;
- utiliser `D:` comme zone de travail secondaire ;
- deplacer certains dossiers non systeme de `C:` vers `D:` ou `E:` selon leur usage ;
- eviter de tout melanger dans une seule archive.

## 5. Regles de securite

Ne pas toucher manuellement :

- `D:\pagefile.sys` ;
- `D:\DumpStack.log` ;
- `D:\DumpStack.log.tmp` ;
- `D:\System Volume Information` ;
- `D:\$RECYCLE.BIN`.

Ne traiter que les dossiers de donnees explicitement audites.

## 6. Plan par paliers

### Palier D1

`D:\Lecteur USB`

Volume :

environ `18,78 Gio`.

Action :

copie vers `E:\ARCHIVE-LN-IA-2026\12-D-Lecteur-USB-AMN25`, verification, puis liberation locale si valide.

### Palier D2

`D:\VIDEO`

Volume :

environ `16,71 Gio`.

Action :

copie vers `E:`, verification, puis decision de conservation locale.

### Palier D3

`D:\Koutoubia`

Volume :

environ `12,54 Gio`.

### Palier D4

`D:\DONNEES`

Volume :

environ `10,08 Gio`.

### Palier D5

`D:\Dossiers_Regroupements`

Volume :

environ `8,61 Gio`.

## 7. Reponse a la question

Oui, l operation est possible et utile.

Mais elle doit etre comprise comme une operation de reorganisation generale :

- d abord clarifier `D:` ;
- ensuite continuer les paliers `C:` vers `E:` ou `D:`;
- ne jamais supprimer sans copie et verification ;
- ne pas toucher aux fichiers systeme.

## 8. Recommandation AMN

Commencer par un palier clair :

`AMN-26 - Audit et copie controlee de D:\Lecteur USB vers E:`

Pourquoi :

- c est le plus gros dossier de donnees visible sur `D:` ;
- il est probablement issu d une ancienne copie USB ;
- il represente presque 19 Gio ;
- il permet de tester la methode sur `D:` sans toucher au systeme.
