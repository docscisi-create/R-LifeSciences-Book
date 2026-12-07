# الفصل العاشر: النماذج الخطية المعممة (GLM)
# الانحدار اللوجستي لبيانات الوجود والغياب
# Ch10_P05

set.seed(11)
ponds <- data.frame(elev  = runif(150, 0, 1500),
                    cover = runif(150, 0, 100))
lp <- -1 - 0.0025 * ponds$elev + 0.045 * ponds$cover
ponds$present <- rbinom(150, 1, plogis(lp))
table(ponds$present)
 
m_log <- glm(present ~ elev + cover, family = binomial, data = ponds)
summary(m_log)$coefficients
