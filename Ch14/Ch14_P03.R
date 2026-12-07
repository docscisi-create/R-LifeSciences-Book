# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات
# تقدير المعالم من البيانات: الانحدار غير الخطي
# Ch14_P03

fit <- nls(density ~ K / (1 + ((K - N0) / N0) * exp(-r * hour)),
           data = yeast, start = list(K = 65, N0 = 1, r = 0.3))
summary(fit)$coefficients
round(confint.default(fit), 3)
