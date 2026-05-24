# AMN-03 - Plan de transfert controle

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-23

## Objectif

Preparer le transfert controle des fichiers candidats depuis :

`C:\Users\Utilisateur\Downloads`

vers :

- `D:` si l objectif est de soulager rapidement `C:` ;
- ou un disque dur externe 1 To si l objectif est une archive plus durable.

## Principe

Le transfert n est pas une suppression.

On copie d abord.

On verifie ensuite.

On decide plus tard.

## Fichiers de pilotage

- `rapports/audit-disque-AMN.md`
- `rapports/audit-disque-AMN.csv`
- `rapports/hash-candidats-AMN.csv`
- `rapports/doublons-confirmes-AMN.csv`
- `rapports/manifeste-transfert-AMN.csv`
- `scripts/transfert-controle-AMN.ps1`

## Destination conseillee

Sur `D:` :

```text
D:\ARCHIVE-LN-IA-2026\
|-- 01-a-verifier/
|-- 02-archives-projets/
|-- 03-installateurs-anciens/
|-- 04-documents-pedagogiques/
|-- 05-doublons-presumes/
`-- journal-transfert-AMN.md
```

Sur disque externe :

```text
ARCHIVE-LN-IA-2026\
|-- 01-a-verifier/
|-- 02-archives-projets/
|-- 03-installateurs-anciens/
|-- 04-documents-pedagogiques/
|-- 05-doublons-presumes/
`-- journal-transfert-AMN.md
```

## Commande de simulation

Depuis la racine du projet :

```powershell
.\menage-numerique-ln-ia\scripts\transfert-controle-AMN.ps1 -DestinationRoot "D:\ARCHIVE-LN-IA-2026"
```

Cette commande ne copie rien.

Elle affiche seulement ce qui serait copie.

## Commande d execution

Execution uniquement apres validation humaine :

```powershell
.\menage-numerique-ln-ia\scripts\transfert-controle-AMN.ps1 -DestinationRoot "D:\ARCHIVE-LN-IA-2026" -Execute
```

## Interdits

- ne pas supprimer apres copie ;
- ne pas deplacer sans verification ;
- ne pas scanner tout `C:\` ;
- ne pas toucher `Windows`, `Program Files`, `ProgramData`, `AppData` ;
- ne pas traiter les doublons uniquement par le nom.

## Validation avant execution

Avant d utiliser `-Execute`, verifier :

- [ ] le disque cible est branche ;
- [ ] le chemin cible est correct ;
- [ ] le manifeste CSV est lisible ;
- [ ] les fichiers a copier sont bien des candidats ;
- [ ] aucune suppression n est prevue.
