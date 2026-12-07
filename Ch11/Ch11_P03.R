# الفصل الحادي عشر: النماذج الخطية المختلطة
# تفسير المخرجات
# Ch11_P03

vc <- as.data.frame(VarCorr(m_ri))
icc <- vc$vcov[1] / sum(vc$vcov)
round(icc, 2)
