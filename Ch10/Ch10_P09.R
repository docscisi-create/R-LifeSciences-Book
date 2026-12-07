# الفصل العاشر: النماذج الخطية المعممة (GLM)
# نمذجة النسب: تجربة إنبات
# Ch10_P09

germ <- data.frame(
  temp    = rep(c(10, 15, 20, 25, 30, 35), each = 3),
  sown    = 50,
  germinated = c(5, 8, 6, 18, 21, 16, 35, 38, 33, 42, 44, 40, 30, 27, 33, 9, 12, 7)
)
m_germ <- glm(cbind(germinated, sown - germinated) ~ temp + I(temp^2),
              family = binomial, data = germ)
summary(m_germ)$coefficients
b <- coef(m_germ)
optimum <- -b["temp"] / (2 * b["I(temp^2)"])
round(optimum, 1)
