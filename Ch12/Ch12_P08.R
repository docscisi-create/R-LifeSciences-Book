# الفصل الثاني عشر: قياس التنوع الحيوي
# منحنيات تراكم الأنواع
# Ch12_P08

acc <- specaccum(dune, method = "random", permutations = 200)
plot(acc, ci.type = "polygon", ci.col = "lightblue", lwd = 2,
     xlab = "Number of sites", ylab = "Cumulative species")
