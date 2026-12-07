# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي
# الارتباط
# Ch07_P08

cor(iris$Petal.Length, iris$Petal.Width)
cor.test(~ Petal.Length + Petal.Width, data = iris)
cor(iris[, 1:4])                      # مصفوفة الارتباط
cor(airquality$Ozone, airquality$Temp, use = "complete.obs", method = "spearman")
