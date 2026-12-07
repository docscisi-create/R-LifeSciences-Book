# الفصل الرابع: استيراد البيانات وتنظيفها
# معالجة المشكلات
# Ch04_P04

# 1) توحيد النصوص: حذف المسافات الزائدة وتوحيد حالة الأحرف
fish$site    <- tools::toTitleCase(trimws(tolower(fish$site)))
fish$species <- tools::toTitleCase(tolower(fish$species))
 
# 2) تحويل رموز القيم المفقودة إلى NA
fish$length_cm[fish$length_cm == -99] <- NA
 
# 3) تحويل التاريخ والنصوص الفئوية إلى أنواعها الصحيحة
fish$date    <- as.Date(fish$date)
fish$site    <- factor(fish$site, levels = c("Upstream", "Midstream", "Downstream"))
fish$species <- factor(fish$species)
 
str(fish)
table(fish$site, fish$species)
