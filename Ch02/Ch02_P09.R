# الفصل الثاني: الكائنات وأنواع البيانات والمتجهات
# القيم المفقودة NA
# Ch02_P09

leaf_area <- c(12.3, 15.1, NA, 14.8, 13.2, NA)
mean(leaf_area)                 # الناتج NA
mean(leaf_area, na.rm = TRUE)   # تجاهل القيم المفقودة
is.na(leaf_area)
sum(is.na(leaf_area))           # عدد القيم المفقودة
