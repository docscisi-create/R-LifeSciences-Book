# الفصل الثامن: معالجة البيانات البيئية بحزم tidyverse
# من الصيغة العريضة إلى الطويلة
# Ch08_P03

birds_long <- birds_wide |>
  pivot_longer(cols = Coot:Teal, names_to = "species", values_to = "count")
birds_long
