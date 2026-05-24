# AMN-45 - Liberation controlee de C:\DEV apres image verifiee

Date : 2026-05-24

Objectif : liberer le palier `C:\DEV` deja copie et verifie dans l'image consultable AMN-44 sur D:, en conservant le workspace actif.

## Base de securisation

Image consultable :

`D:\ARCHIVE-C-LN-IA-2026\AMN-44-DEV-image-consultable`

Workspace conserve :

`C:\DEV\Projet-as-R-ln-ia`

Rapport source :

`menage-numerique-ln-ia\rapports\AMN-44-image-consultable-C-DEV-vers-D.md`

## Verification avant liberation

Tous les dossiers cibles ont ete verifies dossier par dossier avant suppression :

| Dossier | Taille approx. | Statut |
|---|---:|---|
| `C:\DEV\CLPrepas` | 6,484 Gio | supprime apres verification |
| `C:\DEV\projects` | 0,947 Gio | supprime apres verification |
| `C:\DEV\mec-quantique` | 0,280 Gio | supprime apres verification |
| `C:\DEV\ctm-lacher-prise` | 0,001 Gio | supprime apres verification |
| `C:\DEV\LN-IA-H2plus-recueil_git_backup` | 0,002 Gio | supprime apres verification |
| petits dossiers DEV | < 0,001 Gio | supprimes apres verification |

Fichiers `.zip` racine de `C:\DEV` :

| Fichier | Statut |
|---|---|
| `ctm-ia-2026-clprepas-v1.zip` | supprime apres verification |
| `ctm-ia-2026-clprepas.zip` | supprime apres verification |
| `ctm-lacher-prise-pack.zip` | supprime apres verification |
| `ctm-notre-chemin-19-fevrier (2).zip` | supprime apres verification |
| `linding-pages-easy-v2.zip` | supprime apres verification |

Journaux :

`menage-numerique-ln-ia\rapports\journal-liberation-C-DEV-image-AMN45.csv`

`menage-numerique-ln-ia\rapports\journal-liberation-C-DEV-racine-AMN45.csv`

## Etat final de C:\DEV

Apres liberation, `C:\DEV` contient :

| Element | Statut | Taille |
|---|---|---:|
| `C:\DEV\Projet-as-R-ln-ia` | conserve, workspace actif | 0,221 Gio |
| `C:\DEV\Archive-LN-IA-édition` | dossier vide verrouille par un processus | 0 Gio |

Le dossier `C:\DEV\Archive-LN-IA-édition` n'a plus aucun fichier. Sa suppression a ete tentee mais Windows indique qu'il est utilise par un autre processus. Il peut etre supprime plus tard apres fermeture de l'application qui le verrouille ou apres redemarrage.

Verification post-liberation :

`menage-numerique-ln-ia\rapports\verification-post-liberation-C-DEV-AMN45.csv`

## Situation disque

| Moment | C: libre approx. | D: libre approx. |
|---|---:|---:|
| Avant AMN-45 | 125,58 Gio | 148,83 Gio |
| Apres AMN-45 | 133,52 Gio | 148,83 Gio |

Gain C: observe :

environ 7,94 Gio.

## Projection objectif 150 Gio

Objectif : 150 Gio libres sur C:

Etat actuel : 133,52 Gio libres.

Reste a gagner : environ 16,48 Gio.

## Conclusion

AMN-45 est valide : le palier `C:\DEV` a ete libere de C: apres copie et verification sur D:.

Le workspace actif `C:\DEV\Projet-as-R-ln-ia` est conserve.

Prochain levier a etudier : dossiers anciens du Bureau et Telechargements, puis doublons filtres AMN-43.
