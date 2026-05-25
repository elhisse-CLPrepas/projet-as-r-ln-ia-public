# Application 02 - Menage smartphone AMN-47

Date : 2026-05-24

Objectif : vider le smartphone GrandSUCCES a plus de 50 % en copiant d'abord les fichiers vers D:, puis en supprimant du telephone uniquement apres controle humain.

## Destination reservee sur D:

Racine :

`D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES`

Structure :

- `01-Photos`
- `02-Videos`
- `03-Sons`
- `04-Documents`
- `05-WhatsApp`
- `06-A-trier`
- `99-Journaux`

## Regles de securite

1. Ne jamais supprimer directement depuis un script.
2. Copier d'abord vers D:.
3. Verifier que les fichiers sont visibles et ouvrables sur D:.
4. Supprimer ensuite depuis le smartphone, a la main, dossier par dossier.
5. Garder les vieux documents dans `04-Documents\Anciens-a-verifier` ou `06-A-trier` si le doute existe.

## Ordre de tri recommande

1. `DCIM\Camera` vers `01-Photos` et `02-Videos`.
2. `Pictures`, `Movies`, `Download` vers les dossiers correspondants.
3. `WhatsApp\Media` vers `05-WhatsApp`.
4. `Documents`, `Download`, `Bluetooth`, `Telegram`, `Messenger` vers `04-Documents` ou `06-A-trier`.
5. Les gros fichiers video en premier, car ce sont eux qui liberent le plus vite de l'espace.

## Mode operatoire manuel fiable

Windows gere les telephones Android en MTP : ils n'apparaissent pas toujours comme un vrai disque avec lettre `E:` ou `F:`. Le transfert manuel par Explorateur Windows est donc le plus fiable.

1. Debloquer le smartphone.
2. Sur le smartphone, choisir `Transfert de fichiers / Android Auto` ou `MTP`.
3. Dans l'Explorateur Windows, ouvrir `Ce PC > GrandSUCCES`.
4. Ouvrir `Stockage interne`.
5. Copier les dossiers sources vers `D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES`.
6. Apres copie, verifier les tailles et ouvrir quelques fichiers.
7. Supprimer du telephone seulement les fichiers verifies.

## Objectif 50 %

Priorite pour atteindre rapidement plus de 50 % de liberation :

- videos de `DCIM\Camera`;
- videos WhatsApp recues/envoyees;
- dossiers `Download` anciens;
- fichiers volumineux dans applications de messagerie;
- doublons evidents deja sauvegardes.

## Etat de controle du 2026-05-25

Copie de secours realisee sur D: :

`D:\ARCHIVE-SMARTPHONE-LN-IA-2026\GrandSUCCES`

Bilan local observe :

- archive principale : environ 5,82 Gio / 6,25 Go ;
- copie totale du reste visible : 840 dossiers, 1272 fichiers, environ 1,85 Gio ;
- dossiers personnels visibles supprimes progressivement depuis le telephone ;
- dossiers systeme ou constructeur conserves : `Android`, `data`, `Huawei`, `huaweisystem`, `Samsung`.

Point restant non mesurable par Windows :

le pourcentage exact de liberation du smartphone doit etre verifie directement sur le telephone dans `Parametres > Stockage`, car le mode MTP ne transmet pas correctement la taille totale et l'espace libre a Windows.
