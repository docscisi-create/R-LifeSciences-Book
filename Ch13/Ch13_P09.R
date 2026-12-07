# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية
# التحليل العنقودي الهرمي
# Ch13_P09

hc <- hclust(vegdist(dune, "bray"), method = "ward.D2")
plot(hc, labels = paste(rownames(dune), dune.env$Management),
     main = "", xlab = "", sub = "", ylab = "Height", cex = 0.8)
rect.hclust(hc, k = 4, border = "firebrick")
