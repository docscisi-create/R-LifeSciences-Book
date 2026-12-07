# الفصل الثالث: هياكل البيانات: المصفوفات والقوائم وإطارات البيانات
# الوصول إلى الأعمدة والصفوف
# Ch03_P07

plants$height_cm
plants[plants$treatment == "NP", ]
plants[plants$height_cm > 25, c("id", "height_cm")]
subset(plants, flowered == TRUE, select = c(id, treatment))
