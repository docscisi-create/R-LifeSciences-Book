# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي
# البدائل اللامعلمية
# Ch07_P06

wilcox.test(weight ~ group, data = pg2, exact = FALSE)   # بديل t المستقل
kruskal.test(weight ~ group, data = PlantGrowth)         # بديل ANOVA الأحادي
