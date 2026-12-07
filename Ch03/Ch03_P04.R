# الفصل الثالث: هياكل البيانات: المصفوفات والقوائم وإطارات البيانات
# القوائم (Lists)
# Ch03_P04

specimen <- list(
  species = "Apis mellifera",
  wing_mm = c(9.1, 9.3, 8.9),
  collected = TRUE,
  location = c(lat = 33.31, lon = 44.36)
)
str(specimen)
specimen$species
specimen[["wing_mm"]]
mean(specimen$wing_mm)
ملاحظة: الفرق بين [ ] و[[ ]] في القوائم: القوس المفرد يعيد قائمة فرعية، أما المزدوج أو العلامة $ فيعيدان العنصر نفسه.
