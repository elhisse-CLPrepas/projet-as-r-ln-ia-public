# Controle de publication - Projet-As-R LN-IA

Date : 2026-05-24

## Objectif

Preparer une page publique factuelle pour GitHub Pages, sans exposer inutilement les journaux bruts de nettoyage numerique.

## Synthese du controle

Le depot contient deux familles de contenus :

- contenus publics souhaitables : finalite du projet, journal d apprentissage, fiches d etape, scripts R minimaux, premier rapport Quarto ;
- contenus internes a surveiller : CSV de nettoyage, journaux de liberation, manifestes de fichiers, chemins locaux et rapports AMN detailles.

## Decision de publication

Publier une page de synthese dans `docs/index.html`.

Cette page :

- resume les faits verifies ;
- mentionne les versions installees ;
- cite les livrables importants ;
- liste les points a revoir ;
- evite de recopier les chemins personnels detailles et les journaux bruts.

## Points valides

- R 4.6.0 installe et teste.
- RStudio 2026.04.0+526 installe.
- Quarto 1.9.37 installe et rendu HTML valide.
- Premier script R execute.
- Premier rapport Quarto HTML genere.
- Commit GitHub precedent pousse : `42b3d00`.

## Points a revoir avant de rendre tout le depot largement public

1. Revoir les CSV et rapports AMN qui contiennent des chemins locaux.
2. Decider si les journaux de nettoyage doivent rester dans le depot public ou etre archives hors publication.
3. Ajouter une licence.
4. Ajouter une note de prudence pour les scripts PowerShell de nettoyage.
5. Corriger les caracteres mal encodes dans certains documents historiques.
6. Configurer GitHub Pages depuis `main` / `docs` si ce n est pas deja fait.

## Recommandation

La page `docs/index.html` est publiable.

Le depot complet demande une revue de confidentialite supplementaire avant un partage public large.
