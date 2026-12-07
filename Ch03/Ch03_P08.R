# الفصل الثالث: هياكل البيانات: المصفوفات والقوائم وإطارات البيانات
# إضافة أعمدة جديدة
# Ch03_P08

plants$height_m <- plants$height_cm / 100
plants$tall <- plants$height_cm > mean(plants$height_cm)
head(plants, 3)
