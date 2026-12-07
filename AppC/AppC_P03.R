# الملحق (ج): حلول مختارة للتمارين
# الفصل الثالث، التمرينان 2 و4
# AppC_P03

nrow(subset(iris, Species == "virginica" & Petal.Length > 6))
aggregate(weight ~ Diet, data = subset(ChickWeight, Time == 21), FUN = mean)
