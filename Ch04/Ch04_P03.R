# الفصل الرابع: استيراد البيانات وتنظيفها
# تشخيص مشكلات البيانات
# Ch04_P03

table(fish$site)        # Upstream مكتوبة بطريقتين، إحداهما بمسافة زائدة
table(fish$species)     # اختلاف حالة الأحرف في Carassius
summary(fish$length_cm) # القيمة -99 رمز للقيمة المفقودة
sum(is.na(fish$weight_g))
class(fish$date)        # التاريخ قُرئ كنص
