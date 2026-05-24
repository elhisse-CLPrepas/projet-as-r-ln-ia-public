# AMN-15 - Retour sur Telechargements et reduction par doublons locaux

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : termine

## 1. Objectif

Reduire encore le dossier `C:\Users\Utilisateur\Downloads` sans toucher aux dossiers de travail recents ni a OneDrive.

L idee n est pas de vider brutalement `Downloads`, mais de retirer les fichiers qui sont deja presents ailleurs dans les dossiers personnels, avec une verification par empreinte SHA256.

## 2. Perimetre

Zone analysee :

`C:\Users\Utilisateur\Downloads`

Zones de comparaison :

- `E:\ARCHIVE-LN-IA-2026`
- `C:\Users\Utilisateur\Desktop`
- `C:\Users\Utilisateur\Documents`

## 3. Resultats de controle

| Controle | Resultat |
|---|---:|
| Fichiers restants dans `Downloads` | 2766 |
| Taille totale restante dans `Downloads` | environ 1,94 Gio |
| Fichiers `Downloads` >= 5 Mo hashes | 68 |
| Doublons confirmes avec `E:` | 2 |
| Volume doublons confirmes avec `E:` | environ 0,01 Gio |
| Fichiers `Downloads` >= 1 Mo hashes | 455 |
| Doublons confirmes avec Bureau/Documents | 66 |
| Volume liberable propose | environ 237,5 Mio |
| Suppressions locales executees | 66 |
| Sources encore presentes apres controle | 0 |
| Taille restante de `Downloads` apres AMN-15 | environ 1,71 Gio |
| Espace libre `C:` apres AMN-15 | environ 56,42 Gio |

## 4. Decision AMN-15

La zone rentable et sure n est plus le transfert massif vers `E:`.

La meilleure action est :

- conserver les copies de reference dans `Bureau` ou `Documents` ;
- supprimer uniquement les doublons identiques situes dans `Downloads` ;
- ne pas toucher aux dossiers 2026 recents ;
- ne pas toucher a OneDrive dans cette etape.

## 5. Fichiers produits

- `rapports/hash-downloads-restants-AMN15.csv`
- `rapports/hash-archive-E-candidats-AMN15.csv`
- `rapports/doublons-downloads-vs-E-AMN15.csv`
- `rapports/hash-downloads-plus-1MB-AMN15.csv`
- `rapports/hash-bureau-documents-candidats-AMN15.csv`
- `rapports/doublons-downloads-vs-bureau-documents-AMN15.csv`
- `rapports/liste-liberation-downloads-AMN15.csv`
- `scripts/liberation-downloads-doublons-AMN15.ps1`

## 6. Regle de securite

Un fichier de `Downloads` peut etre retire seulement si :

- il est liste dans `liste-liberation-downloads-AMN15.csv` ;
- son statut de verification est `OK_SHA256` ;
- au moins une copie de reference existe encore dans `Bureau` ou `Documents` ;
- le chemin source est bien sous `C:\Users\Utilisateur\Downloads` ;
- l element est un fichier, pas un dossier.

## 7. Livrable attendu

AMN-15 doit produire :

- un journal de simulation ;
- une suppression locale controlee des 66 doublons ;
- un journal d execution ;
- une mise a jour du bilan AMN.

Gain attendu :

environ 237,5 Mio.

## 8. Execution

Commande executee :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-downloads-doublons-AMN15.ps1" -Execute
```

Resultat :

- 66 fichiers retires localement de `Downloads` ;
- 0 source encore presente apres controle ;
- copies de reference conservees dans `Bureau` ou `Documents` ;
- aucune action sur OneDrive ;
- aucun dossier supprime.

Journal :

`rapports/journal-liberation-downloads-AMN15.csv`
