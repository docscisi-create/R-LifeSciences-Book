# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية
# التحليل العنقودي الهرمي
# Ch13_P10

groups <- cutree(hc, k = 4)
table(cluster = groups, Management = dune.env$Management)
