# Controle du contenu AMN pour Projet-As-R

Date : 2026-05-23  
Dossier controle : `C:\DEV\Projet-as-R-ln-ia\menage-numerique-ln-ia`

## 1. Objectif du controle

Verifier si le dossier `menage-numerique-ln-ia` peut servir d etape zero au Projet-As-R.

L objectif est de preparer le nettoyage numerique de l ordinateur avant l installation de R, RStudio et Quarto.

Regle centrale :

> Rapport d abord. Quarantaine ensuite. Decision humaine a la fin.

## 2. Etat general

Le dossier contient un pack documentaire AMN coherent.

AMN signifie :

`Atelier Menage Numerique Intelligent`

Le contenu est pertinent pour Projet-As-R parce qu il permet de :

- clarifier la methode de nettoyage ;
- eviter les suppressions dangereuses ;
- separer audit, decision et action ;
- preparer une quarantaine ;
- produire des rapports lisibles ;
- documenter les decisions humaines.

Verdict :

`UTILISABLE POUR L ETAPE ZERO`

Mais le dossier doit encore etre range et complete avant usage operationnel.

## 3. Fichiers presents

Fichiers sources detectes a la racine :

- `guide-source-pedagogique-AMN.md`
- `cahier-des-charges-AMN.md`
- `dossier-operationnel-AMN.md`
- `manuel-instructions-prompts-AMN.md`
- `checklist-securite-nettoyage-AMN.md`
- `fiche-synthese-AMN.md`
- `lettre-mission-AMN.md`
- `README-pack-AMN.md`
- `PROMPT-CODEX-CREATION-FICHIERS-AMN.md`
- `pack-sources-AMN-consolide.md`
- `pack-sources-AMN.zip`

Volume total approximatif des fichiers racine :

`128025 octets`

Le pack est leger. Le probleme n est donc pas la taille du pack, mais son organisation.

## 4. Dossiers presents

Dossiers detectes :

- `assets`
- `checklists`
- `docs`
- `quarantaine`
- `rapports`
- `scripts`

Constat :

Ces dossiers existent, mais ils sont actuellement vides, sauf le present rapport cree dans `rapports`.

## 5. Controle de coherence

Points forts :

- La finalite est claire : reprendre le controle sans nettoyage brutal.
- La regle de securite est repetee dans plusieurs documents.
- La quarantaine est bien prevue.
- La validation humaine est centrale.
- Les dossiers systeme a eviter sont identifies.
- Les livrables attendus sont definis.
- La methode est pedagogique et progressive.

Points a corriger :

- Les fichiers documentaires sont a la racine alors que le pack recommande `docs/` et `checklists/`.
- Les scripts attendus ne sont pas encore presents.
- Les rapports d audit reels ne sont pas encore generes.
- Le chemin historique `C:\DEV\CLPrepas\menage-numerique-ln-ia` apparait dans le pack source consolide archive.
- Le fichier `pack-sources-AMN-consolide.md` duplique largement les autres contenus.
- Le fichier `pack-sources-AMN.zip` est une archive source utile, mais pas necessaire pour l usage quotidien.

## 6. Controle securite

Le contenu respecte bien les principes de securite suivants :

- aucune suppression directe ;
- pas d audit global de `C:\` ;
- priorite aux dossiers personnels ;
- exclusion des dossiers systeme ;
- rapport avant action ;
- quarantaine avant suppression ;
- decision humaine obligatoire ;
- possibilite de restauration.

Verdict securite :

`BON`

Condition :

Ne lancer aucune action de suppression ou de deplacement automatique avant la creation d un rapport d audit.

## 7. Controle pour Projet-As-R

Pour le Projet-As-R, ce dossier doit jouer le role de module preparatoire.

Position dans l ordre strategique :

1. Clarifier la finalite : deja fait dans les documents Projet-As-R.
2. Nettoyer l ordinateur : ce module AMN sert a cette etape.
3. Creer l architecture du projet : deja commence.
4. Installer R : apres nettoyage controle.
5. Installer RStudio.
6. Installer Quarto.
7. Faire un test minimal.
8. Produire un premier rapport.
9. Versionner avec Git.
10. Publier un premier exemple.

Conclusion :

AMN est compatible avec Projet-As-R.

Il faut maintenant transformer le pack AMN en outil local de controle.

## 8. Actions recommandees maintenant

Action 1 : ranger les fichiers

- Deplacer les documents de fond vers `docs/`.
- Deplacer la checklist vers `checklists/`.
- Garder `README-pack-AMN.md` a la racine ou le transformer en `README.md`.
- Garder `pack-sources-AMN-consolide.md` comme archive de reference.
- Garder `pack-sources-AMN.zip` comme archive source, sans l utiliser au quotidien.

Action 2 : creer les fichiers operationnels manquants

- `quarantaine/journal-quarantaine.md`
- `rapports/audit-disque-AMN.md`
- `rapports/audit-disque-AMN.csv`
- `rapports/doublons-AMN.md`
- `rapports/bilan-final-AMN.md`

Action 3 : preparer un audit sans suppression

Premier perimetre recommande :

- `Telechargements`
- `Bureau`
- `Documents`

Perimetre interdit au demarrage :

- `C:\Windows`
- `C:\Program Files`
- `C:\Program Files (x86)`
- `C:\ProgramData`
- `AppData`
- tout le disque `C:\`

## 9. Erreurs a eviter

- Commencer par supprimer.
- Scanner tout le disque `C:\`.
- Traiter `AppData` comme un dossier ordinaire.
- Supprimer un fichier parce qu il est lourd.
- Supprimer un doublon sur la base du nom seulement.
- Oublier le journal de quarantaine.
- Installer R avant d avoir assez d espace et une structure claire.

## 10. Prochaine etape concrete

La prochaine etape doit etre :

`AMN-01 - Ranger le pack et creer les fichiers operationnels de controle`

Livrable attendu :

- dossier `docs/` rempli ;
- dossier `checklists/` rempli ;
- journal de quarantaine cree ;
- rapport d audit initial prepare ;
- aucune suppression effectuee ;
- aucun fichier personnel deplace.

Validation :

On pourra ensuite lancer un premier audit en mode observation uniquement.

---

## 11. Execution AMN-01

Date : 2026-05-23

Statut :

`TERMINE`

Actions realisees :

- documents de fond ranges dans `docs/` ;
- checklist rangee dans `checklists/` ;
- README officiel du module cree ;
- journal de quarantaine cree ;
- modeles de rapports crees ;
- dossier `scripts/` documente ;
- aucune suppression effectuee ;
- aucun fichier personnel deplace ;
- aucun audit disque lance.

Fichiers operationnels crees :

- `README.md`
- `quarantaine/journal-quarantaine.md`
- `rapports/audit-disque-AMN.md`
- `rapports/audit-disque-AMN.csv`
- `rapports/doublons-AMN.md`
- `rapports/bilan-final-AMN.md`
- `scripts/README-scripts-AMN.md`

Note :

Le fichier `pack-sources-AMN-consolide.md` reste a la racine comme archive de reference. Il peut contenir d anciennes mentions historiques, mais il n est pas le fichier de pilotage quotidien.

## 12. Prochaine etape

La prochaine etape est :

`AMN-02 - Premier audit en mode observation uniquement`

Perimetre recommande pour commencer :

- `Telechargements`
- `Bureau`
- `Documents`

Interdiction maintenue :

- pas d audit global de `C:\` ;
- pas de suppression ;
- pas de deplacement ;
- pas de traitement de `AppData` ;
- pas d action sur les dossiers systeme.
