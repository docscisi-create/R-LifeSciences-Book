# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي
# اختبار التوزيع الطبيعي
# Ch07_P02

ctrl <- PlantGrowth$weight[PlantGrowth$group == "ctrl"]
qqnorm(ctrl, pch = 19); qqline(ctrl, col = "red")
