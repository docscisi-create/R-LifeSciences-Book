# الفصل العاشر: النماذج الخطية المعممة (GLM)
# كشف التشتت الزائد
# Ch10_P03

dispersion <- sum(residuals(m_pois, type = "pearson")^2) / df.residual(m_pois)
dispersion
