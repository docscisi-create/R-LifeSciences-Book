# الفصل السادس: الرسوم البيانية
# مخطط الانتشار
# Ch06_P02

library(ggplot2)
ggplot(iris, aes(x = Sepal.Length, y = Petal.Length, colour = Species)) +
  geom_point(size = 2, alpha = 0.8) +
  geom_smooth(method = "lm", se = TRUE) +
  labs(x = "Sepal length (cm)", y = "Petal length (cm)", colour = "Species") +
  theme_bw()
