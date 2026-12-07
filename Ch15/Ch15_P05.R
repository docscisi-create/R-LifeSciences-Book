# الفصل الخامس عشر: البحث القابل للتكرار وكتابة التقارير
# استخراج النتائج في جداول مرتبة
# Ch15_P05

tab <- tidy(m, conf.int = TRUE)
tab$p.value <- format.pval(tab$p.value, digits = 2, eps = 0.001)
tab[, c("estimate", "std.error", "conf.low", "conf.high")] <-
  round(tab[, c("estimate", "std.error", "conf.low", "conf.high")], 3)
tab
write.csv(tab, "output/tables/table2_model.csv", row.names = FALSE)
