# الفصل الثالث: هياكل البيانات: المصفوفات والقوائم وإطارات البيانات
# المصفوفات (Matrices)
# Ch03_P01

abund <- matrix(c(12, 0, 5, 3,
                   8, 2, 0, 7,
                   0, 15, 4, 1),
                nrow = 3, byrow = TRUE)
rownames(abund) <- c("Site1", "Site2", "Site3")
colnames(abund) <- c("Sp_A", "Sp_B", "Sp_C", "Sp_D")
abund
dim(abund)
