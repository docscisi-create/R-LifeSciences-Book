# الفصل الثامن: معالجة البيانات البيئية بحزم tidyverse
# مثال تطبيقي: مسح الطيور المائية
# Ch08_P01

library(dplyr)
library(tidyr)
library(ggplot2)
 
set.seed(42)
birds_wide <- expand_grid(site = paste0("M", 1:6), year = 2022:2024) |>
  mutate(Coot     = rpois(n(), 40),
         Heron    = rpois(n(), 8),
         Pelican  = rpois(n(), 3),
         Kingfish = rpois(n(), 5),
         Teal     = rpois(n(), 25))
head(birds_wide)
