# الفصل الرابع: استيراد البيانات وتنظيفها
# التعامل مع الصفوف الناقصة
# Ch04_P05

complete.cases(fish)
fish_complete <- na.omit(fish)
nrow(fish); nrow(fish_complete)
