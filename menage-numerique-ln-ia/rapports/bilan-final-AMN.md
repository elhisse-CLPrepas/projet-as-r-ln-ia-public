# Bilan AMN provisoire

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24  
Statut : en cours, nettoyages controles documentes

## 1. Resume

Perimetre traite :

`C:\Users\Utilisateur\Downloads`

Objectif :

Soulager le disque `C:` avant l installation de R, RStudio et Quarto, en ciblant d abord les anciens fichiers, installateurs, archives et doublons probables du dossier `Downloads`.

## 2. Actions realisees

- [x] Organisation du module AMN
- [x] Audit sans suppression de `Downloads`
- [x] Export CSV des candidats
- [x] Calcul SHA256 sur 80 candidats
- [x] Detection de doublons confirmes
- [x] Creation d un manifeste de transfert
- [x] Creation d un script de transfert controle
- [x] Test du script en simulation
- [x] Copie vers disque externe `E:`
- [x] Verification apres copie par SHA256
- [x] Liberation locale controlee de `C:\Users\Utilisateur\Downloads`
- [x] Audit complementaire des autres zones personnelles
- [x] Copie controlee des gros fichiers Zoom vers `E:`
- [x] Verification SHA256 des copies Zoom
- [x] Liberation locale controlee des gros fichiers Zoom
- [x] Audit prudent du Bureau
- [x] Copie controlee des 7 gros fichiers du Bureau vers `E:`
- [x] Verification SHA256 des copies Bureau
- [ ] Validation manuelle des 7 gros fichiers du Bureau
- [x] Audit des dossiers anciens du Bureau 2025 et avant
- [x] Copie integrale des dossiers anciens du Bureau vers `E:`
- [x] Verification SHA256 des dossiers anciens du Bureau
- [x] Liberation locale des dossiers anciens du Bureau
- [x] Archivage partiel de OneDrive Personal vers `E:`
- [x] Strategie OneDrive sans risque cloud
- [x] Liberation locale OneDrive via option officielle `Liberer de l espace`
- [x] Retour sur `Downloads` pour doublons locaux confirmes
- [x] Liberation locale controlee des doublons `Downloads` AMN-15
- [x] Analyse AMN-16 des fichiers temporaires, caches et objectif 100 Gio
- [x] Liberation locale controlee des fichiers temporaires de plus de 7 jours
- [x] Analyse AMN-17 des caches navigateurs et dossiers techniques Docker/WSL
- [x] Archivage reversible Docker/WSL vers `E:`
- [x] Liberation caches Chrome/Edge sans cookies
- [x] Objectif 100 Gio libres atteint sur `C:`
- [x] Controle AMN-18 de l etat reel de `C:`
- [x] Relance des taches deja validees
- [x] Budget disque AMN-19 pour R, RStudio et Quarto
- [x] Analyse AMN-20 du defi moins 50 Go
- [x] Audit AMN-21 de `C:\Users`
- [x] Feuille de route AMN-22 par paliers de 5 a 6 Go
- [x] Audit AMN-23 du palier 1 Documents Zoom et LIVRES FACTORY
- [x] Copie AMN-23 du palier 1 vers `E:`
- [x] Verification AMN-23 du palier 1
- [x] Liberation locale AMN-24 du palier 1
- [x] Analyse AMN-25 de la strategie nettoyage `D:` vers `E:`
- [x] Audit AMN-26 de `D:\Lecteur USB`
- [x] Copie AMN-26 de `D:\Lecteur USB` vers `E:`
- [x] Verification AMN-26 de `D:\Lecteur USB`
- [x] Liberation locale AMN-27 de `D:\Lecteur USB`
- [x] Audit AMN-28 de `D:\VIDEO` et `D:\Koutoubia`
- [x] Copie AMN-29 de `D:\VIDEO` et `D:\Koutoubia` vers `E:`
- [x] Verification AMN-29 de `D:\VIDEO` et `D:\Koutoubia`
- [x] Liberation locale AMN-30 de `D:\VIDEO` et `D:\Koutoubia`
- [x] Strategie AMN-31 pour transformer `D:` en disque projets/images
- [x] Audit AMN-32 de `D:\DONNEES` et `D:\Dossiers_Regroupements`
- [x] Copie et verification AMN-32 de `D:\DONNEES` et `D:\Dossiers_Regroupements`
- [x] Liberation locale AMN-33 de `D:\DONNEES` et `D:\Dossiers_Regroupements`

## 3. Resultats

| Indicateur | Valeur |
|---|---:|
| Fichiers analyses dans `Downloads` | 2843 |
| Taille totale estimee de `Downloads` | 6,0 Go |
| Candidats exportes dans le manifeste | 80 |
| Fichiers hashes | 80 |
| Fichiers dans groupes de doublons confirmes | 27 |
| Fichiers copies vers `E:` | 80 |
| Copies verifiees par SHA256 | 80 |
| Elements mis en quarantaine | 0 |
| Suppressions locales controlees | 80 |
| Espace deja archive sur `E:` | 4,1 Go |
| Espace libere sur `C:` | environ 4,1 Go |
| Gros fichiers Zoom copies vers `E:` | 52 |
| Volume Zoom archive sur `E:` | 13,3 Gio |
| Copies Zoom verifiees par SHA256 | 52 |
| Suppressions locales Zoom | 52 |
| Espace libre `C:` apres AMN-07 | environ 52,6 Gio |
| Gros fichiers Bureau copies vers `E:` | 7 |
| Volume Bureau archive sur `E:` | 829 Mo |
| Copies Bureau verifiees par SHA256 | 7 |
| Dossiers anciens du Bureau detectes | 5 |
| Volume dossiers anciens du Bureau | environ 838 Mo |
| Fichiers anciens du Bureau copies vers `E:` | 1177 |
| Verifications dossiers anciens Bureau OK | 1177 |
| Dossiers anciens du Bureau supprimes localement | 5 |
| Espace libere par dossiers anciens du Bureau | environ 838 Mo |
| Fichiers OneDrive copies avec taille conforme | 3440 |
| Volume OneDrive archive partiel sur `E:` | 3,19 Gio |
| Fichiers OneDrive non copies | 647 |
| Suppressions locales OneDrive | 0 |
| Contenu OneDrive avant mars 2024 | 3,43 Gio |
| Strategie OneDrive retenue | `Liberer de l espace`, pas supprimer |
| Gain OneDrive observe apres delai | environ 1,45 Gio |
| Suppressions OneDrive apres AMN-14 | 0 |
| Fichiers restants dans `Downloads` avant AMN-15 | 2766 |
| Taille restante de `Downloads` avant AMN-15 | environ 1,94 Gio |
| Doublons `Downloads` confirmes avec Bureau/Documents | 66 |
| Volume libere par AMN-15 | environ 237,5 Mio |
| Suppressions locales `Downloads` AMN-15 | 66 |
| Sources AMN-15 encore presentes apres controle | 0 |
| Taille restante de `Downloads` apres AMN-15 | environ 1,71 Gio |
| Espace libre `C:` apres AMN-15 | environ 56,42 Gio |
| Fichiers temporaires candidats AMN-16 | 113109 |
| Volume temporaire candidat AMN-16 | environ 36,38 Gio |
| Fichiers temporaires supprimes AMN-16 | 106935 |
| Fichiers temporaires non supprimes AMN-16 | 6174 |
| Taille restante de `Temp` apres AMN-16 | environ 6,10 Gio |
| Espace libre `C:` apres AMN-16 | environ 92,21 Gio |
| Ecart restant avant 100 Gio | environ 7,79 Gio |
| Dossiers Docker/WSL archives AMN-17 | 4 |
| Volume Docker/WSL archive sur `E:` | environ 5,43 Gio |
| Espace libre `C:` apres archivage Docker/WSL | environ 97,65 Gio |
| Ecart restant avant 100 Gio apres Docker/WSL | environ 2,35 Gio |
| Caches navigateurs candidats AMN-17 | environ 5,42 Gio |
| Caches navigateurs supprimes AMN-17b | 145 |
| Volume caches navigateurs libere AMN-17b | environ 5,42 Gio |
| Espace libre `C:` apres AMN-17b | environ 103,17 Gio |
| Objectif 100 Gio | atteint |
| Espace libre `C:` controle AMN-18 | environ 103,17 Gio |
| Temp anciens relance AMN-16 | 6174 fichiers, environ 0,86 Gio |
| Temp anciens supprimes relance AMN-16 | 0 |
| Temp anciens non supprimes relance AMN-16 | 6174 |
| Espace libre `C:` avant budget R | environ 103,15 Gio |
| Budget prudent installation R/RStudio/Quarto | environ 8 Gio |
| Seuil de confort apres installation | au moins 95 Gio libres |
| Objectif supplementaire AMN-20 | environ 50 Go |
| Espace libre `C:` au depart AMN-20 | environ 103,17 Gio |
| Gain realiste estime sans projets recents | environ 25 a 35 Gio |
| Gain 50 Go | possible seulement avec decisions fortes |
| Taille apparente `C:\Users` | environ 57,17 Gio |
| Taille profil `C:\Users\Utilisateur` | environ 45,76 Gio |
| Gain plausible dans `C:\Users` sans casse | environ 5 a 12 Gio |
| Strategie moins 50 Go | paliers de 5 a 6 Go |
| Nombre de paliers estimes | environ 8 a 10 |
| Palier 1 propose | `Documents\Zoom` + `Documents\LIVRES FACTORY`, environ 5,65 Gio |
| Palier 1 candidat AMN-23 | 68 elements, environ 5,51 Gio |
| Exclusions Zoom AMN-23 | 3 dossiers les plus recents |
| Palier 1 copie vers `E:` | 68 elements, environ 5,51 Gio |
| Palier 1 verification | 68 OK taille/nombre fichiers |
| Espace libre `C:` apres copie palier 1 | environ 98,53 Gio |
| Espace libre `E:` apres copie palier 1 | environ 543,41 Gio |
| Palier 1 liberation AMN-24 | 64 elements supprimes localement |
| Palier 1 protections AMN-24 | 4 dossiers Zoom recents refuses/proteges |
| Volume libere AMN-24 | environ 5,11 Gio |
| Espace libre `C:` apres AMN-24 | environ 103,65 Gio |
| Archive palier 1 conservee sur `E:` | environ 5,51 Gio |
| Espace libre `D:` analyse AMN-25 | environ 104,53 Gio |
| Espace utilise `D:` analyse AMN-25 | environ 91,27 Gio |
| Donnees candidates sur `D:` hors fichiers systeme | environ 66,7 Gio |
| Fichier systeme `D:\pagefile.sys` | environ 24 Gio, ne pas toucher |
| AMN-26 `D:\Lecteur USB` | 22938 fichiers, environ 18,78 Gio |
| AMN-26 copie vers `E:` | 154 elements, 22938 fichiers, environ 18,78 Gio |
| AMN-26 verification | 154 OK taille/nombre fichiers |
| Espace libre `E:` apres AMN-26 | environ 524,55 Gio |
| AMN-27 liberation `D:\Lecteur USB` | 154 elements, environ 18,78 Gio |
| Espace libre `D:` apres AMN-27 | environ 123,36 Gio |
| Sources AMN-27 encore presentes | 0 |
| Archive AMN-27 conservee sur `E:` | 22938 fichiers, environ 18,78 Gio |
| AMN-28 `D:\VIDEO` | 4 fichiers, environ 16,71 Gio |
| AMN-28 `D:\Koutoubia` | 4265 fichiers, environ 12,54 Gio |
| AMN-28 total candidat | 4269 fichiers, environ 29,25 Gio |
| AMN-29 verification | 2 dossiers OK, 4269 fichiers, environ 29,25 Gio |
| Espace libre `E:` apres AMN-29 | environ 495,30 Gio |
| AMN-30 liberation `D:\VIDEO` + `D:\Koutoubia` | environ 29,25 Gio |
| Espace libre `D:` apres AMN-30 | environ 152,61 Gio |
| Reste principal `D:\DONNEES` avant AMN-33 | environ 10,08 Gio |
| Reste principal `D:\Dossiers_Regroupements` avant AMN-33 | environ 8,61 Gio |
| Role cible `D:` | disque projets, images et relais depuis `C:` |
| Role cible `E:` | archive externe froide |
| AMN-32 `D:\DONNEES` | 24195 fichiers, environ 10,08 Gio |
| AMN-32 `D:\Dossiers_Regroupements` | 5266 fichiers, environ 8,61 Gio |
| AMN-32 total candidat | 29461 fichiers, environ 18,70 Gio |
| AMN-32 verification | 2 dossiers OK, 29461 fichiers, environ 18,70 Gio |
| AMN-33 liberation `D:\DONNEES` + `D:\Dossiers_Regroupements` | environ 18,70 Gio |
| Sources AMN-33 encore presentes | 0 |
| Archive AMN-32 conservee sur `E:` | 29461 fichiers, environ 18,70 Gio |
| Espace libre `D:` apres AMN-33 | environ 171,36 Gio |

## 4. Fichiers produits

- `rapports/audit-disque-AMN.md`
- `rapports/audit-disque-AMN.csv`
- `rapports/hash-candidats-AMN.csv`
- `rapports/doublons-confirmes-AMN.csv`
- `rapports/doublons-AMN.md`
- `rapports/manifeste-transfert-AMN.csv`
- `rapports/AMN-03-plan-transfert-controle.md`
- `rapports/AMN-04-execution-copie-vers-E.md`
- `rapports/journal-transfert-AMN.csv`
- `rapports/verification-copie-E-AMN.csv`
- `rapports/liste-liberation-C-AMN.csv`
- `rapports/journal-liberation-C-AMN.csv`
- `rapports/AMN-06-audit-complementaire.md`
- `rapports/manifeste-transfert-Zoom-AMN.csv`
- `rapports/journal-transfert-Zoom-AMN.csv`
- `rapports/verification-copie-Zoom-E-AMN.csv`
- `rapports/liste-liberation-Zoom-C-AMN.csv`
- `rapports/AMN-07-liberation-Zoom-C.md`
- `rapports/journal-liberation-Zoom-C-AMN.csv`
- `rapports/regles-conservation-AMN.md`
- `rapports/AMN-08-audit-bureau.md`
- `rapports/manifeste-transfert-Bureau-AMN.csv`
- `rapports/journal-transfert-Bureau-AMN.csv`
- `rapports/verification-copie-Bureau-E-AMN.csv`
- `rapports/liste-liberation-Bureau-C-AMN.csv`
- `rapports/AMN-09-audit-dossiers-anciens-bureau.md`
- `rapports/manifeste-dossiers-anciens-Bureau-AMN.csv`
- `rapports/AMN-10-copie-dossiers-anciens-bureau.md`
- `rapports/manifeste-fichiers-dossiers-anciens-Bureau-AMN.csv`
- `rapports/journal-transfert-dossiers-anciens-Bureau-AMN.csv`
- `rapports/verification-copie-dossiers-anciens-Bureau-E-AMN.csv`
- `rapports/liste-liberation-dossiers-anciens-Bureau-C-AMN.csv`
- `rapports/AMN-11-liberation-dossiers-anciens-bureau.md`
- `rapports/journal-liberation-dossiers-anciens-Bureau-AMN.csv`
- `rapports/AMN-12-archivage-partiel-OneDrive-Personal.md`
- `rapports/manifeste-transfert-OneDrive-Personal-AMN.csv`
- `rapports/exclusions-techniques-OneDrive-Personal-AMN.csv`
- `rapports/journal-transfert-OneDrive-Personal-AMN.csv`
- `rapports/robocopy-OneDrive-Personal-AMN.log`
- `rapports/verification-partielle-OneDrive-Personal-AMN.csv`
- `rapports/AMN-13-strategie-OneDrive-sans-risque-cloud.md`
- `rapports/AMN-14-liberation-locale-OneDrive.md`
- `rapports/AMN-15-retour-telechargements-doublons.md`
- `rapports/hash-downloads-restants-AMN15.csv`
- `rapports/hash-downloads-plus-1MB-AMN15.csv`
- `rapports/hash-bureau-documents-candidats-AMN15.csv`
- `rapports/doublons-downloads-vs-E-AMN15.csv`
- `rapports/doublons-downloads-vs-bureau-documents-AMN15.csv`
- `rapports/liste-liberation-downloads-AMN15.csv`
- `rapports/journal-liberation-downloads-AMN15.csv`
- `rapports/AMN-16-analyse-temp-cookies-espace-C.md`
- `rapports/journal-liberation-temp-AMN16.csv`
- `rapports/AMN-17-caches-docker-wsl.md`
- `rapports/journal-liberation-caches-techniques-AMN17.csv`
- `rapports/journal-simulation-caches-navigateurs-AMN17.csv`
- `rapports/journal-liberation-caches-navigateurs-AMN17b.csv`
- `rapports/AMN-18-controle-et-relance-espace-C.md`
- `rapports/journal-liberation-temp-AMN16-relance.csv`
- `rapports/AMN-19-budget-disque-R-RStudio-Quarto.md`
- `rapports/AMN-20-defi-moins-50Go-suite-menage.md`
- `rapports/AMN-21-audit-C-Users.md`
- `rapports/AMN-22-feuille-route-paliers-5Go.md`
- `rapports/AMN-23-audit-palier1-documents.md`
- `rapports/manifeste-palier1-AMN23.csv`
- `rapports/exclusions-palier1-Zoom-AMN23.csv`
- `rapports/journal-transfert-palier1-AMN23.csv`
- `rapports/verification-palier1-AMN23.csv`
- `rapports/AMN-24-liberation-palier1.md`
- `rapports/journal-liberation-palier1-AMN24.csv`
- `rapports/AMN-25-strategie-nettoyage-D-vers-E.md`
- `rapports/AMN-26-audit-copie-D-Lecteur-USB.md`
- `rapports/manifeste-D-Lecteur-USB-AMN26.csv`
- `rapports/journal-transfert-D-Lecteur-USB-AMN26.csv`
- `rapports/verification-D-Lecteur-USB-AMN26.csv`
- `rapports/AMN-27-liberation-D-Lecteur-USB.md`
- `rapports/journal-liberation-D-Lecteur-USB-AMN27.csv`
- `rapports/AMN-28-audit-D-VIDEO-Koutoubia.md`
- `rapports/manifeste-D-VIDEO-Koutoubia-AMN28.csv`
- `rapports/journal-transfert-D-VIDEO-Koutoubia-AMN28.csv`
- `rapports/verification-D-VIDEO-Koutoubia-AMN29.csv`
- `rapports/robocopy-D-VIDEO-AMN29.log`
- `rapports/robocopy-D-Koutoubia-AMN29.log`
- `rapports/AMN-29-copie-verification-D-VIDEO-Koutoubia.md`
- `rapports/AMN-30-liberation-D-VIDEO-Koutoubia.md`
- `rapports/journal-liberation-D-VIDEO-Koutoubia-AMN30.csv`
- `rapports/AMN-31-strategie-D-disque-projets-images.md`
- `rapports/AMN-32-archivage-D-DONNEES-Regroupements.md`
- `rapports/manifeste-D-DONNEES-Regroupements-AMN32.csv`
- `rapports/robocopy-D-DONNEES-AMN32.log`
- `rapports/robocopy-D-Dossiers-Regroupements-AMN32.log`
- `rapports/verification-D-DONNEES-Regroupements-AMN32.csv`
- `rapports/AMN-33-liberation-D-DONNEES-Regroupements.md`
- `rapports/journal-liberation-D-DONNEES-Regroupements-AMN33.csv`
- `scripts/liberation-D-DONNEES-Regroupements-AMN33.ps1`
- `scripts/transfert-D-VIDEO-Koutoubia-AMN28.ps1`
- `scripts/liberation-D-VIDEO-Koutoubia-AMN30.ps1`
- `scripts/transfert-D-Lecteur-USB-AMN26.ps1`
- `scripts/liberation-D-Lecteur-USB-AMN27.ps1`
- `scripts/transfert-palier1-AMN23.ps1`
- `scripts/liberation-palier1-AMN24.ps1`
- `scripts/transfert-controle-AMN.ps1`
- `scripts/liberation-C-AMN.ps1`
- `scripts/liberation-downloads-doublons-AMN15.ps1`
- `scripts/liberation-temp-AMN16.ps1`
- `scripts/liberation-caches-techniques-AMN17.ps1`

## 5. Decisions

| Element | Decision | Justification |
|---|---|---|
| `Downloads` | perimetre prioritaire | dossier personnel, non systeme, contient beaucoup d archives et installateurs |
| `D:\ARCHIVE-LN-IA-2026` | destination de simulation | `D:` dispose d espace libre et peut servir d archive temporaire |
| Installateurs `.exe/.msi` | copier puis verifier | souvent lourds et retelechargeables, mais pas a supprimer directement |
| Archives `.zip/.rar/.7z` | copier puis verifier | peuvent contenir des projets importants |
| Doublons confirmes SHA256 | traiter en priorite | hash identique, mais conservation d au moins une copie obligatoire |
| Copies vers `E:` | operation realisee | 80 fichiers copies et verifies |
| Sources sur `C:` | suppression locale realisee | 80 fichiers retires de `Downloads` apres copie et verification |
| Dossier Zoom | conserver | ne pas supprimer le dossier `C:\Users\Utilisateur\Documents\Zoom` |
| Trois derniers dossiers Zoom | conserver | exclus des prochaines suppressions automatiques |
| AMN-15 `Downloads` | suppression locale realisee | 66 doublons confirmes SHA256 retires de `Downloads`, copies conservees dans Bureau/Documents |
| AMN-16 `Temp` | suppression locale realisee | fichiers temporaires de plus de 7 jours retires, fichiers verrouilles conserves |
| Cookies | ne pas supprimer automatiquement | risque de deconnexion et gain faible |
| `C:\DEV\CLPrepas` | conserver | dossier recent signale par utilisateur |
| Docker/WSL | archives vers `E:` | non utilises pour le moment, conservation reversible |
| Caches Chrome/Edge | suppression locale realisee | caches retires sans cookies, mots de passe, favoris ni historique |
| Relance Temp AMN-18 | ne pas forcer davantage | 6174 fichiers anciens restants verrouilles/non supprimables |
| Installation R/RStudio/Quarto | budgeter avant installation | controler `C:` apres chaque bloc |
| Defi moins 50 Go | analyser avant action | objectif possible seulement via desinstallation officielle d outils lourds |
| `C:\Users\All Users` | ne pas traiter comme dossier utilisateur | jonction systeme vers `ProgramData` |
| `C:\Users\Utilisateur` | audit prioritaire | vrai profil utilisateur |
| Defi moins 50 Go | decouper en paliers | chaque etape doit viser 5 a 6 Go |
| Palier 1 AMN-23 | copie avant liberation | ne pas supprimer `Zoom` en bloc, conserver trois dossiers recents |
| Liberation locale palier 1 | realisee | 64 elements retires, 4 dossiers Zoom recents proteges |
| Nettoyage de `D:` | possible par paliers | ne libere pas `C:` directement, mais prepare la reorganisation |
| `D:\pagefile.sys` | ne pas toucher | fichier systeme Windows |
| `D:\Lecteur USB` | copier avant liberation | archive ancienne candidate vers `E:` |
| `D:\Lecteur USB` | liberation realisee | racine conservee vide, archive verifiee sur `E:` |
| `D:\VIDEO` et `D:\Koutoubia` | copie avant liberation | ne pas supprimer avant verification |
| `D:\VIDEO` et `D:\Koutoubia` | copies et verifies | liberation locale possible dans une etape separee |
| `D:\VIDEO` et `D:\Koutoubia` | liberation realisee | archives conservees sur `E:` |
| `D:\pagefile.sys` | ne pas toucher | fichier systeme actif |
| `D:` | organiser avant nouveaux transferts | eviter de recréer une archive confuse |
| `D:\DONNEES` et `D:\Dossiers_Regroupements` | archiver vers `E:` | anciens dossiers non utilises depuis longtemps |
| `D:\DONNEES` et `D:\Dossiers_Regroupements` | liberation realisee | archives verifiees et conservees sur `E:` |

## 6. Commande testee

Simulation sans copie :

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\transfert-controle-AMN.ps1" -DestinationRoot "D:\ARCHIVE-LN-IA-2026"
```

Resultat :

Le script a affiche les 80 transferts prevus. Aucune copie et aucune suppression n ont ete effectuees.

## 7. Commande de copie executee

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\transfert-controle-AMN.ps1" -DestinationRoot "E:\ARCHIVE-LN-IA-2026" -Execute
```

Resultat :

80 fichiers copies vers `E:\ARCHIVE-LN-IA-2026`.

Verification :

80 fichiers verifies OK par SHA256.

Aucune suppression sur `C:`.

## 8. Commande de liberation executee

```powershell
powershell -ExecutionPolicy Bypass -File ".\menage-numerique-ln-ia\scripts\liberation-C-AMN.ps1" -Execute
```

Resultat :

80 fichiers retires localement de `C:\Users\Utilisateur\Downloads`.

Controle :

- 80 statuts `supprime_localement` dans le journal ;
- 0 source encore presente dans la liste ;
- 80 copies conservees sur `E:`.

## 9. Prochaine action

Etape suivante :

`AMN-32 - Creation architecture propre sur D:`

Condition :

Controler que l objectif `C:` est atteint et preparer l installation de R, RStudio et Quarto.

## 10. Conclusion

Le projet a change d echelle correctement :

- on ne travaille plus seulement avec une idee de nettoyage ;
- on dispose maintenant d un audit ;
- on dispose d une detection de doublons ;
- on dispose d un manifeste ;
- on dispose d un script de copie controlee ;
- on a copie 4,1 Go vers `E:` ;
- on a verifie les copies par hash ;
- on a libere environ 4,1 Go de `C:` de maniere controlee.
- on a archive et verifie 13,3 Gio de gros fichiers Zoom sur `E:`.
- on a libere localement les 52 gros fichiers Zoom apres verification.
- on a retire 66 doublons confirmes de `Downloads` avec copies conservees dans Bureau/Documents.
- on a libere les temporaires anciens et fait monter `C:` a environ 92,21 Gio libres.
- on a archive Docker/WSL vers `E:` et fait monter `C:` a environ 97,65 Gio libres.
- on a supprime les caches Chrome/Edge sans cookies et fait monter `C:` a environ 103,17 Gio libres.

Le nettoyage numerique reste controle, documente et reversible autant que possible.
