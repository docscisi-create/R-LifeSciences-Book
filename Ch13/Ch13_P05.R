# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية
# رسم NMDS بحزمة ggplot2
# Ch13_P05

library(ggplot2)
data(dune.env)
scores_sites <- as.data.frame(scores(nmds, display = "sites"))
scores_sites$Management <- dune.env$Management
 
# الرطوبة والسماد عوامل مرتبة، فنحوّلها إلى أرقام لتظهر كمتجهات
env_num <- data.frame(A1 = dune.env$A1,
                      Moisture = as.numeric(as.character(dune.env$Moisture)),
                      Manure = as.numeric(as.character(dune.env$Manure)))
set.seed(1)
ef <- envfit(nmds, env_num, permutations = 999)
vec <- as.data.frame(scores(ef, display = "vectors")) * ordiArrowMul(ef)
vec$var <- rownames(vec)
 
ggplot(scores_sites, aes(NMDS1, NMDS2)) +
  stat_ellipse(aes(colour = Management), linetype = 2) +
  geom_point(aes(colour = Management), size = 3) +
  geom_segment(data = vec, aes(x = 0, y = 0, xend = NMDS1, yend = NMDS2),
               arrow = arrow(length = unit(0.2, "cm")), colour = "grey30") +
  geom_text(data = vec, aes(NMDS1 * 1.1, NMDS2 * 1.1, label = var), size = 3.5) +
  annotate("text", x = Inf, y = -Inf, hjust = 1.1, vjust = -0.6,
           label = paste("Stress =", round(nmds$stress, 3))) +
  coord_equal() + theme_bw()
