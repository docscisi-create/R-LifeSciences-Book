# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي
# التنبؤ
# Ch07_P11

new_flowers <- data.frame(Petal.Length = c(2, 4, 6))
predict(m1, newdata = new_flowers, interval = "confidence")
