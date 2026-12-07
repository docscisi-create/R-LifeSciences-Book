# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية
# التدريج متعدد الأبعاد غير القياسي (NMDS)
# Ch13_P04

set.seed(1)
nmds <- metaMDS(dune, distance = "bray", k = 2, trymax = 50, trace = FALSE)
nmds$stress
