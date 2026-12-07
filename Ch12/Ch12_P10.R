# الفصل الثاني عشر: قياس التنوع الحيوي
# التخلخل (Rarefaction)
# Ch12_P10

data(BCI)
bci10 <- BCI[1:10, ]
rowSums(bci10)                         # عدد الأشجار في كل قطعة
raremax <- min(rowSums(bci10))
round(rarefy(bci10, sample = raremax), 1)
rarecurve(bci10, step = 20, sample = raremax, col = "darkgreen",
          label = FALSE, xlab = "Number of trees", ylab = "Species")
