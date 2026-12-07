# الفصل العاشر: النماذج الخطية المعممة (GLM)
# نسبة الأرجحية (Odds Ratio)
# Ch10_P06

b <- coef(m_log)
c(OR_per_100m_elev = unname(exp(100 * b["elev"])),
  OR_per_10pct_cover = unname(exp(10 * b["cover"])))
exp(confint.default(m_log))
