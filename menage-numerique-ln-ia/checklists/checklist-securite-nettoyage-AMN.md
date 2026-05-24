# Checklist sécurité nettoyage AMN

**Projet : AMN — Atelier Ménage Numérique Intelligent**  
**Version : 1.0**  
**Destination : animateur, participant, Oria-code, Codex**

---

## 1. Règle d’or

> Aucun fichier ne doit être supprimé sans rapport préalable, quarantaine possible et validation humaine.

---

## 2. Avant toute action

Cocher avant de commencer.

- [ ] Je sais quel dossier je vais analyser.
- [ ] Je n’analyse pas tout le disque `C:\`.
- [ ] Je commence par un dossier personnel.
- [ ] Je ne touche pas aux dossiers système.
- [ ] Je sais où sera créé le rapport.
- [ ] Je sais où sera créée la quarantaine.
- [ ] Je comprends que l’audit ne supprime rien.
- [ ] Je peux reporter toute décision.
- [ ] Les fichiers importants sont sauvegardés ou identifiés.
- [ ] L’utilisateur final comprend la méthode.

---

## 3. Dossiers recommandés pour commencer

- [ ] Bureau
- [ ] Téléchargements
- [ ] Documents
- [ ] Images
- [ ] Vidéos
- [ ] Musique
- [ ] Dossiers de projet personnels
- [ ] Exports Zoom
- [ ] Exports OBS
- [ ] Exports Canva
- [ ] Archives personnelles

---

## 4. Dossiers à ne jamais toucher sans expertise

Ne pas analyser, déplacer ou nettoyer ces dossiers dans un atelier standard.

```text
C:\Windows
C:\Program Files
C:\Program Files (x86)
C:\ProgramData
C:\Users\<utilisateur>\AppData
C:\Recovery
C:\System Volume Information
```

Cocher la règle :

- [ ] Je n’ai pas sélectionné un dossier système.
- [ ] Je n’ai pas sélectionné `AppData`.
- [ ] Je n’ai pas sélectionné `Program Files`.
- [ ] Je n’ai pas sélectionné `C:\Windows`.

---

## 5. Fichiers à traiter avec prudence

Les fichiers suivants peuvent être personnels ou importants.

Ils demandent une vérification.

```text
.docx
.xlsx
.pptx
.pdf
.md
.json
.csv
.zip
.rar
.7z
.psd
.ai
.mp4
.mov
```

Question obligatoire :

- [ ] Ce fichier est-il lié à un projet actuel ?
- [ ] Ce fichier existe-t-il ailleurs ?
- [ ] Ce fichier a-t-il une valeur administrative, pédagogique ou professionnelle ?
- [ ] Ce fichier est-il une ancienne version utile ?
- [ ] Ce fichier doit-il être archivé au lieu d’être supprimé ?

---

## 6. Fichiers souvent candidats à vérification

Ces fichiers peuvent souvent occuper de l’espace.

Ils ne doivent pas être supprimés sans contrôle.

```text
anciens installateurs .exe
anciens installateurs .msi
archives .zip
archives .rar
vidéos .mp4
captures d’écran
exports Zoom
enregistrements OBS
copies de dossiers
fichiers téléchargés plusieurs fois
anciens exports Canva
images WhatsApp
```

Actions prudentes :

- [ ] vérifier ;
- [ ] archiver ;
- [ ] déplacer ;
- [ ] mettre en quarantaine ;
- [ ] supprimer seulement plus tard si validé.

---

## 7. Doublons

Avant de traiter un doublon :

- [ ] Le doublon est confirmé par hash.
- [ ] Le nom seul n’a pas été utilisé comme preuve.
- [ ] Au moins une copie est conservée.
- [ ] Les chemins sont affichés.
- [ ] L’utilisateur comprend quelle copie sera gardée.
- [ ] Les autres copies vont d’abord en quarantaine.
- [ ] Aucune suppression automatique n’est lancée.

Phrase de contrôle :

> Même contenu par hash ne signifie pas suppression immédiate.  
> Cela signifie vérification et décision.

---

## 8. Quarantaine

Avant de déplacer vers quarantaine :

- [ ] Le dossier de quarantaine existe.
- [ ] La date est indiquée.
- [ ] Le fichier source est noté.
- [ ] Le chemin original est conservé.
- [ ] La raison du déplacement est notée.
- [ ] Le participant valide le déplacement.
- [ ] Le fichier n’est pas système.
- [ ] La restauration reste possible.

Structure recommandée :

```text
quarantaine/
  AAAA-MM-JJ/
    fichiers-lourds/
    doublons/
    archives/
    installations/
    a-verifier/
    journal-quarantaine.md
```

---

## 9. Journal obligatoire

Chaque action doit laisser une trace.

Champs minimaux :

```text
Date :
Participant :
Dossier analysé :
Fichier :
Chemin source :
Chemin quarantaine :
Taille :
Hash :
Raison :
Action :
Validation humaine :
Commentaire :
```

Cocher :

- [ ] Le journal existe.
- [ ] Chaque action est notée.
- [ ] Les chemins sources sont conservés.
- [ ] Les décisions sont compréhensibles.

---

## 10. Avant suppression définitive

Ne supprimer définitivement que si toutes les cases sont cochées.

- [ ] Le fichier est déjà passé par la quarantaine.
- [ ] Le fichier n’est pas système.
- [ ] Le fichier est identifié.
- [ ] Le fichier n’est plus utile.
- [ ] Une copie existe si nécessaire.
- [ ] Le participant confirme.
- [ ] Le journal est complet.
- [ ] Le fichier peut être restauré depuis une sauvegarde ou n’a pas besoin de restauration.
- [ ] La décision n’est pas prise dans la précipitation.

Si une case n’est pas cochée :

> Ne pas supprimer maintenant.

---

## 11. Signaux d’arrêt immédiat

Arrêter l’opération si :

- [ ] le participant hésite ;
- [ ] le fichier est incompris ;
- [ ] le dossier est système ;
- [ ] le fichier appartient à un logiciel ;
- [ ] le chemin contient `Windows` ;
- [ ] le chemin contient `Program Files` ;
- [ ] le chemin contient `AppData` ;
- [ ] le fichier semble lié à une configuration ;
- [ ] la quarantaine n’est pas prête ;
- [ ] aucun rapport n’existe ;
- [ ] aucun journal n’est actif.

---

## 12. Validation humaine

Question à poser avant chaque action sensible :

> Comprenez-vous ce fichier et acceptez-vous de le déplacer en quarantaine avant toute suppression ?

Réponses possibles :

- Oui, déplacer en quarantaine.
- Non, conserver.
- Je ne sais pas, ne pas toucher.
- Reporter la décision.

---

## 13. Après l’atelier

- [ ] Le bilan final est créé.
- [ ] La quarantaine est conservée quelques jours.
- [ ] Les suppressions définitives sont reportées si doute.
- [ ] Les fichiers importants sont sauvegardés.
- [ ] Une routine mensuelle est proposée.
- [ ] Le participant sait quoi faire seul la prochaine fois.

---

## 14. Phrase mémoire

```text
Je ne supprime pas ce que je ne comprends pas.
Je ne touche pas au système.
Je déplace d’abord en quarantaine.
Je décide après vérification.
```
