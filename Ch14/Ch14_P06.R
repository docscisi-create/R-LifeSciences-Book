# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات
# نقطة التوازن
# Ch14_P06

pars <- c(a = 0.5, b = 0.05, c = 0.4, m = 0.3)
c(H_star = unname(pars["m"] / (pars["c"] * pars["b"])),
  P_star = unname(pars["a"] / pars["b"]))
