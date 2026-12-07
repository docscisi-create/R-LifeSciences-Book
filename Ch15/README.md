# الفصل الخامس عشر: البحث القابل للتكرار وكتابة التقارير

[⬅ العودة إلى الفهرس](../README.md)

## Ch15_P01 — هيكل المشروع المقترح

📄 الشيفرة: [`Ch15_P01.R`](Ch15_P01.R)

```r
my_thesis/
  my_thesis.Rproj      # ملف مشروع RStudio
  README.md            # وصف المشروع وطريقة تشغيله
  data/
    raw/               # البيانات الخام: لا تُعدَّل أبداً
    processed/         # البيانات بعد التنظيف
  R/
    01_clean.R         # تنظيف البيانات
    02_analysis.R      # النماذج الإحصائية
    03_figures.R       # الرسوم
    functions.R        # الدوال الخاصة
  output/
    figures/
    tables/
  report/
    thesis_results.qmd # التقرير الديناميكي
```

![Ch15_P01](Ch15_P01.gif)

---

## Ch15_P02 — العشوائية والبذرة

📄 الشيفرة: [`Ch15_P02.R`](Ch15_P02.R)

```r
set.seed(2025); sample(1:100, 5)
set.seed(2025); sample(1:100, 5)   # النتيجة نفسها تماماً
```

<details><summary>الناتج نصاً</summary>

```
## [1] 13 76 36 26 65
## [1] 13 76 36 26 65
```

</details>

![Ch15_P02](Ch15_P02.gif)

---

## Ch15_P03 — التقارير الديناميكية: R Markdown و Quarto

📄 الشيفرة: [`Ch15_P03.R`](Ch15_P03.R)

```r
---
title: "Results of the wetland bird survey"
author: "Researcher name"
format: docx
---
 
 
The mean richness was `r round(mean(site_year$richness), 1)` species per site.
 
The code chunk below fits the model and prints the table:
(R code chunk here)
```

<details><summary>الناتج نصاً</summary>

```
## Species richness
```

</details>

![Ch15_P03](Ch15_P03.gif)

---

## Ch15_P04 — استخراج النتائج في جداول مرتبة

📄 الشيفرة: [`Ch15_P04.R`](Ch15_P04.R)

```r
library(broom)
m <- lm(Petal.Width ~ Petal.Length + Species, data = iris)
tidy(m, conf.int = TRUE)
glance(m)[, c("r.squared", "adj.r.squared", "AIC", "nobs")]
```

<details><summary>الناتج نصاً</summary>

```
## # A tibble: 4 × 7
##   term          estimate std.error statistic  p.value conf.low conf.high
##   <chr>            <dbl>     <dbl>     <dbl>    <dbl>    <dbl>     <dbl>
## 1 (Intercept)    -0.0908    0.0564     -1.61 1.09e- 1   -0.202    0.0206
## 2 Petal.Length    0.230     0.0344      6.69 4.41e-10    0.162    0.298 
## 3 Speciesversi…   0.435     0.103       4.23 4.04e- 5    0.232    0.639 
## 4 Speciesvirgi…   0.838     0.145       5.76 4.71e- 8    0.550    1.12
## # A tibble: 1 × 4
##   r.squared adj.r.squared   AIC  nobs
##       <dbl>         <dbl> <dbl> <int>
## 1     0.946         0.944 -83.4   150
```

</details>

![Ch15_P04](Ch15_P04.gif)

---

## Ch15_P05 — استخراج النتائج في جداول مرتبة

📄 الشيفرة: [`Ch15_P05.R`](Ch15_P05.R)

```r
tab <- tidy(m, conf.int = TRUE)
tab$p.value <- format.pval(tab$p.value, digits = 2, eps = 0.001)
tab[, c("estimate", "std.error", "conf.low", "conf.high")] <-
  round(tab[, c("estimate", "std.error", "conf.low", "conf.high")], 3)
tab
write.csv(tab, "output/tables/table2_model.csv", row.names = FALSE)
```

<details><summary>الناتج نصاً</summary>

```
## # A tibble: 4 × 7
##   term           estimate std.error statistic p.value conf.low conf.high
##   <chr>             <dbl>     <dbl>     <dbl> <chr>      <dbl>     <dbl>
## 1 (Intercept)      -0.091     0.056     -1.61 0.11      -0.202     0.021
## 2 Petal.Length      0.23      0.034      6.69 <0.001     0.162     0.298
## 3 Speciesversic…    0.435     0.103      4.23 <0.001     0.232     0.639
## 4 Speciesvirgin…    0.838     0.145      5.76 <0.001     0.55      1.12
```

</details>

![Ch15_P05](Ch15_P05.gif)

---

## Ch15_P06 — توثيق بيئة العمل

📄 الشيفرة: [`Ch15_P06.R`](Ch15_P06.R)

```r
R.version.string
packageVersion("vegan")
packageVersion("lme4")
sessionInfo()            # تقرير كامل عن الجلسة والحزم
citation("vegan")        # طريقة الاستشهاد بالحزمة في المراجع
```

<details><summary>الناتج نصاً</summary>

```
## [1] "R version 4.3.3 (2024-02-29)"
## [1] '2.6.4'
## [1] '1.1.35.1'
```

</details>

![Ch15_P06](Ch15_P06.gif)

---

## Ch15_P07 — توثيق بيئة العمل

📄 الشيفرة: [`Ch15_P07.R`](Ch15_P07.R)

```r
renv::init()       # إنشاء بيئة معزولة للمشروع
renv::snapshot()   # حفظ إصدارات الحزم الحالية
renv::restore()    # استعادة الحزم على حاسوب آخر
```

![Ch15_P07](Ch15_P07.gif)

---
