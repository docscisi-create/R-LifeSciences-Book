# الفصل التاسع: تحليل التباين والنماذج الخطية
# تحليل التباين الأحادي (One-way ANOVA)
# Ch09_P01

m_aov <- aov(weight ~ group, data = PlantGrowth)
summary(m_aov)
