# AMN-13 - Strategie OneDrive sans risque cloud

Projet : Projet-As-R  
Module : AMN - Etape zero  
Date : 2026-05-24

## Contexte utilisateur

OneDrive Personal n est plus un espace de travail actif.

Il correspond surtout a une periode ancienne, avant mars 2024, lorsque l utilisateur etait directeur pedagogique.

Aujourd hui, l interet principal de OneDrive est la connexion cloud.

## Audit rapide

Source :

`C:\Users\Utilisateur\OneDrive`

| Periode | Fichiers | Volume |
|---|---:|---:|
| Avant mars 2024 | 3776 | 3,43 Gio |
| Depuis mars 2024 | 314 | 0,41 Gio |
| Total | 4090 | 3,85 Gio |

Lecture :

La majorite du contenu OneDrive est historique.

## Sous-dossiers principaux

| Dossier | Fichiers | Volume |
|---|---:|---:|
| `OneDrive\Bureau` | 2075 | 1,97 Gio |
| `OneDrive\Documents` | 1969 | 1,72 Gio |
| `OneDrive\Images` | 28 | 0,01 Gio |

## Etat AMN-12

Une archive partielle existe deja sur :

`E:\ARCHIVE-LN-IA-2026\09-onedrive-personal`

Resultat partiel :

- 3440 fichiers copies avec taille conforme ;
- 3,19 Gio archives sur `E:`;
- 647 fichiers non copies ;
- 0 suppression locale.

## Risque principal

Ne pas utiliser une suppression classique sur OneDrive.

Raison :

Une suppression locale peut etre synchronisee et supprimer aussi les fichiers dans le cloud.

## Strategie recommandee

Utiliser l option OneDrive :

`Liberer de l espace`

Cette action retire la copie locale et garde le fichier dans le cloud.

Elle est preferable a :

- `Supprimer`;
- `Remove-Item`;
- vider le dossier OneDrive manuellement ;
- deplacer brutalement le dossier OneDrive.

## Plan prudent

1. Verifier que OneDrive est connecte.
2. Ouvrir le dossier `C:\Users\Utilisateur\OneDrive`.
3. Clic droit sur les gros sous-dossiers anciens.
4. Choisir `Liberer de l espace`.
5. Ne pas choisir `Supprimer`.
6. Controler l espace libre de `C:`.

## Cibles prioritaires

Priorite 1 :

`C:\Users\Utilisateur\OneDrive\Bureau`

Priorite 2 :

`C:\Users\Utilisateur\OneDrive\Documents`

## Interdits AMN

- Ne pas supprimer le dossier OneDrive.
- Ne pas utiliser une suppression recursive.
- Ne pas vider OneDrive depuis l explorateur.
- Ne pas supprimer depuis le site web OneDrive.
- Ne pas lancer de liberation locale sans comprendre l icone OneDrive.

## Conclusion

OneDrive peut aider a liberer environ 3 a 4 Gio localement, mais la bonne methode n est pas la suppression.

La bonne methode est :

`Liberer de l espace`

AMN conserve donc OneDrive en mode cloud et evite toute action destructive.
