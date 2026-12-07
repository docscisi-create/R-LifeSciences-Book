# الفصل الثاني: الكائنات وأنواع البيانات والمتجهات
# العوامل (Factors)
# Ch02_P11

stage <- factor(c("larva", "adult", "pupa", "egg", "larva"),
                levels = c("egg", "larva", "pupa", "adult"))
stage
as.integer(stage)
