# الفصل التاسع: تحليل التباين والنماذج الخطية

[⬅ العودة إلى الفهرس](../README.md)

## Ch09_P01 — تحليل التباين الأحادي (One-way ANOVA)

📄 الشيفرة: [`Ch09_P01.R`](Ch09_P01.R)

```r
m_aov <- aov(weight ~ group, data = PlantGrowth)
summary(m_aov)
```

<details><summary>الناتج نصاً</summary>

```
##             Df Sum Sq Mean Sq F value Pr(>F)  
## group        2  3.766  1.8832   4.846 0.0159 *
## Residuals   27 10.492  0.3886                 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

</details>

![Ch09_P01](Ch09_P01.gif)

---

## Ch09_P02 — المقارنات المتعددة: اختبار توكي

📄 الشيفرة: [`Ch09_P02.R`](Ch09_P02.R)

```r
TukeyHSD(m_aov)
```

<details><summary>الناتج نصاً</summary>

```
##   Tukey multiple comparisons of means
##     95% family-wise confidence level
## 
## Fit: aov(formula = weight ~ group, data = PlantGrowth)
## 
## $group
##             diff        lwr       upr     p adj
## trt1-ctrl -0.371 -1.0622161 0.3202161 0.3908711
## trt2-ctrl  0.494 -0.1972161 1.1852161 0.1979960
## trt2-trt1  0.865  0.1737839 1.5562161 0.0120064
```

</details>

![Ch09_P02](Ch09_P02.gif)

---

## Ch09_P03 — حجم الأثر

📄 الشيفرة: [`Ch09_P03.R`](Ch09_P03.R)

```r
ss <- summary(m_aov)[[1]][["Sum Sq"]]
eta_sq <- ss[1] / sum(ss)
round(eta_sq, 3)
```

<details><summary>الناتج نصاً</summary>

```
## [1] 0.264
```

</details>

![Ch09_P03](Ch09_P03.gif)

---

## Ch09_P04 — فحص الافتراضات

📄 الشيفرة: [`Ch09_P04.R`](Ch09_P04.R)

```r
shapiro.test(residuals(m_aov))                     # طبيعية البواقي
bartlett.test(weight ~ group, data = PlantGrowth)  # تجانس التباين
ملاحظة: إذا لم يتحقق تجانس التباين يمكن استخدام oneway.test(weight ~ group, data = PlantGrowth) وهو اختبار ويلش لتحليل التباين.
```

<details><summary>الناتج نصاً</summary>

```
## 
##     Shapiro-Wilk normality test
## 
## data:  residuals(m_aov)
## W = 0.96607, p-value = 0.4379
## 
##     Bartlett test of homogeneity of variances
## 
## data:  weight by group
## Bartlett's K-squared = 2.8786, df = 2, p-value = 0.2371
```

</details>

![Ch09_P04](Ch09_P04.gif)

---

## Ch09_P05 — تحليل التباين الثنائي والتجارب العاملية

📄 الشيفرة: [`Ch09_P05.R`](Ch09_P05.R)

```r
tg <- ToothGrowth
tg$dose <- factor(tg$dose)
m2 <- aov(len ~ supp * dose, data = tg)
summary(m2)
```

<details><summary>الناتج نصاً</summary>

```
##             Df Sum Sq Mean Sq F value   Pr(>F)    
## supp         1  205.4   205.4  15.572 0.000231 ***
## dose         2 2426.4  1213.2  92.000  < 2e-16 ***
## supp:dose    2  108.3    54.2   4.107 0.021860 *  
## Residuals   54  712.1    13.2                     
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

</details>

![Ch09_P05](Ch09_P05.gif)

---

## Ch09_P06 — تحليل التباين الثنائي والتجارب العاملية

📄 الشيفرة: [`Ch09_P06.R`](Ch09_P06.R)

```r
library(dplyr); library(ggplot2)
tg |>
  group_by(supp, dose) |>
  summarise(m = mean(len), se = sd(len) / sqrt(n()), .groups = "drop") |>
  ggplot(aes(dose, m, colour = supp, group = supp)) +
  geom_line(linewidth = 0.9) + geom_point(size = 2.5) +
  geom_errorbar(aes(ymin = m - se, ymax = m + se), width = 0.1) +
  labs(x = "Dose (mg/day)", y = "Mean tooth length", colour = "Supplement") +
  theme_bw()
```

![Ch09_P06](Ch09_P06.gif)

---

## Ch09_P07 — الانحدار الخطي المتعدد

📄 الشيفرة: [`Ch09_P07.R`](Ch09_P07.R)

```r
aq <- na.omit(airquality)
m_full <- lm(log(Ozone) ~ Temp + Wind + Solar.R, data = aq)
summary(m_full)
```

<details><summary>الناتج نصاً</summary>

```
## 
## Call:
## lm(formula = log(Ozone) ~ Temp + Wind + Solar.R, data = aq)
## 
## Residuals:
##      Min       1Q   Median       3Q      Max 
## -2.06193 -0.29970 -0.00231  0.30756  1.23578 
## 
## Coefficients:
##               Estimate Std. Error t value Pr(>|t|)    
## (Intercept) -0.2621323  0.5535669  -0.474 0.636798    
## Temp         0.0491711  0.0060875   8.077 1.07e-12 ***
## Wind        -0.0615625  0.0157130  -3.918 0.000158 ***
## Solar.R      0.0025152  0.0005567   4.518 1.62e-05 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## Residual standard error: 0.5086 on 107 degrees of freedom
## Multiple R-squared:  0.6644,    Adjusted R-squared:  0.655 
## F-statistic: 70.62 on 3 and 107 DF,  p-value: < 2.2e-16
```

</details>

![Ch09_P07](Ch09_P07.gif)

---

## Ch09_P08 — الانحدار الخطي المتعدد

📄 الشيفرة: [`Ch09_P08.R`](Ch09_P08.R)

```r
round(100 * (exp(coef(m_full)[-1]) - 1), 1)   # النسبة المئوية للتغير
confint(m_full)
```

<details><summary>الناتج نصاً</summary>

```
##    Temp    Wind Solar.R 
##     5.0    -6.0     0.3
##                    2.5 %      97.5 %
## (Intercept) -1.359514052  0.83524943
## Temp         0.037103361  0.06123889
## Wind        -0.092711591 -0.03041335
## Solar.R      0.001411525  0.00361883
```

</details>

![Ch09_P08](Ch09_P08.gif)

---

## Ch09_P09 — تحليل التغاير (ANCOVA)

📄 الشيفرة: [`Ch09_P09.R`](Ch09_P09.R)

```r
m_parallel <- lm(Petal.Length ~ Sepal.Length + Species, data = iris)
m_interact <- lm(Petal.Length ~ Sepal.Length * Species, data = iris)
anova(m_parallel, m_interact)
```

<details><summary>الناتج نصاً</summary>

```
## Analysis of Variance Table
## 
## Model 1: Petal.Length ~ Sepal.Length + Species
## Model 2: Petal.Length ~ Sepal.Length * Species
##   Res.Df     RSS Df Sum of Sq      F    Pr(>F)    
## 1    146 11.6571                                  
## 2    144  9.8179  2    1.8393 13.489 4.272e-06 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

</details>

![Ch09_P09](Ch09_P09.gif)

---

## Ch09_P10 — اختيار النماذج بمعيار AIC

📄 الشيفرة: [`Ch09_P10.R`](Ch09_P10.R)

```r
m_a <- lm(log(Ozone) ~ Temp, data = aq)
m_b <- lm(log(Ozone) ~ Temp + Wind, data = aq)
m_c <- lm(log(Ozone) ~ Temp + Wind + Solar.R, data = aq)
m_d <- lm(log(Ozone) ~ Temp * Wind + Solar.R, data = aq)
aic_tab <- AIC(m_a, m_b, m_c, m_d)
aic_tab$delta <- aic_tab$AIC - min(aic_tab$AIC)
aic_tab[order(aic_tab$AIC), ]
```

<details><summary>الناتج نصاً</summary>

```
##     df      AIC     delta
## m_d  6 167.9341  0.000000
## m_c  5 170.8251  2.890986
## m_b  4 188.2038 20.269714
## m_a  3 198.2116 30.277497
```

</details>

![Ch09_P10](Ch09_P10.gif)

---
