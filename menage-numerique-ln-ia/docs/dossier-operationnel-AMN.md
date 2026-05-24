# Dossier opérationnel AMN

**Projet : AMN — Atelier Ménage Numérique Intelligent**  
**Version : 1.0**  
**Destination : animateur, participant, équipe LN-IA**

---

## 1. Objectif du dossier opérationnel

Ce document décrit le déroulé pratique de l’atelier AMN.

Il sert de guide de terrain.

Il explique quoi faire avant, pendant et après l’atelier.

Il permet à un animateur de conduire la séance sans improvisation dangereuse.

---

## 2. Principe général

L’atelier suit cinq étapes.

```text
1. Observer
2. Auditer
3. Classer
4. Mettre en quarantaine
5. Valider puis supprimer si nécessaire
```

La suppression définitive n’est pas l’objectif principal.

L’objectif principal est la reprise de contrôle.

---

## 3. Préparation avant l’atelier

## 3.1 Préparation participant

Le participant doit :

- brancher son ordinateur ;
- libérer un moment calme ;
- fermer les applications non nécessaires ;
- vérifier son espace libre approximatif ;
- préparer un disque externe si possible ;
- ne rien supprimer avant l’atelier ;
- identifier les dossiers qu’il souhaite analyser.

## 3.2 Dossiers conseillés pour commencer

```text
Bureau
Téléchargements
Documents
Images
Vidéos
```

## 3.3 Dossiers à éviter

```text
C:\Windows
C:\Program Files
C:\Program Files (x86)
C:\ProgramData
AppData
Recovery
System Volume Information
```

## 3.4 Préparation animateur

L’animateur prépare :

- la fiche synthèse AMN ;
- la checklist sécurité ;
- les prompts d’audit ;
- le modèle de rapport ;
- le dossier de quarantaine ;
- les exemples de catégories ;
- une explication simple des doublons par hash.

---

## 4. Structure de travail recommandée

Dans le projet :

```text
menage-numerique-ln-ia/
  docs/
  scripts/
  rapports/
  quarantaine/
  checklists/
  assets/
```

Dans l’ordinateur participant, créer au besoin :

```text
AMN-travail/
  rapports/
  quarantaine/
  decisions/
```

---

## 5. Déroulé pratique de l’atelier

## Étape 1 — Accueil et cadrage

### Objectif

Rassurer et installer les règles.

### Message animateur

> Aujourd’hui, nous n’allons pas supprimer au hasard.  
> Nous allons comprendre ce qui encombre votre ordinateur.  
> Nous allons produire un rapport.  
> Puis nous déciderons humainement.

### Actions

- présenter la promesse ;
- rappeler les zones interdites ;
- rappeler la logique de quarantaine ;
- vérifier que le participant est d’accord avec la méthode.

### Production

- accord de principe ;
- dossier AMN créé ;
- checklist ouverte.

---

## Étape 2 — Choix du périmètre

### Objectif

Choisir une zone simple et non système.

### Priorité

Commencer par un dossier personnel.

Exemple :

```text
C:\Users\Utilisateur\Downloads
```

ou :

```text
C:\Users\Utilisateur\Desktop
```

### Règles

- ne pas choisir tout le disque ;
- ne pas choisir `C:\Windows` ;
- ne pas choisir `Program Files` ;
- ne pas choisir `AppData` ;
- choisir un périmètre limité.

### Production

Une ligne de cadrage :

```text
Périmètre analysé : Téléchargements
Date : AAAA-MM-JJ
Mode : audit sans suppression
```

---

## Étape 3 — Audit sans suppression

### Objectif

Voir ce qui occupe l’espace.

### Actions

- lister les fichiers lourds ;
- lister les extensions dominantes ;
- repérer les dossiers volumineux ;
- repérer les fichiers très anciens ;
- repérer les archives et installateurs ;
- générer un rapport.

### Consigne participant

Ne supprimez rien pendant cette étape.

### Consigne animateur

Ne donnez pas une consigne de suppression immédiate.

### Production

```text
rapports/audit-disque-AMN.md
```

---

## Étape 4 — Lecture du rapport

### Objectif

Comprendre le rapport.

### Questions à poser

- Quels fichiers sont les plus lourds ?
- Ces fichiers sont-ils encore utiles ?
- Sont-ils personnels ou techniques ?
- Existe-t-il une copie ailleurs ?
- Faut-il archiver ?
- Faut-il vérifier ?
- Faut-il déplacer en quarantaine ?
- Faut-il ne rien toucher ?

### Catégories

```text
CONSERVER
ARCHIVER
DÉPLACER
VÉRIFIER
QUARANTAINE
NE PAS TOUCHER
SUPPRESSION POSSIBLE APRÈS VALIDATION
```

### Production

Une table de décision.

---

## Étape 5 — Détection prudente des doublons

### Objectif

Repérer les doublons exacts.

### Règle

Un doublon doit être confirmé par hash.

Le nom ne suffit pas.

### Actions

- calculer les hash ;
- regrouper les fichiers identiques ;
- afficher les chemins ;
- conserver une copie ;
- proposer les autres à la quarantaine.

### Consigne participant

Ne supprimez pas un doublon simplement parce que son nom ressemble à un autre.

### Production

```text
rapports/doublons-AMN.md
```

---

## Étape 6 — Mise en quarantaine

### Objectif

Déplacer sans détruire.

### Conditions

Un fichier peut être déplacé en quarantaine si :

- il est clairement identifié ;
- il appartient au périmètre autorisé ;
- il n’est pas système ;
- le participant comprend la raison ;
- l’action est notée.

### Structure

```text
quarantaine/
  AAAA-MM-JJ/
    fichiers-lourds/
    doublons/
    archives/
    installations/
    a-verifier/
```

### Journal

Chaque fichier déplacé doit être noté.

```text
Date :
Source :
Destination quarantaine :
Taille :
Raison :
Décision :
Validation :
```

---

## Étape 7 — Vérification après quarantaine

### Objectif

Vérifier que l’ordinateur reste utilisable.

### Actions

- ouvrir les dossiers de travail habituels ;
- vérifier les documents importants ;
- vérifier les projets récents ;
- vérifier les raccourcis ;
- vérifier les fichiers nécessaires à une formation, une séance ou un projet.

### Consigne

La quarantaine doit rester quelques jours avant suppression définitive.

---

## Étape 8 — Suppression définitive contrôlée

### Objectif

Supprimer seulement ce qui est validé.

### Conditions minimales

- le fichier est en quarantaine ;
- le participant confirme qu’il n’en a plus besoin ;
- une sauvegarde existe si le fichier était important ;
- le journal est complet ;
- aucune alerte n’existe.

### Décision

La suppression définitive n’est pas obligatoire pendant l’atelier.

Elle peut être reportée.

---

## Étape 9 — Bilan final

### Objectif

Transformer l’action en apprentissage.

### Contenu du bilan

- dossier analysé ;
- taille totale observée ;
- fichiers lourds repérés ;
- doublons repérés ;
- fichiers déplacés en quarantaine ;
- espace potentiellement libérable ;
- décisions prises ;
- actions reportées ;
- routine proposée.

### Production

```text
rapports/bilan-final-AMN.md
```

---

## 6. Consignes animateur

L’animateur doit :

- parler simplement ;
- rassurer ;
- ralentir avant chaque action ;
- faire reformuler la décision ;
- refuser les suppressions impulsives ;
- rappeler la méthode ;
- garder une trace ;
- expliquer les limites ;
- orienter vers une sauvegarde si nécessaire.

Phrase utile :

> Nous n’allons pas chercher à tout nettoyer.  
> Nous allons nettoyer ce qui est compris et vérifié.

---

## 7. Consignes participant

Le participant doit :

- ne pas supprimer sans validation ;
- signaler les fichiers importants ;
- poser des questions ;
- vérifier avant de décider ;
- accepter de reporter une suppression ;
- garder le dossier de quarantaine ;
- relire le bilan final.

Phrase utile :

> Si je ne comprends pas le rôle d’un fichier, je ne le supprime pas.

---

## 8. Routine mensuelle AMN

Une fois par mois :

1. Ouvrir Téléchargements.
2. Trier les fichiers récents.
3. Déplacer les documents utiles.
4. Archiver les anciennes vidéos.
5. Supprimer les installateurs inutiles après vérification.
6. Chercher les doublons exacts.
7. Mettre en quarantaine.
8. Supprimer seulement après quelques jours.
9. Noter le gain d’espace.
10. Garder un rapport court.

---

## 9. Indicateurs simples

| Indicateur | Objectif |
|---|---|
| Rapport produit | Oui |
| Dossiers système évités | Oui |
| Quarantaine créée | Oui |
| Doublons par hash | Oui |
| Suppression directe | Non |
| Décision humaine | Oui |
| Bilan final | Oui |

---

## 10. Clôture de l’atelier

Message de clôture :

> Vous n’avez pas seulement libéré de l’espace.  
> Vous avez appris une méthode.  
> Votre ordinateur devient plus lisible.  
> Votre travail devient plus calme.  
> La prochaine étape est de transformer cette méthode en routine.
