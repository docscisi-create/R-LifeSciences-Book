# الفصل التاسع: تحليل التباين والنماذج الخطية
# تحليل التباين الثنائي والتجارب العاملية
# Ch09_P05

tg <- ToothGrowth
tg$dose <- factor(tg$dose)
m2 <- aov(len ~ supp * dose, data = tg)
summary(m2)
