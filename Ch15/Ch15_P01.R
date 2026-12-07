# الفصل الخامس عشر: البحث القابل للتكرار وكتابة التقارير
# هيكل المشروع المقترح
# Ch15_P01

my_thesis/
  my_thesis.Rproj      # ملف مشروع RStudio
  README.md            # وصف المشروع وطريقة تشغيله
  data/
    raw/               # البيانات الخام: لا تُعدَّل أبداً
    processed/         # البيانات بعد التنظيف
  R/
    01_clean.R         # تنظيف البيانات
    02_analysis.R      # النماذج الإحصائية
    03_figures.R       # الرسوم
    functions.R        # الدوال الخاصة
  output/
    figures/
    tables/
  report/
    thesis_results.qmd # التقرير الديناميكي
