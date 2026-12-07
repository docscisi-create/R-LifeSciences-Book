# الفصل الثالث: هياكل البيانات: المصفوفات والقوائم وإطارات البيانات
# إطارات البيانات (Data Frames)
# Ch03_P05

plants <- data.frame(
  id        = 1:6,
  treatment = factor(c("control", "control", "N", "N", "NP", "NP")),
  height_cm = c(21.4, 19.8, 27.5, 29.1, 33.0, 31.6),
  flowered  = c(FALSE, FALSE, TRUE, FALSE, TRUE, TRUE)
)
plants
