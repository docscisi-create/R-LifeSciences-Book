# الفصل الحادي عشر: النماذج الخطية المختلطة
# المقارنة مع النموذج الخطي العادي
# Ch11_P04

m_lm <- lm(biomass ~ moisture, data = grass)
rbind(lm   = summary(m_lm)$coefficients["moisture", 1:2],
      lmer = summary(m_ri)$coefficients["moisture", 1:2])
