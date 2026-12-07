# الفصل الثاني عشر: قياس التنوع الحيوي
# تنوع بيتا لويتاكر
# Ch12_P12

gamma_div <- ncol(dune[, colSums(dune) > 0])
beta_w <- gamma_div / mean(S)
c(gamma = gamma_div, mean_alpha = mean(S), beta_whittaker = round(beta_w, 2))
