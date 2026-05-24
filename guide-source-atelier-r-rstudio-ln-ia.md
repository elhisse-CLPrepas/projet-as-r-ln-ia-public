# Guide source - Atelier LN-IA sur R / RStudio

**Comprendre ce que R peut faire, pourquoi il est utile et comment le prendre en main**  
Prof. Abderrahman El Hisse - Projet-As-R / LAB-NUMERIQUE-IA  
Version de cadrage - 23 mai 2026

## 1. Synthese executive

R est un langage et un environnement de calcul scientifique centre sur les statistiques, les donnees, les graphiques et la publication reproductible. Il complete Python. Il ne le remplace pas.

Points cles :

- R sert a nettoyer, analyser, modeliser et visualiser des donnees.
- RStudio sert d atelier de travail pour ecrire, tester, organiser et documenter le code R.
- Quarto permet de transformer analyses et code en rapports, supports, pages web, PDF ou documents Word.
- Shiny permet de creer des tableaux de bord et mini-applications interactives a partir de R.
- L atelier LN-IA doit former une competence productive : comprendre, pratiquer, documenter, versionner, publier.

## 2. Pourquoi un atelier R/RStudio dans LN-IA ?

Le LAB-NUMERIQUE-IA ne doit pas seulement apprendre des outils. Il doit creer des environnements de production. R/RStudio peut devenir un petit laboratoire scientifique personnel pour les donnees, les statistiques et les modeles.

| Besoin LN-IA | Reponse possible avec R |
|---|---|
| Recherche scientifique | Tests statistiques, modeles, graphiques, rapports reproductibles. |
| Pedagogie CPGE | Analyse de resultats, progression, correlations, indicateurs de suivi. |
| Coaching et formation | Analyse de questionnaires, satisfaction, evolution des profils. |
| Edition numerique | Rapports Quarto avec texte, code, figures et tableaux. |
| Publication web | Pages HTML, tableaux de bord et applications Shiny. |
| Culture IA | Preparation de donnees propres pour modelisation et interpretation. |

## 3. Ce que R sait faire

1. Importer des donnees.
2. Nettoyer des donnees.
3. Faire des statistiques descriptives.
4. Faire des tests statistiques.
5. Construire des modeles.
6. Visualiser les donnees.
7. Produire des rapports reproductibles.
8. Creer des applications interactives.
9. Servir l enseignement scientifique.
10. Structurer un projet reproductible.

## 4. R par rapport a Python

Python est le moteur polyvalent. R est le laboratoire statistique. Quarto devient le pont editorial entre calcul, texte, figures et publication.

## 5. Architecture conseillee

```text
Projet-As-R/
├─ 01-docs/
├─ 02-data/
│  ├─ raw/
│  └─ clean/
├─ 03-scripts/
├─ 04-notebooks/
├─ 05-outputs/
│  ├─ figures/
│  └─ tables/
├─ 06-reports/
├─ 07-shiny/
└─ README.md
```

## 6. Consignes de travail

- Toujours creer un projet dedie avant d ecrire du code.
- Ne jamais modifier les donnees brutes.
- Nommer les fichiers avec un prefixe numerique.
- Ajouter un commentaire en tete de chaque script.
- Executer le code par petits blocs.
- Distinguer calcul, visualisation et interpretation.
- Exporter les graphiques et tableaux.
- Documenter les erreurs.
- Garder un journal d apprentissage.
- Installer peu de packages au debut.

## 7. Dix mini-projets

1. Lire un fichier CSV de resultats d eleves.
2. Calculer moyenne, mediane et ecart-type.
3. Comparer deux groupes pedagogiques.
4. Tracer une courbe tension-intensite.
5. Ajuster une droite experimentale.
6. Modeliser une decroissance exponentielle.
7. Analyser un questionnaire de satisfaction.
8. Generer un rapport Quarto.
9. Construire un tableau de bord Shiny simple.
10. Publier un livrable dans une archive LN-IA.

## 8. Prompt maitre

> Tu es mon assistant pedagogique pour le projet Projet-As-R. Aide-moi a apprendre R et RStudio en produisant des livrables simples. Je suis debutant en R mais je comprends Python. Donne-moi des explications courtes, des scripts minimaux, des erreurs frequentes, des exercices progressifs et une interpretation scientifique des resultats. Ne saute aucune etape. Travaille avec une structure LN-IA : objectif, donnees, code, resultat, interpretation, documentation, prochaine action.

## 9. Sources officielles

- The R Project for Statistical Computing : https://www.r-project.org/
- RStudio IDE par Posit : https://posit.co/products/open-source/rstudio/
- Quarto : https://quarto.org/
- Shiny : https://shiny.posit.co/
- CRAN Windows : https://cran.r-project.org/bin/windows/base/
