# الفصل التاسع: تحليل التباين والنماذج الخطية
# تحليل التباين الثنائي والتجارب العاملية
# Ch09_P06

library(dplyr); library(ggplot2)
tg |>
  group_by(supp, dose) |>
  summarise(m = mean(len), se = sd(len) / sqrt(n()), .groups = "drop") |>
  ggplot(aes(dose, m, colour = supp, group = supp)) +
  geom_line(linewidth = 0.9) + geom_point(size = 2.5) +
  geom_errorbar(aes(ymin = m - se, ymax = m + se), width = 0.1) +
  labs(x = "Dose (mg/day)", y = "Mean tooth length", colour = "Supplement") +
  theme_bw()
