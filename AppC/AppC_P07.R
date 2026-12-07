# الملحق (ج): حلول مختارة للتمارين
# الفصل التاسع، التمرين 1
# AppC_P07

m_raw  <- aov(count ~ spray, data = InsectSprays)
m_sqrt <- aov(sqrt(count) ~ spray, data = InsectSprays)
bartlett.test(count ~ spray, data = InsectSprays)$p.value
bartlett.test(sqrt(count) ~ spray, data = InsectSprays)$p.value
summary(m_sqrt)
