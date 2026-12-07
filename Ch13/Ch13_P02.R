# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية
# التحميلات (Loadings)
# Ch13_P02

round(pca$rotation[, 1:2], 2)
biplot(pca, cex = c(0.7, 0.8), col = c("grey40", "firebrick"),
       xlab = "PC1", ylab = "PC2")
