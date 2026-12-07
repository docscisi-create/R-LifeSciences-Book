# الفصل العاشر: النماذج الخطية المعممة (GLM)
# تقويم النموذج المعمم
# Ch10_P10

m_log0 <- glm(present ~ elev, family = binomial, data = ponds)
anova(m_log0, m_log, test = "Chisq")
