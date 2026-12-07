# الفصل الثاني: الكائنات وأنواع البيانات والمتجهات

[⬅ العودة إلى الفهرس](../README.md)

## Ch02_P01 — أنواع البيانات الأساسية

📄 الشيفرة: [`Ch02_P01.R`](Ch02_P01.R)

```r
height  <- 23.5
eggs    <- 12L
species <- "Quercus robur"
present <- TRUE
class(height); class(eggs); class(species); class(present)
```

<details><summary>الناتج نصاً</summary>

```
## [1] "numeric"
## [1] "integer"
## [1] "character"
## [1] "logical"
```

</details>

![Ch02_P01](Ch02_P01.gif)

---

## Ch02_P02 — المتجهات (Vectors)

📄 الشيفرة: [`Ch02_P02.R`](Ch02_P02.R)

```r
# أطوال عشر نباتات قمح بالسنتيمتر
wheat_height <- c(42.1, 38.7, 45.3, 40.0, 39.8, 44.6, 41.2, 37.9, 43.5, 46.0)
wheat_height
length(wheat_height)
```

<details><summary>الناتج نصاً</summary>

```
##  [1] 42.1 38.7 45.3 40.0 39.8 44.6 41.2 37.9 43.5 46.0
## [1] 10
```

</details>

![Ch02_P02](Ch02_P02.gif)

---

## Ch02_P03 — طرق أخرى لإنشاء المتجهات

📄 الشيفرة: [`Ch02_P03.R`](Ch02_P03.R)

```r
1:10                                   # تسلسل أعداد صحيحة
seq(0, 100, by = 25)                   # تسلسل بخطوة محددة
seq(1, 2, length.out = 5)              # تسلسل بطول محدد
rep("control", times = 3)              # تكرار قيمة
rep(c("A", "B"), each = 2)             # تكرار كل عنصر
```

<details><summary>الناتج نصاً</summary>

```
##  [1]  1  2  3  4  5  6  7  8  9 10
## [1]   0  25  50  75 100
## [1] 1.00 1.25 1.50 1.75 2.00
## [1] "control" "control" "control"
## [1] "A" "A" "B" "B"
```

</details>

![Ch02_P03](Ch02_P03.gif)

---

## Ch02_P04 — العمليات على المتجهات

📄 الشيفرة: [`Ch02_P04.R`](Ch02_P04.R)

```r
wheat_height / 100            # التحويل إلى أمتار
wheat_height - mean(wheat_height)  # الانحراف عن المتوسط
```

<details><summary>الناتج نصاً</summary>

```
##  [1] 0.421 0.387 0.453 0.400 0.398 0.446 0.412 0.379 0.435 0.460
##  [1]  0.19 -3.21  3.39 -1.91 -2.11  2.69 -0.71 -4.01  1.59  4.09
```

</details>

![Ch02_P04](Ch02_P04.gif)

---

## Ch02_P05 — العمليات على المتجهات

📄 الشيفرة: [`Ch02_P05.R`](Ch02_P05.R)

```r
mean(wheat_height)
median(wheat_height)
sd(wheat_height)
range(wheat_height)
summary(wheat_height)
```

<details><summary>الناتج نصاً</summary>

```
## [1] 41.91
## [1] 41.65
## [1] 2.848177
## [1] 37.9 46.0
##    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
##   37.90   39.85   41.65   41.91   44.33   46.00
```

</details>

![Ch02_P05](Ch02_P05.gif)

---

## Ch02_P06 — الفهرسة (Indexing)

📄 الشيفرة: [`Ch02_P06.R`](Ch02_P06.R)

```r
wheat_height[1]          # العنصر الأول
wheat_height[c(2, 5)]    # العنصر الثاني والخامس
wheat_height[-1]         # كل العناصر ما عدا الأول
wheat_height[3:5]        # من الثالث إلى الخامس
```

<details><summary>الناتج نصاً</summary>

```
## [1] 42.1
## [1] 38.7 39.8
## [1] 38.7 45.3 40.0 39.8 44.6 41.2 37.9 43.5 46.0
## [1] 45.3 40.0 39.8
```

</details>

![Ch02_P06](Ch02_P06.gif)

---

## Ch02_P07 — الفهرسة المنطقية

📄 الشيفرة: [`Ch02_P07.R`](Ch02_P07.R)

```r
wheat_height > 42               # متجه منطقي
wheat_height[wheat_height > 42] # النباتات التي يزيد طولها على 42 سم
sum(wheat_height > 42)          # عددها
which(wheat_height > 42)        # مواقعها
```

<details><summary>الناتج نصاً</summary>

```
##  [1]  TRUE FALSE  TRUE FALSE FALSE  TRUE FALSE FALSE  TRUE  TRUE
## [1] 42.1 45.3 44.6 43.5 46.0
## [1] 5
## [1]  1  3  6  9 10
```

</details>

![Ch02_P07](Ch02_P07.gif)

---

## Ch02_P08 — العوامل المنطقية والمقارنة

📄 الشيفرة: [`Ch02_P08.R`](Ch02_P08.R)

```r
sites <- c("river", "forest", "desert", "forest", "wetland")
sites == "forest"
sites %in% c("river", "wetland")
```

<details><summary>الناتج نصاً</summary>

```
## [1] FALSE  TRUE FALSE  TRUE FALSE
## [1]  TRUE FALSE FALSE FALSE  TRUE
```

</details>

![Ch02_P08](Ch02_P08.gif)

---

## Ch02_P09 — القيم المفقودة NA

📄 الشيفرة: [`Ch02_P09.R`](Ch02_P09.R)

```r
leaf_area <- c(12.3, 15.1, NA, 14.8, 13.2, NA)
mean(leaf_area)                 # الناتج NA
mean(leaf_area, na.rm = TRUE)   # تجاهل القيم المفقودة
is.na(leaf_area)
sum(is.na(leaf_area))           # عدد القيم المفقودة
```

<details><summary>الناتج نصاً</summary>

```
## [1] NA
## [1] 13.85
## [1] FALSE FALSE  TRUE FALSE FALSE  TRUE
## [1] 2
```

</details>

![Ch02_P09](Ch02_P09.gif)

---

## Ch02_P10 — العوامل (Factors)

📄 الشيفرة: [`Ch02_P10.R`](Ch02_P10.R)

```r
treatment <- factor(c("control", "N", "P", "control", "N", "P", "control"))
treatment
levels(treatment)
table(treatment)
```

<details><summary>الناتج نصاً</summary>

```
## [1] control N       P       control N       P       control
## Levels: control N P
## [1] "control" "N"       "P"
## treatment
## control       N       P 
##       3       2       2
```

</details>

![Ch02_P10](Ch02_P10.gif)

---

## Ch02_P11 — العوامل (Factors)

📄 الشيفرة: [`Ch02_P11.R`](Ch02_P11.R)

```r
stage <- factor(c("larva", "adult", "pupa", "egg", "larva"),
                levels = c("egg", "larva", "pupa", "adult"))
stage
as.integer(stage)
```

<details><summary>الناتج نصاً</summary>

```
## [1] larva adult pupa  egg   larva
## Levels: egg larva pupa adult
## [1] 2 4 3 1 2
```

</details>

![Ch02_P11](Ch02_P11.gif)

---

## Ch02_P12 — تحويل الأنواع

📄 الشيفرة: [`Ch02_P12.R`](Ch02_P12.R)

```r
as.numeric("3.14")
as.character(42)
as.numeric(c("5", "7", "x"))   # القيمة غير الرقمية تتحول إلى NA
```

<details><summary>الناتج نصاً</summary>

```
## [1] 3.14
## [1] "42"
## [1]  5  7 NA
```

</details>

![Ch02_P12](Ch02_P12.gif)

---
