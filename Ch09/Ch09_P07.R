# الفصل التاسع: تحليل التباين والنماذج الخطية
# الانحدار الخطي المتعدد
# Ch09_P07

aq <- na.omit(airquality)
m_full <- lm(log(Ozone) ~ Temp + Wind + Solar.R, data = aq)
summary(m_full)
