# الفصل التاسع: تحليل التباين والنماذج الخطية
# اختيار النماذج بمعيار AIC
# Ch09_P10

m_a <- lm(log(Ozone) ~ Temp, data = aq)
m_b <- lm(log(Ozone) ~ Temp + Wind, data = aq)
m_c <- lm(log(Ozone) ~ Temp + Wind + Solar.R, data = aq)
m_d <- lm(log(Ozone) ~ Temp * Wind + Solar.R, data = aq)
aic_tab <- AIC(m_a, m_b, m_c, m_d)
aic_tab$delta <- aic_tab$AIC - min(aic_tab$AIC)
aic_tab[order(aic_tab$AIC), ]
