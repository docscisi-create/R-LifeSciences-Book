# الفصل التاسع: تحليل التباين والنماذج الخطية
# حجم الأثر
# Ch09_P03

ss <- summary(m_aov)[[1]][["Sum Sq"]]
eta_sq <- ss[1] / sum(ss)
round(eta_sq, 3)
