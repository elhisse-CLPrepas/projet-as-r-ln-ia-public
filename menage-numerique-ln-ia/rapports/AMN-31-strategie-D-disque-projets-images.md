# AMN-31 - Strategie D comme disque projets, images et relais depuis C

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : strategie proposee

## 1. Objectif

Transformer `D:` en disque utile pour :

- projets actifs ;
- dossiers lourds venant de `C:` ;
- images ou sauvegardes de travail ;
- zone relais avant archivage froid sur `E:`.

## 2. Etat actuel des disques

| Disque | Libre | Utilise | Role propose |
|---|---:|---:|---|
| `C:` | environ 103,65 Gio | environ 176,15 Gio | systeme, logiciels, projets essentiels |
| `D:` | environ 152,61 Gio | environ 43,19 Gio | travail secondaire, images, projets lourds |
| `E:` | environ 495,30 Gio | environ 436,21 Gio | archive externe froide |

## 3. Ce qui reste sur D

| Element | Taille | Decision |
|---|---:|---|
| `D:\pagefile.sys` | environ 24,00 Gio | ne pas toucher manuellement |
| `D:\DONNEES` | environ 10,08 Gio | prochain audit possible |
| `D:\Dossiers_Regroupements` | environ 8,61 Gio | prochain audit possible |
| petits dossiers restants | moins de 0,30 Gio | faible |
| `D:\Lecteur USB` | vide | peut etre conserve ou supprime plus tard |

## 4. Avis sur l idee d images

L idee est bonne, mais il faut distinguer deux types d images :

### Image systeme complete

Une image complete de `C:` sert a restaurer Windows.

Elle peut etre lourde.

Elle devrait etre stockee plutot sur `E:` ou un autre disque externe, car si `D:` est dans le meme ordinateur, une panne machine peut toucher les deux.

### Image / archive de projet

Une image de projet est une copie structuree :

- dossier projet ;
- fichiers sources ;
- donnees ;
- rapports ;
- manifeste ;
- eventuellement zip de livraison.

Ce type d image est tres adapte a `D:`.

## 5. Architecture recommandee de D

Creer une structure simple :

```text
D:\
  00-INBOX-A-TRIER\
  01-PROJETS-ACTIFS\
  02-DONNEES-LOURDES\
  03-IMAGES-PROJETS\
  04-ZIP-A-VALIDER\
  05-ARCHIVES-LOCALES\
  99-JOURNAUX-AMN\
```

Role :

| Dossier | Usage |
|---|---|
| `00-INBOX-A-TRIER` | arrivees temporaires, jamais permanent |
| `01-PROJETS-ACTIFS` | projets de travail deplaces depuis `C:` |
| `02-DONNEES-LOURDES` | datasets, videos, medias de projets |
| `03-IMAGES-PROJETS` | snapshots de projets avant grosses modifications |
| `04-ZIP-A-VALIDER` | fichiers `.zip` trouves sur `C:` avant decision |
| `05-ARCHIVES-LOCALES` | archives utiles mais pas externes |
| `99-JOURNAUX-AMN` | journaux de controle locaux |

## 6. Regle pour les .zip de C

Ne pas deplacer tous les `.zip` automatiquement.

Procedure recommandee :

1. Auditer les `.zip` de `C:` par taille et emplacement.
2. Identifier les doublons deja presents sur `E:`.
3. Copier les `.zip` utiles vers `D:\04-ZIP-A-VALIDER`.
4. Verifier taille/hash.
5. Supprimer de `C:` seulement les doublons verifies.

## 7. Regle pour les projets de C

Ne pas deplacer :

- le projet AMN courant ;
- les dossiers utilises par les logiciels ;
- les dossiers Git actifs sans verification.

Deplacer progressivement :

- projets lourds peu actifs ;
- donnees lourdes separees du code ;
- exports, videos, fichiers de livraison.

## 8. Prochaine action proposee

AMN-32 :

creer l architecture propre de `D:`.

Puis AMN-33 :

auditer les `.zip` et grosses archives de `C:` pour alimenter `D:\04-ZIP-A-VALIDER`.

## 9. Conclusion

Oui, `D:` peut encore etre soulage puis reutilise intelligemment.

Mais le plus utile maintenant n est pas seulement de le vider :

c est de le transformer en disque de travail organise pour eviter que `C:` se remplisse a nouveau.
