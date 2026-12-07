# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات
# الإسقاط عبر الزمن
# Ch14_P08

n0 <- c(100, 40, 20, 10)
years <- 15
Nmat <- matrix(NA, nrow = 4, ncol = years + 1)
Nmat[, 1] <- n0
for (t in 1:years) Nmat[, t + 1] <- L %*% Nmat[, t]
round(colSums(Nmat)[c(1, 2, 6, 11, 16)])
