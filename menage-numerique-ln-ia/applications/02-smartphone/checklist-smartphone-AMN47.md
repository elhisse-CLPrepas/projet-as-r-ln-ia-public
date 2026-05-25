# Checklist AMN-47 - Vidage smartphone GrandSUCCES

## Preparation

- [x] Smartphone detecte par Windows sous le nom `GrandSUCCES`.
- [x] Disque `D:` disponible.
- [x] Dossier de sauvegarde cree sur `D:`.
- [x] Smartphone ouvert dans Windows.
- [x] Stockage interne visible au moins une fois sous le nom `Phone`.
- [ ] Mode USB confirme sur `Transfert de fichiers / MTP`.
- [ ] Methode retenue : copie manuelle par Explorateur Windows, car l'acces MTP par script est instable.
- [ ] Batterie suffisante ou telephone branche.

## Copie vers D:

- [x] Copier `DCIM\Camera` vers `01-Photos` et `02-Videos`.
- [x] Copier `Pictures` vers `01-Photos`.
- [x] Copier `Movies` vers `02-Videos`.
- [x] Copier `Music`, `Recordings`, `Voice Recorder` vers `03-Sons`.
- [x] Copier `Documents`, `Download`, `Bluetooth` vers `04-Documents` ou `06-A-trier`.
- [ ] Copier `WhatsApp\Media` vers `05-WhatsApp` si le dossier devient visible avec ses fichiers.
- [x] Tenter `Android\media\com.whatsapp`.

## Controle

- [ ] Comparer les tailles approximatives smartphone / D:.
- [ ] Ouvrir plusieurs photos.
- [ ] Ouvrir plusieurs videos.
- [ ] Ouvrir plusieurs documents anciens.
- [ ] Noter les dossiers douteux dans le journal.

## Bilan provisoire

- [x] Bilan local cree : `journaux\bilan-D-AMN47.csv`.
- [x] Environ 3,98 Gio observes sur D: apres copie.
- [ ] Gain 50 % non encore garanti.

## Liberation du smartphone

- [ ] Supprimer uniquement les dossiers verifies.
- [ ] Vider la corbeille de la Galerie si elle existe.
- [ ] Vider les caches des applications lourdes si necessaire.
- [ ] Redemarrer le smartphone.
- [ ] Controler l'espace libre final.
