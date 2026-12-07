# الفصل الخامس: أساسيات البرمجة: الشروط والحلقات والدوال
# الدالة ifelse المتجهية
# Ch05_P02

soil_pH <- c(5.8, 7.0, 8.3, 6.9, 7.8, 6.2)
ifelse(soil_pH < 6.5, "Acidic", ifelse(soil_pH <= 7.5, "Neutral", "Alkaline"))
