# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية
# تحليل المكونات الرئيسة (PCA)
# Ch13_P01

library(vegan)
data(varechem); data(varespec)
pca <- prcomp(varechem, scale. = TRUE)   # التقييس ضروري لاختلاف الوحدات
summary(pca)$importance[, 1:4]
