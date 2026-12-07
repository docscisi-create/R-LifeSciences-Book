# الملحق (ج): حلول مختارة للتمارين
# الفصل الرابع، التمرين 3
# AppC_P04

library(dplyr)
airquality |>
  group_by(Month) |>
  summarise(mean_ozone = mean(Ozone, na.rm = TRUE)) |>
  arrange(desc(mean_ozone))
