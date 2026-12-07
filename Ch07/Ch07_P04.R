# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي
# اختبار t لعينتين مستقلتين
# Ch07_P04

pg2 <- droplevels(subset(PlantGrowth, group %in% c("ctrl", "trt2")))
t.test(weight ~ group, data = pg2)
