# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات
# تحليل الحساسية
# Ch14_P10

w <- Re(eigen(L)$vectors[, 1])
v <- Re(eigen(t(L))$vectors[, 1])
sens <- outer(v, w) / sum(v * w)
elas <- sens * L / lambda
round(elas, 3)
