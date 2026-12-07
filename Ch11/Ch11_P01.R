# الفصل الحادي عشر: النماذج الخطية المختلطة
# مثال 1: مربعات عينات داخل مواقع
# Ch11_P01

library(lme4)
library(lmerTest)   # تضيف قيم p للآثار الثابتة
set.seed(2024)
n_site <- 10; n_plot <- 8
site_eff <- rnorm(n_site, 0, 30)          # اختلاف حقيقي بين المواقع
grass <- data.frame(site = factor(rep(paste0("S", 1:n_site), each = n_plot)),
                    moisture = runif(n_site * n_plot, 10, 40))
grass$biomass <- 100 + 4 * grass$moisture + site_eff[grass$site] +
                 rnorm(nrow(grass), 0, 15)
head(grass)
