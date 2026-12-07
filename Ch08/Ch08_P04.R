# الفصل الثامن: معالجة البيانات البيئية بحزم tidyverse
# من الصيغة الطويلة إلى العريضة
# Ch08_P04

comm <- birds_long |>
  filter(year == 2024) |>
  select(-year) |>
  pivot_wider(names_from = species, values_from = count)
comm
