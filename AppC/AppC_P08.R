# الملحق (ج): حلول مختارة للتمارين
# الفصل العاشر، التمرينان 1 و2
# AppC_P08

library(MASS)
mp  <- glm(breaks ~ wool * tension, family = poisson, data = warpbreaks)
sum(residuals(mp, type = "pearson")^2) / df.residual(mp)   # تشتت زائد واضح
mnb <- glm.nb(breaks ~ wool * tension, data = warpbreaks)
AIC(mp, mnb)
