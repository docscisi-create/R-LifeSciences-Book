# الفصل الحادي عشر: النماذج الخطية المختلطة
# نموذج التقاطع العشوائي
# Ch11_P02

m_ri <- lmer(biomass ~ moisture + (1 | site), data = grass)
summary(m_ri)
