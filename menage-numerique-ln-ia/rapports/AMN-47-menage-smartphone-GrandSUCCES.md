# AMN-47 - Menage smartphone GrandSUCCES

Date : 2026-05-24

Objectif : vider le smartphone quasi plein a plus de 50 % en creant une archive locale propre sur D:.

## Etat initial

Telephone detecte :

`GrandSUCCES`

Type :

`Lecteur multimedia portable`

Destination reservee :

`D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES`

Espace libre observe sur D: :

environ 146,25 Gio / 157,03 Go libres.

## Structure creee

- `01-Photos`
- `02-Videos`
- `03-Sons`
- `04-Documents`
- `05-WhatsApp`
- `06-A-trier`
- `99-Journaux`

## Strategie

Le smartphone est connecte en MTP. Pour eviter les pertes, la copie se fait d'abord vers D:, puis la suppression se fait manuellement depuis le smartphone ou l'Explorateur Windows apres verification.

Priorite :

1. Videos camera.
2. Videos WhatsApp.
3. Photos camera anciennes.
4. Telechargements anciens.
5. Documents anciens.
6. Sons et enregistrements.

## Journaux locaux

Application locale :

`menage-numerique-ln-ia\applications\02-smartphone`

Script de preparation :

`menage-numerique-ln-ia\scripts\preparer-menage-smartphone-AMN47.ps1`

Checklist :

`menage-numerique-ln-ia\applications\02-smartphone\checklist-smartphone-AMN47.md`

## Execution du 2026-05-24

Le stockage interne est devenu visible sous le nom `Phone`.

Dossiers detectes a la racine du smartphone :

- `DCIM`
- `Download`
- `Documents`
- `Movies`
- `Music`
- `Pictures`
- `Recorders`
- `Telegram`
- `WhatsApp`
- `WhatsApp Business`
- `Android\media\com.whatsapp`
- dossiers personnels anciens : `PHOTO SAMEDI 27.11.2021`, `PHOTOS MARDI 16 NOV 2021`, `TIR FAMILY GS`, `Sami`, `Personal Branding`

Copies lancees vers D: :

- `DCIM`
- `Pictures`
- `Movies`
- `Music`
- `Recorders`
- `Documents`
- `Download`
- `WhatsApp`
- `WhatsApp Business`
- `Telegram`
- anciens albums et dossiers personnels

Bilan local observe sur D: :

`menage-numerique-ln-ia\applications\02-smartphone\journaux\bilan-D-AMN47.csv`

Total observe apres copies :

environ 3,98 Gio.

Point de vigilance :

le dossier `Android\media\com.whatsapp` est visible, mais ses sous-fichiers ne sont pas exposes par MTP dans cette session. Le gros nettoyage WhatsApp devra donc probablement se faire depuis le smartphone : WhatsApp > Parametres > Stockage et donnees > Gerer le stockage.

## Prochaine action sure

1. Ouvrir quelques fichiers dans `D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES\01-Photos\DCIM`.
2. Si les photos/videos sont lisibles, supprimer sur le smartphone les fichiers deja sauvegardes dans `DCIM\Camera`.
3. Vider la corbeille de la Galerie Samsung si elle existe.
4. Nettoyer WhatsApp depuis l'application, car le stockage MTP ne donne pas tous les medias.

## Controle du 2026-05-25

Apres suppression depuis le telephone, Windows/MTP ne montre plus `DCIM` a la racine de `Phone`.

Etat visible restant :

- `Pictures` : 9 elements directs.
- `Movies` : 3 elements directs.
- `Download` : 85 elements directs, dont 3 retrouves automatiquement sur D:.
- `Documents` : 2 elements directs.
- `WhatsApp` : 3 elements directs.
- `WhatsApp Business` : 3 elements directs.

Fichiers de suivi :

- `menage-numerique-ln-ia\applications\02-smartphone\journaux\etat-post-suppression-camera-AMN47.csv`
- `menage-numerique-ln-ia\applications\02-smartphone\manifestes\candidats-suppression-autres-AMN47.csv`

Decision prudente :

ne pas supprimer automatiquement `Pictures`, `Movies`, `Download` ou `Documents`, car l'interface MTP ne donne pas assez de garanties de correspondance avec la sauvegarde D: pour tous les elements.

## Suppression validee par l'utilisateur

Le 2026-05-25, l'utilisateur a confirme la suppression de `Pictures` dans le smartphone.

Action executee :

- cible : `Phone\Pictures`
- elements directs avant suppression : 9
- statut apres controle MTP : `absent_apres_suppression`
- archive D: non modifiee

Journal :

`menage-numerique-ln-ia\applications\02-smartphone\journaux\suppression-pictures-AMN47.csv`

Le 2026-05-25, l'utilisateur a confirme la suppression de `Movies` dans le smartphone.

Action executee :

- cible : `Phone\Movies`
- elements directs avant suppression : 3
- statut apres controle MTP : `absent_apres_suppression`
- archive D: non modifiee

Journal :

`menage-numerique-ln-ia\applications\02-smartphone\journaux\suppression-movies-AMN47.csv`

Le 2026-05-25, l'utilisateur a confirme la suppression de `Download` dans le smartphone.

Action executee :

- cible : `Phone\Download`
- elements directs avant suppression : 85
- statut apres controle MTP : `absent_apres_suppression`
- archive D: non modifiee
- note : la copie MTP de `Download` vers D: est restee incomplete avant suppression.

Journal :

`menage-numerique-ln-ia\applications\02-smartphone\journaux\suppression-download-AMN47.csv`

## Copie totale du reste visible

Le 2026-05-25, l'utilisateur a demande de copier tout le reste visible du telephone vers D: pour sortir du blocage de la Galerie.

Destination :

`D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES\00-COPIE-TOTALE-RESTE-PHONE-2026-05-25`

Elements racine visibles copies/lances :

46

Bilan observe sur D: :

- dossiers : 840
- fichiers : 1272
- taille : environ 1,85 Gio

Extensions principales observees :

- `.exo` : environ 0,901 Gio
- `.mp3` : environ 0,665 Gio
- `.png` : environ 0,080 Gio
- `.m4a` : environ 0,030 Gio

Journal :

`menage-numerique-ln-ia\applications\02-smartphone\journaux\copie-totale-reste-phone-AMN47.csv`

Script :

`menage-numerique-ln-ia\scripts\copier-reste-smartphone-AMN47.ps1`

## Vidage supplementaire du telephone

Le 2026-05-25, apres copie totale du reste visible sur D:, suppression par lots des dossiers non-systeme visibles dans `Phone`.

Dossiers traites notamment :

- anciens dossiers d'applications et dossiers vides ;
- `Write on PDF` ;
- `nle` ;
- `Telegram` ;
- `PHXBrowser` ;
- `PHX_Archive` ;
- `PHOTOS MARDI 16 NOV 2021` ;
- `SmartThings` ;
- `WhatsApp Business\Media` ;
- `WhatsApp Business\Backups` ;
- `WhatsApp Business\Databases`.

Journaux :

- `menage-numerique-ln-ia\applications\02-smartphone\journaux\suppression-lot-reste-AMN47.csv`
- `menage-numerique-ln-ia\applications\02-smartphone\journaux\suppression-lot-reste-2-AMN47.csv`
- `menage-numerique-ln-ia\applications\02-smartphone\journaux\suppression-lot-reste-3-AMN47.csv`
- `menage-numerique-ln-ia\applications\02-smartphone\journaux\suppression-whatsapp-business-contenu-AMN47.csv`

Etat final visible dans `Phone` :

- `Android` : conserve, dossier systeme/application.
- `data` : conserve, dossier systeme/application.
- `Huawei` : conserve, dossier constructeur.
- `huaweisystem` : conserve, dossier constructeur.
- `Samsung` : conserve, dossier constructeur.
- `WhatsApp Business` : visible mais vide.

Fichier de controle final :

`menage-numerique-ln-ia\applications\02-smartphone\journaux\etat-final-visible-phone-AMN47.csv`
