# الفصل التاسع: تحليل التباين والنماذج الخطية
# فحص الافتراضات
# Ch09_P04

shapiro.test(residuals(m_aov))                     # طبيعية البواقي
bartlett.test(weight ~ group, data = PlantGrowth)  # تجانس التباين
ملاحظة: إذا لم يتحقق تجانس التباين يمكن استخدام oneway.test(weight ~ group, data = PlantGrowth) وهو اختبار ويلش لتحليل التباين.
