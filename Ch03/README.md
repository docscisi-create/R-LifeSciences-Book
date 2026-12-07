# الفصل الثالث: هياكل البيانات: المصفوفات والقوائم وإطارات البيانات

[⬅ العودة إلى الفهرس](../README.md)

## Ch03_P01 — المصفوفات (Matrices)

📄 الشيفرة: [`Ch03_P01.R`](Ch03_P01.R)

```r
abund <- matrix(c(12, 0, 5, 3,
                   8, 2, 0, 7,
                   0, 15, 4, 1),
                nrow = 3, byrow = TRUE)
rownames(abund) <- c("Site1", "Site2", "Site3")
colnames(abund) <- c("Sp_A", "Sp_B", "Sp_C", "Sp_D")
abund
dim(abund)
```

<details><summary>الناتج نصاً</summary>

```
##       Sp_A Sp_B Sp_C Sp_D
## Site1   12    0    5    3
## Site2    8    2    0    7
## Site3    0   15    4    1
## [1] 3 4
```

</details>

![Ch03_P01](Ch03_P01.gif)

---

## Ch03_P02 — الفهرسة في المصفوفات

📄 الشيفرة: [`Ch03_P02.R`](Ch03_P02.R)

```r
abund[2, 3]          # الموقع الثاني، النوع الثالث
abund["Site1", ]     # كل أنواع الموقع الأول
abund[, "Sp_B"]      # النوع B في كل المواقع
```

<details><summary>الناتج نصاً</summary>

```
## [1] 0
## Sp_A Sp_B Sp_C Sp_D 
##   12    0    5    3
## Site1 Site2 Site3 
##     0     2    15
```

</details>

![Ch03_P02](Ch03_P02.gif)

---

## Ch03_P03 — عمليات على الصفوف والأعمدة

📄 الشيفرة: [`Ch03_P03.R`](Ch03_P03.R)

```r
rowSums(abund)        # الوفرة الكلية لكل موقع
colSums(abund)        # الوفرة الكلية لكل نوع
rowSums(abund > 0)    # غنى الأنواع (عدد الأنواع الموجودة) في كل موقع
t(abund)              # منقول المصفوفة
```

<details><summary>الناتج نصاً</summary>

```
## Site1 Site2 Site3 
##    20    17    20
## Sp_A Sp_B Sp_C Sp_D 
##   20   17    9   11
## Site1 Site2 Site3 
##     3     3     3
##      Site1 Site2 Site3
## Sp_A    12     8     0
## Sp_B     0     2    15
## Sp_C     5     0     4
## Sp_D     3     7     1
```

</details>

![Ch03_P03](Ch03_P03.gif)

---

## Ch03_P04 — القوائم (Lists)

📄 الشيفرة: [`Ch03_P04.R`](Ch03_P04.R)

```r
specimen <- list(
  species = "Apis mellifera",
  wing_mm = c(9.1, 9.3, 8.9),
  collected = TRUE,
  location = c(lat = 33.31, lon = 44.36)
)
str(specimen)
specimen$species
specimen[["wing_mm"]]
mean(specimen$wing_mm)
ملاحظة: الفرق بين [ ] و[[ ]] في القوائم: القوس المفرد يعيد قائمة فرعية، أما المزدوج أو العلامة $ فيعيدان العنصر نفسه.
```

<details><summary>الناتج نصاً</summary>

```
## List of 4
##  $ species  : chr "Apis mellifera"
##  $ wing_mm  : num [1:3] 9.1 9.3 8.9
##  $ collected: logi TRUE
##  $ location : Named num [1:2] 33.3 44.4
##   ..- attr(*, "names")= chr [1:2] "lat" "lon"
## [1] "Apis mellifera"
## [1] 9.1 9.3 8.9
## [1] 9.1
```

</details>

![Ch03_P04](Ch03_P04.gif)

---

## Ch03_P05 — إطارات البيانات (Data Frames)

📄 الشيفرة: [`Ch03_P05.R`](Ch03_P05.R)

```r
plants <- data.frame(
  id        = 1:6,
  treatment = factor(c("control", "control", "N", "N", "NP", "NP")),
  height_cm = c(21.4, 19.8, 27.5, 29.1, 33.0, 31.6),
  flowered  = c(FALSE, FALSE, TRUE, FALSE, TRUE, TRUE)
)
plants
```

<details><summary>الناتج نصاً</summary>

```
##   id treatment height_cm flowered
## 1  1   control      21.4    FALSE
## 2  2   control      19.8    FALSE
## 3  3         N      27.5     TRUE
## 4  4         N      29.1    FALSE
## 5  5        NP      33.0     TRUE
## 6  6        NP      31.6     TRUE
```

</details>

![Ch03_P05](Ch03_P05.gif)

---

## Ch03_P06 — استكشاف إطار البيانات

📄 الشيفرة: [`Ch03_P06.R`](Ch03_P06.R)

```r
str(plants)
nrow(plants); ncol(plants)
names(plants)
summary(plants)
```

<details><summary>الناتج نصاً</summary>

```
## 'data.frame':    6 obs. of  4 variables:
##  $ id       : int  1 2 3 4 5 6
##  $ treatment: Factor w/ 3 levels "control","N",..: 1 1 2 2 3 3
##  $ height_cm: num  21.4 19.8 27.5 29.1 33 31.6
##  $ flowered : logi  FALSE FALSE TRUE FALSE TRUE TRUE
## [1] 6
## [1] 4
## [1] "id"        "treatment" "height_cm" "flowered"
##        id         treatment   height_cm      flowered      
##  Min.   :1.00   control:2   Min.   :19.80   Mode :logical  
##  1st Qu.:2.25   N      :2   1st Qu.:22.93   FALSE:3        
##  Median :3.50   NP     :2   Median :28.30   TRUE :3        
##  Mean   :3.50               Mean   :27.07                  
##  3rd Qu.:4.75               3rd Qu.:30.98                  
##  Max.   :6.00               Max.   :33.00
```

</details>

![Ch03_P06](Ch03_P06.gif)

---

## Ch03_P07 — الوصول إلى الأعمدة والصفوف

📄 الشيفرة: [`Ch03_P07.R`](Ch03_P07.R)

```r
plants$height_cm
plants[plants$treatment == "NP", ]
plants[plants$height_cm > 25, c("id", "height_cm")]
subset(plants, flowered == TRUE, select = c(id, treatment))
```

<details><summary>الناتج نصاً</summary>

```
## [1] 21.4 19.8 27.5 29.1 33.0 31.6
##   id treatment height_cm flowered
## 5  5        NP      33.0     TRUE
## 6  6        NP      31.6     TRUE
##   id height_cm
## 3  3      27.5
## 4  4      29.1
## 5  5      33.0
## 6  6      31.6
##   id treatment
## 3  3         N
## 5  5        NP
## 6  6        NP
```

</details>

![Ch03_P07](Ch03_P07.gif)

---

## Ch03_P08 — إضافة أعمدة جديدة

📄 الشيفرة: [`Ch03_P08.R`](Ch03_P08.R)

```r
plants$height_m <- plants$height_cm / 100
plants$tall <- plants$height_cm > mean(plants$height_cm)
head(plants, 3)
```

<details><summary>الناتج نصاً</summary>

```
##   id treatment height_cm flowered height_m  tall
## 1  1   control      21.4    FALSE    0.214 FALSE
## 2  2   control      19.8    FALSE    0.198 FALSE
## 3  3         N      27.5     TRUE    0.275  TRUE
```

</details>

![Ch03_P08](Ch03_P08.gif)

---

## Ch03_P09 — مجموعات البيانات الجاهزة في R

📄 الشيفرة: [`Ch03_P09.R`](Ch03_P09.R)

```r
head(iris)
str(iris)
table(iris$Species)
```

<details><summary>الناتج نصاً</summary>

```
##   Sepal.Length Sepal.Width Petal.Length Petal.Width Species
## 1          5.1         3.5          1.4         0.2  setosa
## 2          4.9         3.0          1.4         0.2  setosa
## 3          4.7         3.2          1.3         0.2  setosa
## 4          4.6         3.1          1.5         0.2  setosa
## 5          5.0         3.6          1.4         0.2  setosa
## 6          5.4         3.9          1.7         0.4  setosa
## 'data.frame':    150 obs. of  5 variables:
##  $ Sepal.Length: num  5.1 4.9 4.7 4.6 5 5.4 4.6 5 4.4 4.9 ...
##  $ Sepal.Width : num  3.5 3 3.2 3.1 3.6 3.9 3.4 3.4 2.9 3.1 ...
##  $ Petal.Length: num  1.4 1.4 1.3 1.5 1.4 1.7 1.4 1.5 1.4 1.5 ...
##  $ Petal.Width : num  0.2 0.2 0.2 0.2 0.2 0.4 0.3 0.2 0.2 0.1 ...
##  $ Species     : Factor w/ 3 levels "setosa","versicolor",..: 1 1 1 1 1 1 1 1 1 1 ...
## 
##     setosa versicolor  virginica 
##         50         50         50
```

</details>

![Ch03_P09](Ch03_P09.gif)

---

## Ch03_P10 — حساب ملخصات حسب المجموعات

📄 الشيفرة: [`Ch03_P10.R`](Ch03_P10.R)

```r
tapply(iris$Petal.Length, iris$Species, mean)
aggregate(weight ~ group, data = PlantGrowth, FUN = mean)
```

<details><summary>الناتج نصاً</summary>

```
##     setosa versicolor  virginica 
##      1.462      4.260      5.552
##   group weight
## 1  ctrl  5.032
## 2  trt1  4.661
## 3  trt2  5.526
```

</details>

![Ch03_P10](Ch03_P10.gif)

---
