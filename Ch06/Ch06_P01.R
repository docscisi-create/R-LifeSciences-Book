# الفصل السادس: الرسوم البيانية
# الرسوم الأساسية في R
# Ch06_P01

par(mfrow = c(2, 2), mar = c(4, 4, 2, 1))   # تقسيم نافذة الرسم إلى 4 أجزاء
hist(iris$Petal.Length, col = "lightblue", main = "Histogram",
     xlab = "Petal length (cm)")
boxplot(Petal.Length ~ Species, data = iris, col = c("#E69F00", "#56B4E9", "#009E73"),
        main = "Boxplot", ylab = "Petal length (cm)")
plot(Petal.Length ~ Sepal.Length, data = iris, col = as.integer(Species), pch = 19,
     main = "Scatter plot", xlab = "Sepal length", ylab = "Petal length")
barplot(table(InsectSprays$spray), col = "grey70", main = "Bar plot",
        xlab = "Spray")
