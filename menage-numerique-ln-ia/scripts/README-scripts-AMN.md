# Scripts AMN attendus

Ce dossier recevra les scripts du module AMN.

Important : aucun script ne doit supprimer directement des fichiers.

## Scripts prevus

- `audit_disque.py` : analyser un dossier personnel et produire un rapport.
- `detect_doublons.py` : reperer les doublons exacts par hash.
- `quarantaine.py` : deplacer uniquement les fichiers valides humainement.
- `generer_rapport.py` : compiler les resultats en bilan lisible.

## Regles techniques

- mode observation par defaut ;
- confirmation explicite avant tout deplacement ;
- journal obligatoire ;
- chemins originaux conserves ;
- dossiers systeme exclus par defaut.
