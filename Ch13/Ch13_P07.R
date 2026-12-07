# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية
# اختبار الفروق: PERMANOVA
# Ch13_P07

set.seed(123)
adonis2(dune ~ Management, data = dune.env, method = "bray", permutations = 999)
