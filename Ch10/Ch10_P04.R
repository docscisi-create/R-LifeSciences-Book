# الفصل العاشر: النماذج الخطية المعممة (GLM)
# نموذج ذي الحدين السالب
# Ch10_P04

library(MASS)
set.seed(7)
n <- 120
ticks <- data.frame(altitude = runif(n, 200, 1200))
ticks$count <- rnbinom(n, mu = exp(3 - 0.002 * ticks$altitude), size = 0.9)
 
m_p  <- glm(count ~ altitude, family = poisson, data = ticks)
m_nb <- glm.nb(count ~ altitude, data = ticks)
c(dispersion_poisson = sum(residuals(m_p, type = "pearson")^2) / df.residual(m_p))
AIC(m_p, m_nb)
summary(m_nb)$coefficients
