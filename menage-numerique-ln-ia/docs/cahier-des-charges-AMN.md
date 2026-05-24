# Cahier des charges AMN

**Projet : AMN — Atelier Ménage Numérique Intelligent**  
**Version : 1.0**  
**Destination : Oria-code, Codex, animateurs LN-IA**

---

## 1. Objet du cahier des charges

Ce document définit les besoins fonctionnels, les limites, les règles de sécurité, les livrables techniques et les critères de réussite du projet AMN.

AMN doit aider à analyser le désordre numérique d’un ordinateur sans suppression directe.

La priorité est la sécurité.

Le projet doit produire des rapports lisibles, une logique de quarantaine et une décision humaine avant toute suppression définitive.

---

## 2. Objectif général

Construire un atelier et un mini-système de travail permettant de :

- comprendre ce qui encombre un ordinateur ;
- identifier les fichiers lourds ;
- repérer les dossiers personnels volumineux ;
- détecter les doublons exacts ;
- classer les fichiers par décision ;
- déplacer les éléments suspects en quarantaine ;
- garder une trace des actions ;
- supprimer seulement après validation humaine.

---

## 3. Périmètre autorisé

Le périmètre autorisé concerne d’abord les dossiers personnels.

### Dossiers recommandés

```text
Bureau
Téléchargements
Documents
Images
Vidéos
Musique
Dossiers de projets personnels
Exports Zoom
Exports OBS
Exports Canva
Archives ZIP personnelles
Dossiers de formations
Dossiers de productions IA
```

### Types de fichiers à observer

```text
.pdf
.docx
.pptx
.xlsx
.mp4
.mov
.avi
.mkv
.jpg
.jpeg
.png
.zip
.rar
.7z
.exe
.msi
.iso
.psd
.ai
json
csv
md
```

### Actions autorisées

- audit en lecture seule ;
- rapport de taille ;
- classement ;
- détection de doublons exacts par hash ;
- proposition de quarantaine ;
- déplacement vers quarantaine après confirmation ;
- génération de journal ;
- génération de bilan ;
- restauration depuis quarantaine.

---

## 4. Périmètre interdit

Le projet ne doit pas effectuer de nettoyage agressif.

### Dossiers interdits par défaut

```text
C:\Windows
C:\Program Files
C:\Program Files (x86)
C:\ProgramData
C:\Users\<utilisateur>\AppData
C:\Recovery
C:\System Volume Information
```

### Actions interdites

- suppression automatique sans rapport ;
- suppression directe sans quarantaine ;
- suppression globale d’un disque ;
- modification du registre Windows ;
- suppression de fichiers système ;
- suppression de fichiers cachés système ;
- nettoyage de `AppData` sans expertise ;
- suppression par similarité de nom ;
- suppression de doublons sans hash ;
- suppression de toutes les anciennes versions sans validation ;
- optimisation agressive du système ;
- action irréversible sans journal.

---

## 5. Besoins fonctionnels

## 5.1 Audit disque

Le système doit pouvoir analyser un dossier cible.

Entrées :

- chemin du dossier ;
- extensions à inclure ou exclure ;
- taille minimale ;
- profondeur maximale ;
- mode lecture seule.

Sorties :

- nombre total de fichiers ;
- taille totale ;
- top 20 fichiers lourds ;
- top 20 dossiers lourds ;
- répartition par extension ;
- fichiers anciens ;
- fichiers suspects à vérifier ;
- rapport Markdown ;
- rapport CSV.

---

## 5.2 Rapport des fichiers lourds

Le système doit lister les fichiers les plus volumineux.

Champs attendus :

```text
chemin
nom
extension
taille
date de modification
catégorie proposée
action proposée
niveau de prudence
```

Niveaux de prudence :

- faible ;
- moyen ;
- élevé ;
- interdit.

---

## 5.3 Détection des doublons exacts

La détection doit utiliser un hash de contenu.

Exemples :

- SHA-256 ;
- SHA-1 ;
- MD5 seulement si l’objectif est local et non sécuritaire.

Champs attendus :

```text
hash
nombre de copies
taille par fichier
taille récupérable potentielle
chemins
recommandation
```

Règles :

- ne jamais supprimer toutes les copies ;
- conserver au moins une copie ;
- proposer les autres à la quarantaine ;
- afficher les chemins avant action ;
- exiger une validation humaine.

---

## 5.4 Quarantaine

Le système doit pouvoir déplacer des fichiers vers une quarantaine.

Structure recommandée :

```text
quarantaine/
  AAAA-MM-JJ/
    fichiers-lourds/
    doublons/
    installations/
    archives/
    a-verifier/
    journal-quarantaine.md
```

Chaque déplacement doit être journalisé.

Champs du journal :

```text
date
chemin source
chemin quarantaine
taille
raison
hash si disponible
statut
commentaire humain
```

---

## 5.5 Restauration

La quarantaine doit permettre une restauration.

Le système doit conserver le chemin source original.

Le journal doit permettre de remettre un fichier à sa place si nécessaire.

---

## 5.6 Mode simulation

Tout script doit démarrer en mode simulation.

Nom recommandé :

```text
--dry-run
```

Le mode simulation :

- affiche ce qui serait fait ;
- ne déplace rien ;
- ne supprime rien ;
- génère un rapport préalable.

---

## 5.7 Mode action contrôlée

Le mode action contrôlée doit demander une validation explicite.

Exemple :

```text
--confirm
```

La commande ne doit agir que si :

- un rapport existe ;
- le périmètre est autorisé ;
- l’utilisateur confirme ;
- le journal est actif ;
- la quarantaine est configurée.

---

## 6. Contraintes de sécurité

### 6.1 Principe de non-destruction

Aucune suppression directe par défaut.

Tout fichier doit d’abord être déplacé ou marqué.

### 6.2 Principe de lisibilité

Les rapports doivent être lisibles par un non-technicien.

### 6.3 Principe de traçabilité

Chaque action doit laisser une trace.

### 6.4 Principe de validation humaine

L’humain décide.

L’outil propose.

### 6.5 Principe de périmètre limité

Le nettoyage commence par les dossiers personnels.

### 6.6 Principe de sauvegarde

Pour les fichiers importants, la sauvegarde vient avant la suppression.

---

## 7. Livrables techniques attendus

## 7.1 Arborescence du projet

```text
menage-numerique-ln-ia/
  docs/
    guide-source-pedagogique-AMN.md
    cahier-des-charges-AMN.md
    dossier-operationnel-AMN.md
    manuel-instructions-prompts-AMN.md
  scripts/
    audit_disque.py
    detect_doublons.py
    quarantaine.py
    rapport_amende.py
  rapports/
    .gitkeep
  quarantaine/
    .gitkeep
  checklists/
    checklist-securite-nettoyage-AMN.md
  assets/
    .gitkeep
  README.md
  lettre-mission-AMN.md
```

Le nom `rapport_amende.py` peut être remplacé par `generer_rapport.py` si le projet préfère un nom plus explicite.

---

## 7.2 Scripts attendus

### Script 1 — audit_disque.py

Mission :

- scanner un dossier ;
- calculer les tailles ;
- générer un rapport.

Commandes attendues :

```bash
py scripts/audit_disque.py --path "C:\Users\Utilisateur\Downloads" --dry-run
```

### Script 2 — detect_doublons.py

Mission :

- repérer les doublons exacts ;
- calculer les hash ;
- générer un rapport.

Commande attendue :

```bash
py scripts/detect_doublons.py --path "C:\Users\Utilisateur\Documents" --dry-run
```

### Script 3 — quarantaine.py

Mission :

- déplacer les fichiers validés vers quarantaine ;
- créer le journal ;
- permettre la restauration.

Commande attendue :

```bash
py scripts/quarantaine.py --from-list rapports/a-quarantainer.csv --confirm
```

### Script 4 — generer_rapport.py

Mission :

- compiler les résultats en rapport final ;
- produire Markdown et CSV.

Commande attendue :

```bash
py scripts/generer_rapport.py --input rapports --output rapports/bilan-final-AMN.md
```

---

## 8. Livrables documentaires attendus

```text
docs/guide-source-pedagogique-AMN.md
docs/cahier-des-charges-AMN.md
docs/dossier-operationnel-AMN.md
docs/manuel-instructions-prompts-AMN.md
checklists/checklist-securite-nettoyage-AMN.md
docs/fiche-synthese-AMN.md
```

---

## 9. Critères de réussite

Le projet est réussi si :

- aucun fichier n’est supprimé automatiquement ;
- un rapport existe avant toute action ;
- les dossiers système sont exclus par défaut ;
- les doublons sont comparés par hash ;
- la quarantaine est utilisée avant suppression ;
- chaque action est journalisée ;
- un non-technicien peut comprendre le rapport ;
- le participant sait quoi garder, déplacer, archiver ou supprimer ;
- le projet peut être rejoué sur un autre ordinateur ;
- Codex peut créer et ranger les fichiers sans ambiguïté.

---

## 10. Critères d’arrêt

L’opération doit s’arrêter si :

- le dossier analysé est un dossier système ;
- l’espace de quarantaine n’est pas disponible ;
- le rapport préalable n’existe pas ;
- l’utilisateur ne valide pas ;
- un fichier semble critique ;
- le script détecte une erreur de chemin ;
- le disque montre un comportement anormal ;
- le participant ne comprend pas l’action proposée.

---

## 11. Recommandations pour Codex

Codex doit respecter ces règles :

1. Ne pas improviser de suppression.
2. Créer d’abord les fichiers Markdown.
3. Créer ensuite les scripts en mode lecture seule.
4. Ajouter des options `--dry-run`.
5. Ajouter des logs.
6. Ajouter des exclusions système.
7. Tester sur un dossier exemple.
8. Produire un README clair.
9. Ne jamais lancer un script sur tout `C:\`.
10. Demander validation avant toute action réelle.

---

## 12. Recommandations pour Oria-code

Oria-code doit construire les outils avec cette logique :

- simple ;
- lisible ;
- modulaire ;
- sécurisé ;
- compatible Windows ;
- compatible avec `py` ;
- sans suppression directe ;
- orienté rapport ;
- orienté apprentissage.

---

## 13. Phrase de contrôle

Avant toute exécution réelle, poser cette question :

> Ai-je un rapport lisible, une quarantaine prête, une sauvegarde des éléments importants et une validation humaine claire ?

Si la réponse n’est pas oui, l’action ne doit pas être exécutée.
