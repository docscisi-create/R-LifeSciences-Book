# الفصل العاشر: النماذج الخطية المعممة (GLM)

[⬅ العودة إلى الفهرس](../README.md)

## Ch10_P01 — انحدار بواسون لبيانات الأعداد

📄 الشيفرة: [`Ch10_P01.R`](Ch10_P01.R)

```r
m_pois <- glm(count ~ spray, family = poisson, data = InsectSprays)
summary(m_pois)
```

<details><summary>الناتج نصاً</summary>

```
## 
## Call:
## glm(formula = count ~ spray, family = poisson, data = InsectSprays)
## 
## Coefficients:
##             Estimate Std. Error z value Pr(>|z|)    
## (Intercept)  2.67415    0.07581  35.274  < 2e-16 ***
## sprayB       0.05588    0.10574   0.528    0.597    
## sprayC      -1.94018    0.21389  -9.071  < 2e-16 ***
## sprayD      -1.08152    0.15065  -7.179 7.03e-13 ***
## sprayE      -1.42139    0.17192  -8.268  < 2e-16 ***
## sprayF       0.13926    0.10367   1.343    0.179    
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## 
## (Dispersion parameter for poisson family taken to be 1)
## 
##     Null deviance: 409.041  on 71  degrees of freedom
## Residual deviance:  98.329  on 66  degrees of freedom
## AIC: 376.59
## 
## Number of Fisher Scoring iterations: 5
```

</details>

![Ch10_P01](Ch10_P01.gif)

---

## Ch10_P02 — تفسير المعاملات

📄 الشيفرة: [`Ch10_P02.R`](Ch10_P02.R)

```r
round(exp(coef(m_pois)), 3)
```

<details><summary>الناتج نصاً</summary>

```
## (Intercept)      sprayB      sprayC      sprayD      sprayE      sprayF 
##      14.500       1.057       0.144       0.339       0.241       1.149
```

</details>

![Ch10_P02](Ch10_P02.gif)

---

## Ch10_P03 — كشف التشتت الزائد

📄 الشيفرة: [`Ch10_P03.R`](Ch10_P03.R)

```r
dispersion <- sum(residuals(m_pois, type = "pearson")^2) / df.residual(m_pois)
dispersion
```

<details><summary>الناتج نصاً</summary>

```
## [1] 1.507713
```

</details>

![Ch10_P03](Ch10_P03.gif)

---

## Ch10_P04 — نموذج ذي الحدين السالب

📄 الشيفرة: [`Ch10_P04.R`](Ch10_P04.R)

```r
library(MASS)
set.seed(7)
n <- 120
ticks <- data.frame(altitude = runif(n, 200, 1200))
ticks$count <- rnbinom(n, mu = exp(3 - 0.002 * ticks$altitude), size = 0.9)
 
m_p  <- glm(count ~ altitude, family = poisson, data = ticks)
m_nb <- glm.nb(count ~ altitude, data = ticks)
c(dispersion_poisson = sum(residuals(m_p, type = "pearson")^2) / df.residual(m_p))
AIC(m_p, m_nb)
summary(m_nb)$coefficients
```

<details><summary>الناتج نصاً</summary>

```
## dispersion_poisson 
##           7.420119
##      df       AIC
## m_p   2 1117.5111
## m_nb  3  658.5169
##                 Estimate   Std. Error  z value     Pr(>|z|)
## (Intercept)  3.225134818 0.2830944472 11.39243 4.560688e-30
## altitude    -0.002275977 0.0003857038 -5.90084 3.616547e-09
```

</details>

![Ch10_P04](Ch10_P04.gif)

---

## Ch10_P05 — الانحدار اللوجستي لبيانات الوجود والغياب

📄 الشيفرة: [`Ch10_P05.R`](Ch10_P05.R)

```r
set.seed(11)
ponds <- data.frame(elev  = runif(150, 0, 1500),
                    cover = runif(150, 0, 100))
lp <- -1 - 0.0025 * ponds$elev + 0.045 * ponds$cover
ponds$present <- rbinom(150, 1, plogis(lp))
table(ponds$present)
 
m_log <- glm(present ~ elev + cover, family = binomial, data = ponds)
summary(m_log)$coefficients
```

<details><summary>الناتج نصاً</summary>

```
## 
##  0  1 
## 85 65
##                 Estimate   Std. Error   z value     Pr(>|z|)
## (Intercept) -0.822900162 0.5133975958 -1.602852 1.089674e-01
## elev        -0.002686061 0.0006018462 -4.463035 8.080695e-06
## cover        0.044135282 0.0083058808  5.313739 1.073985e-07
```

</details>

![Ch10_P05](Ch10_P05.gif)

---

## Ch10_P06 — نسبة الأرجحية (Odds Ratio)

📄 الشيفرة: [`Ch10_P06.R`](Ch10_P06.R)

```r
b <- coef(m_log)
c(OR_per_100m_elev = unname(exp(100 * b["elev"])),
  OR_per_10pct_cover = unname(exp(10 * b["cover"])))
exp(confint.default(m_log))
```

<details><summary>الناتج نصاً</summary>

```
##   OR_per_100m_elev OR_per_10pct_cover 
##          0.7644443          1.5548092
##                 2.5 %    97.5 %
## (Intercept) 0.1605514 1.2012235
## elev        0.9961418 0.9984947
## cover       1.0282477 1.0622768
```

</details>

![Ch10_P06](Ch10_P06.gif)

---

## Ch10_P07 — رسم الاحتمالات المتوقعة

📄 الشيفرة: [`Ch10_P07.R`](Ch10_P07.R)

```r
library(ggplot2)
newd <- expand.grid(elev = seq(0, 1500, 25), cover = c(20, 80))
pr <- predict(m_log, newd, type = "link", se.fit = TRUE)
newd$fit <- plogis(pr$fit)
newd$lo  <- plogis(pr$fit - 1.96 * pr$se.fit)
newd$hi  <- plogis(pr$fit + 1.96 * pr$se.fit)
 
ggplot(newd, aes(elev, fit, colour = factor(cover), fill = factor(cover))) +
  geom_ribbon(aes(ymin = lo, ymax = hi), alpha = 0.2, colour = NA) +
  geom_line(linewidth = 1) +
  geom_rug(data = ponds, aes(elev, present), inherit.aes = FALSE, sides = "tb", alpha = 0.4) +
  labs(x = "Elevation (m)", y = "Probability of presence",
       colour = "Cover (%)", fill = "Cover (%)") +
  theme_bw()
```

![Ch10_P07](Ch10_P07.gif)

---

## Ch10_P08 — رسم الاحتمالات المتوقعة

📄 الشيفرة: [`Ch10_P08.R`](Ch10_P08.R)

```r
ملاحظة: حساب فترات الثقة على مقياس الربط ثم تحويلها بالدالة plogis() يضمن بقاءها بين 0 و1، وهو الأسلوب الصحيح بدلاً من حسابها مباشرة على مقياس الاحتمال.
```

![Ch10_P08](Ch10_P08.gif)

---

## Ch10_P09 — نمذجة النسب: تجربة إنبات

📄 الشيفرة: [`Ch10_P09.R`](Ch10_P09.R)

```r
germ <- data.frame(
  temp    = rep(c(10, 15, 20, 25, 30, 35), each = 3),
  sown    = 50,
  germinated = c(5, 8, 6, 18, 21, 16, 35, 38, 33, 42, 44, 40, 30, 27, 33, 9, 12, 7)
)
m_germ <- glm(cbind(germinated, sown - germinated) ~ temp + I(temp^2),
              family = binomial, data = germ)
summary(m_germ)$coefficients
b <- coef(m_germ)
optimum <- -b["temp"] / (2 * b["I(temp^2)"])
round(optimum, 1)
```

<details><summary>الناتج نصاً</summary>

```
##                Estimate  Std. Error   z value     Pr(>|z|)
## (Intercept) -9.78161143 0.748937475 -13.06065 5.525282e-39
## temp         0.93426203 0.068861592  13.56724 6.263287e-42
## I(temp^2)   -0.01981325 0.001460674 -13.56446 6.506067e-42
## temp 
## 23.6
```

</details>

![Ch10_P09](Ch10_P09.gif)

---

## Ch10_P10 — تقويم النموذج المعمم

📄 الشيفرة: [`Ch10_P10.R`](Ch10_P10.R)

```r
m_log0 <- glm(present ~ elev, family = binomial, data = ponds)
anova(m_log0, m_log, test = "Chisq")
```

<details><summary>الناتج نصاً</summary>

```
## Analysis of Deviance Table
## 
## Model 1: present ~ elev
## Model 2: present ~ elev + cover
##   Resid. Df Resid. Dev Df Deviance  Pr(>Chi)    
## 1       148     185.94                          
## 2       147     147.96  1   37.981 7.145e-10 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

</details>

![Ch10_P10](Ch10_P10.gif)

---
