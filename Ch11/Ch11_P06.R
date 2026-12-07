# الفصل الحادي عشر: النماذج الخطية المختلطة
# مثال 2: القياسات المتكررة لنمو الكتاكيت
# Ch11_P06

cw <- ChickWeight
cw$Chick <- factor(cw$Chick, ordered = FALSE)
m_rs <- lmer(weight ~ Time * Diet + (Time | Chick), data = cw)
summary(m_rs)$coefficients
