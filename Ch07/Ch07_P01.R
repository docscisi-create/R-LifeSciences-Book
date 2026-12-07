# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي
# الإحصاء الوصفي
# Ch07_P01

w <- PlantGrowth$weight
c(mean = mean(w), median = median(w), sd = sd(w), IQR = IQR(w))
quantile(w, c(0.25, 0.5, 0.75))
