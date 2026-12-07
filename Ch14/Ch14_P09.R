# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات
# معدل النمو والبنية العمرية المستقرة
# Ch14_P09

e <- eigen(L)
lambda <- Re(e$values[1])
stable <- Re(e$vectors[, 1]); stable <- stable / sum(stable)
round(lambda, 3)
round(stable, 3)
