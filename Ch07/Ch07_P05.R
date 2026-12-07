# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي
# اختبار t للعينات المزدوجة
# Ch07_P05

sleep_wide <- data.frame(drug1 = sleep$extra[sleep$group == 1],
                         drug2 = sleep$extra[sleep$group == 2])
t.test(sleep_wide$drug2, sleep_wide$drug1, paired = TRUE)
