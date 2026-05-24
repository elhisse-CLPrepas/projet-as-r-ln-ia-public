# Projet-As-R - installation minimale de packages
# Objectif : ajouter les packages requis pour rendre un rapport Quarto HTML.

lib <- file.path(Sys.getenv("USERPROFILE"), "Documents", "R", "win-library", "4.6")
dir.create(lib, recursive = TRUE, showWarnings = FALSE)
.libPaths(c(lib, .libPaths()))

packages <- c("knitr", "rmarkdown")
install.packages(packages, lib = lib, repos = "https://cloud.r-project.org")

cat("Bibliotheque utilisateur R :", lib, "\n")
cat("Packages demandes :", paste(packages, collapse = ", "), "\n")
