# الملحق (ج): حلول مختارة للتمارين
# الفصل السابع، التمرين 2
# AppC_P06

germination <- matrix(c(45, 15, 28, 32), nrow = 2, byrow = TRUE,
                      dimnames = list(c("Light", "Dark"), c("Germinated", "Not")))
chisq.test(germination)
