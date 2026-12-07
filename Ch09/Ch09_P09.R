# الفصل التاسع: تحليل التباين والنماذج الخطية
# تحليل التغاير (ANCOVA)
# Ch09_P09

m_parallel <- lm(Petal.Length ~ Sepal.Length + Species, data = iris)
m_interact <- lm(Petal.Length ~ Sepal.Length * Species, data = iris)
anova(m_parallel, m_interact)
