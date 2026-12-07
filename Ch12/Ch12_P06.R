# الفصل الثاني عشر: قياس التنوع الحيوي
# مقارنة التنوع بين أنواع الإدارة
# Ch12_P06

library(ggplot2); library(tidyr)
alpha |>
  pivot_longer(c(S, H), names_to = "index", values_to = "value") |>
  ggplot(aes(Management, value, fill = Management)) +
  geom_boxplot(alpha = 0.6) + geom_jitter(width = 0.1) +
  facet_wrap(~ index, scales = "free_y",
             labeller = as_labeller(c(S = "Species richness", H = "Shannon H'"))) +
  theme_bw() + theme(legend.position = "none")
