# الفصل الخامس عشر: البحث القابل للتكرار وكتابة التقارير
# استخراج النتائج في جداول مرتبة
# Ch15_P04

library(broom)
m <- lm(Petal.Width ~ Petal.Length + Species, data = iris)
tidy(m, conf.int = TRUE)
glance(m)[, c("r.squared", "adj.r.squared", "AIC", "nobs")]
