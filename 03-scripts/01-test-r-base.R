# Projet-As-R - test minimal R base
# Objectif : verifier que R execute un calcul, exporte un tableau et produit une figure.

notes <- data.frame(
  eleve = c("A", "B", "C", "D", "E"),
  note = c(12, 14, 16, 10, 15)
)

moyenne <- mean(notes$note)
ecart_type <- sd(notes$note)

dir.create("05-outputs/tables", recursive = TRUE, showWarnings = FALSE)
dir.create("05-outputs/figures", recursive = TRUE, showWarnings = FALSE)

write.csv(notes, "05-outputs/tables/01-notes-test.csv", row.names = FALSE)

png("05-outputs/figures/01-notes-test.png", width = 900, height = 600)
barplot(
  notes$note,
  names.arg = notes$eleve,
  col = "#2F80ED",
  ylim = c(0, 20),
  main = "Test R - notes d un groupe",
  xlab = "Eleves",
  ylab = "Note"
)
abline(h = moyenne, col = "#D7263D", lwd = 3)
legend(
  "topright",
  legend = paste("Moyenne =", round(moyenne, 2)),
  col = "#D7263D",
  lwd = 3,
  bty = "n"
)
dev.off()

cat("Test R valide\n")
cat("Moyenne :", moyenne, "\n")
cat("Ecart-type :", round(ecart_type, 2), "\n")
