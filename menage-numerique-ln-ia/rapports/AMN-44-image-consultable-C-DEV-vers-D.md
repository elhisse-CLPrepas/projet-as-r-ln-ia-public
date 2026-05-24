# AMN-44 - Image consultable de C:\DEV vers D:

Date : 2026-05-24

Objectif : creer une image consultable de `C:\DEV` sur D:, en excluant le workspace actif `C:\DEV\Projet-as-R-ln-ia`, avant toute liberation eventuelle de C:.

## Perimetre

Source :

`C:\DEV`

Destination :

`D:\ARCHIVE-C-LN-IA-2026\AMN-44-DEV-image-consultable`

Exclusion explicite :

`C:\DEV\Projet-as-R-ln-ia`

Raison de l'exclusion : dossier actif du projet AMN et de l'atelier en cours.

## Copie realisee

Commande logique :

```powershell
robocopy C:\DEV D:\ARCHIVE-C-LN-IA-2026\AMN-44-DEV-image-consultable /E /XD C:\DEV\Projet-as-R-ln-ia /R:1 /W:1 /XJ /FFT /DCOPY:DAT /COPY:DAT /NP
```

Code Robocopy : `1`

Interpretation : fichiers copies, pas d'erreur bloquante.

Journal :

`menage-numerique-ln-ia\rapports\robocopy-C-DEV-image-AMN44.log`

## Verification

| Zone | Fichiers | Octets | Taille approx. |
|---|---:|---:|---:|
| Source `C:\DEV` hors `Projet-as-R-ln-ia` | 38807 | 8401801869 | 7,825 Gio |
| Destination D: AMN-44 | 38807 | 8401801869 | 7,825 Gio |

Resultat : verification exacte.

## Contenu principal de l'image

| Dossier | Fichiers | Taille approx. |
|---|---:|---:|
| `CLPrepas` | 11898 | 6,484 Gio |
| `projects` | 18528 | 0,947 Gio |
| `mec-quantique` | 7804 | 0,280 Gio |
| `Archive-LN-IA-édition` | 233 | 0,106 Gio |
| `LN-IA-H2plus-recueil_git_backup` | 68 | 0,002 Gio |
| `Webinaires-PDF` | 1 | 0,001 Gio |
| `ctm-lacher-prise` | 19 | 0,001 Gio |
| autres petits dossiers DEV | 251 | < 0,001 Gio |

Manifeste :

`menage-numerique-ln-ia\rapports\manifeste-C-DEV-image-AMN44.csv`

## Image consultable

Un fichier de repere a ete cree dans la destination :

`D:\ARCHIVE-C-LN-IA-2026\AMN-44-DEV-image-consultable\_LIRE-MOI-AMN44.txt`

Le dossier sur D: peut etre ouvert directement dans l'explorateur Windows pour consultation.

## Situation disque apres copie

| Lecteur | Libre approx. |
|---|---:|
| C: | 125,58 Gio |
| D: | 148,83 Gio |

La copie ne libere pas encore C:. Elle securise le palier.

## Liberation possible apres validation

Gain potentiel si liberation de C: sur le meme perimetre :

environ 7,825 Gio.

Projection C: apres liberation :

environ 133,40 Gio libres.

## Recommandation

Prochaine etape proposee :

1. Conserver `C:\DEV\Projet-as-R-ln-ia`.
2. Liberer de C: uniquement les dossiers deja verifies dans l'image AMN-44.
3. Proceder par script controle, avec journal et verification post-liberation.

Validation explicite requise avant suppression sur C:.
