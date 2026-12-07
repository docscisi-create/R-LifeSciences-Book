# الفصل الحادي عشر: النماذج الخطية المختلطة
# مثال 2: القياسات المتكررة لنمو الكتاكيت
# Ch11_P05

library(ggplot2)
ggplot(ChickWeight, aes(Time, weight, group = Chick, colour = Diet)) +
  geom_line(alpha = 0.6) +
  facet_wrap(~ Diet, nrow = 1, labeller = label_both) +
  labs(x = "Days", y = "Weight (g)") +
  theme_bw() + theme(legend.position = "none")
