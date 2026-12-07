# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات
# تقدير المعالم من البيانات: الانحدار غير الخطي
# Ch14_P04

library(ggplot2)
pred <- data.frame(hour = seq(0, 30, 0.2))
pred$density <- predict(fit, newdata = pred)
ggplot(yeast, aes(hour, density)) +
  geom_point(size = 2.5) +
  geom_line(data = pred, colour = "steelblue", linewidth = 1) +
  geom_hline(yintercept = coef(fit)["K"], linetype = 3) +
  labs(x = "Time (h)", y = expression(Density~(10^6~cells~mL^-1))) +
  theme_bw()
