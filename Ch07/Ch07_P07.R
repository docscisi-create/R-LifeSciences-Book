# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي
# اختبار كاي تربيع للاستقلال
# Ch07_P07

snails <- matrix(c(34, 16,
                   18, 32,
                   12, 38), nrow = 3, byrow = TRUE,
                 dimnames = list(Habitat = c("Pond", "Stream", "Marsh"),
                                 Snail = c("Present", "Absent")))
snails
chisq.test(snails)
