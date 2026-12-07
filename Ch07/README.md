# الفصل السابع: مبادئ الإحصاء الوصفي والاستدلالي

[⬅ العودة إلى الفهرس](../README.md)

## Ch07_P01 — الإحصاء الوصفي

📄 الشيفرة: [`Ch07_P01.R`](Ch07_P01.R)

```r
w <- PlantGrowth$weight
c(mean = mean(w), median = median(w), sd = sd(w), IQR = IQR(w))
quantile(w, c(0.25, 0.5, 0.75))
```

<details><summary>الناتج نصاً</summary>

```
##      mean    median        sd       IQR 
## 5.0730000 5.1550000 0.7011918 0.9800000
##   25%   50%   75% 
## 4.550 5.155 5.530
```

</details>

![Ch07_P01](Ch07_P01.gif)

---

## Ch07_P02 — اختبار التوزيع الطبيعي

📄 الشيفرة: [`Ch07_P02.R`](Ch07_P02.R)

```r
ctrl <- PlantGrowth$weight[PlantGrowth$group == "ctrl"]
qqnorm(ctrl, pch = 19); qqline(ctrl, col = "red")
```

![Ch07_P02](Ch07_P02.gif)

---

## Ch07_P03 — اختبار التوزيع الطبيعي

📄 الشيفرة: [`Ch07_P03.R`](Ch07_P03.R)

```r
shapiro.test(ctrl)
```

<details><summary>الناتج نصاً</summary>

```
## 
##     Shapiro-Wilk normality test
## 
## data:  ctrl
## W = 0.95668, p-value = 0.7475
```

</details>

![Ch07_P03](Ch07_P03.gif)

---

## Ch07_P04 — اختبار t لعينتين مستقلتين

📄 الشيفرة: [`Ch07_P04.R`](Ch07_P04.R)

```r
pg2 <- droplevels(subset(PlantGrowth, group %in% c("ctrl", "trt2")))
t.test(weight ~ group, data = pg2)
```

<details><summary>الناتج نصاً</summary>

```
## 
##     Welch Two Sample t-test
## 
## data:  weight by group
## t = -2.134, df = 16.786, p-value = 0.0479
## alternative hypothesis: true difference in means between group ctrl and group trt2 is not equal to 0
## 95 percent confidence interval:
##  -0.98287213 -0.00512787
## sample estimates:
## mean in group ctrl mean in group trt2 
##              5.032              5.526
```

</details>

![Ch07_P04](Ch07_P04.gif)

---

## Ch07_P05 — اختبار t للعينات المزدوجة

📄 الشيفرة: [`Ch07_P05.R`](Ch07_P05.R)

```r
sleep_wide <- data.frame(drug1 = sleep$extra[sleep$group == 1],
                         drug2 = sleep$extra[sleep$group == 2])
t.test(sleep_wide$drug2, sleep_wide$drug1, paired = TRUE)
```

<details><summary>الناتج نصاً</summary>

```
## 
##     Paired t-test
## 
## data:  sleep_wide$drug2 and sleep_wide$drug1
## t = 4.0621, df = 9, p-value = 0.002833
## alternative hypothesis: true mean difference is not equal to 0
## 95 percent confidence interval:
##  0.7001142 2.4598858
## sample estimates:
## mean difference 
##            1.58
```

</details>

![Ch07_P05](Ch07_P05.gif)

---

## Ch07_P06 — البدائل اللامعلمية

📄 الشيفرة: [`Ch07_P06.R`](Ch07_P06.R)

```r
wilcox.test(weight ~ group, data = pg2, exact = FALSE)   # بديل t المستقل
kruskal.test(weight ~ group, data = PlantGrowth)         # بديل ANOVA الأحادي
```

<details><summary>الناتج نصاً</summary>

```
## 
##     Wilcoxon rank sum test with continuity correction
## 
## data:  weight by group
## W = 25, p-value = 0.06402
## alternative hypothesis: true location shift is not equal to 0
## 
##     Kruskal-Wallis rank sum test
## 
## data:  weight by group
## Kruskal-Wallis chi-squared = 7.9882, df = 2, p-value = 0.01842
```

</details>

![Ch07_P06](Ch07_P06.gif)

---

## Ch07_P07 — اختبار كاي تربيع للاستقلال

📄 الشيفرة: [`Ch07_P07.R`](Ch07_P07.R)

```r
snails <- matrix(c(34, 16,
                   18, 32,
                   12, 38), nrow = 3, byrow = TRUE,
                 dimnames = list(Habitat = c("Pond", "Stream", "Marsh"),
                                 Snail = c("Present", "Absent")))
snails
chisq.test(snails)
```

<details><summary>الناتج نصاً</summary>

```
##         Snail
## Habitat  Present Absent
##   Pond        34     16
##   Stream      18     32
##   Marsh       12     38
## 
##     Pearson's Chi-squared test
## 
## data:  snails
## X-squared = 21.148, df = 2, p-value = 2.557e-05
```

</details>

![Ch07_P07](Ch07_P07.gif)

---

## Ch07_P08 — الارتباط

📄 الشيفرة: [`Ch07_P08.R`](Ch07_P08.R)

```r
cor(iris$Petal.Length, iris$Petal.Width)
cor.test(~ Petal.Length + Petal.Width, data = iris)
cor(iris[, 1:4])                      # مصفوفة الارتباط
cor(airquality$Ozone, airquality$Temp, use = "complete.obs", method = "spearman")
```

<details><summary>الناتج نصاً</summary>

```
## [1] 0.9628654
## 
##     Pearson's product-moment correlation
## 
## data:  Petal.Length and Petal.Width
## t = 43.387, df = 148, p-value < 2.2e-16
## alternative hypothesis: true correlation is not equal to 0
## 95 percent confidence interval:
##  0.9490525 0.9729853
## sample estimates:
##       cor 
## 0.9628654
##              Sepal.Length Sepal.Width Petal.Length Petal.Width
## Sepal.Length    1.0000000  -0.1175698    0.8717538   0.8179411
## Sepal.Width    -0.1175698   1.0000000   -0.4284401  -0.3661259
## Petal.Length    0.8717538  -0.4284401    1.0000000   0.9628654
## Petal.Width     0.8179411  -0.3661259    0.9628654   1.0000000
## [1] 0.774043
```

</details>

![Ch07_P08](Ch07_P08.gif)

---

## Ch07_P09 — الانحدار الخطي البسيط

📄 الشيفرة: [`Ch07_P09.R`](Ch07_P09.R)

```r
m1 <- lm(Petal.Width ~ Petal.Length, data = iris)
summary(m1)
```

<details><summary>الناتج نصاً</summary>

```
## 
## Call:
## lm(formula = Petal.Width ~ Petal.Length, data = iris)
## 
## Residuals:
##      Min       1Q   Median       3Q      Max 
## -0.56515 -0.12358 -0.01898  0.13288  0.64272 
## 
## Coefficients:
##               Estimate Std. Error t value Pr(>|t|)    
## (Intercept)  -0.363076   0.039762  -9.131  4.7e-16 ***
## Petal.Length  0.415755   0.009582  43.387  < 2e-16 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Residual standard error: 0.2065 on 148 degrees of freedom
## Multiple R-squared:  0.9271,    Adjusted R-squared:  0.9266 
## F-statistic:  1882 on 1 and 148 DF,  p-value: < 2.2e-16
```

</details>

![Ch07_P09](Ch07_P09.gif)

---

## Ch07_P10 — فحص افتراضات النموذج

📄 الشيفرة: [`Ch07_P10.R`](Ch07_P10.R)

```r
par(mfrow = c(2, 2), mar = c(4, 4, 2, 1))
plot(m1)
```

![Ch07_P10](Ch07_P10.gif)

---

## Ch07_P11 — التنبؤ

📄 الشيفرة: [`Ch07_P11.R`](Ch07_P11.R)

```r
new_flowers <- data.frame(Petal.Length = c(2, 4, 6))
predict(m1, newdata = new_flowers, interval = "confidence")
```

<details><summary>الناتج نصاً</summary>

```
##         fit       lwr       upr
## 1 0.4684353 0.4213379 0.5155327
## 2 1.2999461 1.2663163 1.3335760
## 3 2.1314570 2.0774906 2.1854233
```

</details>

![Ch07_P11](Ch07_P11.gif)

---
