# الفصل العاشر: النماذج الخطية المعممة (GLM)
# انحدار بواسون لبيانات الأعداد
# Ch10_P01

m_pois <- glm(count ~ spray, family = poisson, data = InsectSprays)
summary(m_pois)
