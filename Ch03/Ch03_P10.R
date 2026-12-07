# الفصل الثالث: هياكل البيانات: المصفوفات والقوائم وإطارات البيانات
# حساب ملخصات حسب المجموعات
# Ch03_P10

tapply(iris$Petal.Length, iris$Species, mean)
aggregate(weight ~ group, data = PlantGrowth, FUN = mean)
