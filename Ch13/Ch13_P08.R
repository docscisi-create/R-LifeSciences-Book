# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية
# التدريج المقيد: RDA و CCA
# Ch13_P08

dune_hel <- decostand(dune, method = "hellinger")
rda_m <- rda(dune_hel ~ A1 + Moisture + Management, data = dune.env)
rda_m
RsquareAdj(rda_m)
anova(rda_m, by = "terms", permutations = 999)
plot(rda_m, scaling = 2, type = "n")
points(rda_m, display = "sites", pch = 19,
       col = as.integer(dune.env$Management), scaling = 2)
text(rda_m, display = "species", cex = 0.6, col = "grey40", scaling = 2)
text(rda_m, display = "bp", col = "firebrick", cex = 0.9, scaling = 2)
legend("topleft", legend = levels(dune.env$Management), pch = 19,
       col = 1:4, bty = "n", cex = 0.8)
