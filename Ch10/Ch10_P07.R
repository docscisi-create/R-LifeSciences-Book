# الفصل العاشر: النماذج الخطية المعممة (GLM)
# رسم الاحتمالات المتوقعة
# Ch10_P07

library(ggplot2)
newd <- expand.grid(elev = seq(0, 1500, 25), cover = c(20, 80))
pr <- predict(m_log, newd, type = "link", se.fit = TRUE)
newd$fit <- plogis(pr$fit)
newd$lo  <- plogis(pr$fit - 1.96 * pr$se.fit)
newd$hi  <- plogis(pr$fit + 1.96 * pr$se.fit)
 
ggplot(newd, aes(elev, fit, colour = factor(cover), fill = factor(cover))) +
  geom_ribbon(aes(ymin = lo, ymax = hi), alpha = 0.2, colour = NA) +
  geom_line(linewidth = 1) +
  geom_rug(data = ponds, aes(elev, present), inherit.aes = FALSE, sides = "tb", alpha = 0.4) +
  labs(x = "Elevation (m)", y = "Probability of presence",
       colour = "Cover (%)", fill = "Cover (%)") +
  theme_bw()
