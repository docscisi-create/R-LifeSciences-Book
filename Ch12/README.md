# الفصل الثاني عشر: قياس التنوع الحيوي

[⬅ العودة إلى الفهرس](../README.md)

## Ch12_P01 — بيانات المروج الهولندية

📄 الشيفرة: [`Ch12_P01.R`](Ch12_P01.R)

```r
library(vegan)
data(dune); data(dune.env)
dim(dune)
dune[1:5, 1:8]
table(dune.env$Management)
```

<details><summary>الناتج نصاً</summary>

```
## [1] 20 30
##   Achimill Agrostol Airaprae Alopgeni Anthodor Bellpere Bromhord
## 1        1        0        0        0        0        0        0
## 2        3        0        0        2        0        3        4
## 3        0        4        0        7        0        2        0
## 4        0        8        0        2        0        2        3
## 5        2        0        0        0        4        2        2
##   Chenalbu
## 1        0
## 2        0
## 3        0
## 4        0
## 5        0
## 
## BF HF NM SF 
##  3  5  6  6
```

</details>

![Ch12_P01](Ch12_P01.gif)

---

## Ch12_P02 — غنى الأنواع (Species Richness)

📄 الشيفرة: [`Ch12_P02.R`](Ch12_P02.R)

```r
S <- specnumber(dune)
S
```

<details><summary>الناتج نصاً</summary>

```
##  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20 
##  5 10 10 13 14 11 13 12 13 12  9  9 10  7  8  8  7  9  9  8
```

</details>

![Ch12_P02](Ch12_P02.gif)

---

## Ch12_P03 — مؤشر شانون-وينر (Shannon-Wiener)

📄 الشيفرة: [`Ch12_P03.R`](Ch12_P03.R)

```r
H <- diversity(dune, index = "shannon")
round(H, 3)
```

<details><summary>الناتج نصاً</summary>

```
##     1     2     3     4     5     6     7     8     9    10    11    12 
## 1.440 2.253 2.194 2.427 2.544 2.346 2.472 2.435 2.494 2.399 2.106 2.114 
##    13    14    15    16    17    18    19    20 
## 2.100 1.864 1.979 1.960 1.876 2.079 2.134 2.048
```

</details>

![Ch12_P03](Ch12_P03.gif)

---

## Ch12_P04 — مؤشر سمبسون (Simpson)

📄 الشيفرة: [`Ch12_P04.R`](Ch12_P04.R)

```r
D  <- diversity(dune, index = "simpson")
iD <- diversity(dune, index = "invsimpson")
```

![Ch12_P04](Ch12_P04.gif)

---

## Ch12_P05 — تكافؤ بيلو (Pielou's Evenness)

📄 الشيفرة: [`Ch12_P05.R`](Ch12_P05.R)

```r
J <- H / log(S)
 
alpha <- data.frame(Management = dune.env$Management,
                    S = S, H = round(H, 2), Simpson = round(D, 2),
                    InvSimpson = round(iD, 2), J = round(J, 2))
head(alpha, 8)
```

<details><summary>الناتج نصاً</summary>

```
##   Management  S    H Simpson InvSimpson    J
## 1         SF  5 1.44    0.73       3.77 0.90
## 2         BF 10 2.25    0.89       9.09 0.98
## 3         SF 10 2.19    0.88       8.25 0.95
## 4         SF 13 2.43    0.90      10.07 0.95
## 5         HF 14 2.54    0.91      11.63 0.96
## 6         HF 11 2.35    0.90      10.02 0.98
## 7         HF 13 2.47    0.91      10.81 0.96
## 8         HF 12 2.43    0.91      10.96 0.98
```

</details>

![Ch12_P05](Ch12_P05.gif)

---

## Ch12_P06 — مقارنة التنوع بين أنواع الإدارة

📄 الشيفرة: [`Ch12_P06.R`](Ch12_P06.R)

```r
library(ggplot2); library(tidyr)
alpha |>
  pivot_longer(c(S, H), names_to = "index", values_to = "value") |>
  ggplot(aes(Management, value, fill = Management)) +
  geom_boxplot(alpha = 0.6) + geom_jitter(width = 0.1) +
  facet_wrap(~ index, scales = "free_y",
             labeller = as_labeller(c(S = "Species richness", H = "Shannon H'"))) +
  theme_bw() + theme(legend.position = "none")
```

![Ch12_P06](Ch12_P06.gif)

---

## Ch12_P07 — مقارنة التنوع بين أنواع الإدارة

📄 الشيفرة: [`Ch12_P07.R`](Ch12_P07.R)

```r
summary(aov(H ~ Management, data = alpha))
```

<details><summary>الناتج نصاً</summary>

```
##             Df Sum Sq Mean Sq F value  Pr(>F)   
## Management   3  0.713  0.2377   5.658 0.00773 **
## Residuals   16  0.672  0.0420                   
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

</details>

![Ch12_P07](Ch12_P07.gif)

---

## Ch12_P08 — منحنيات تراكم الأنواع

📄 الشيفرة: [`Ch12_P08.R`](Ch12_P08.R)

```r
acc <- specaccum(dune, method = "random", permutations = 200)
plot(acc, ci.type = "polygon", ci.col = "lightblue", lwd = 2,
     xlab = "Number of sites", ylab = "Cumulative species")
```

![Ch12_P08](Ch12_P08.gif)

---

## Ch12_P09 — مقدّرات الغنى الكلي

📄 الشيفرة: [`Ch12_P09.R`](Ch12_P09.R)

```r
specpool(dune)
```

<details><summary>الناتج نصاً</summary>

```
##     Species    chao  chao.se jack1 jack1.se    jack2    boot  boot.se
## All      30 32.1375 3.242503 32.85 1.645448 33.84474 31.5404 1.153121
##      n
## All 20
```

</details>

![Ch12_P09](Ch12_P09.gif)

---

## Ch12_P10 — التخلخل (Rarefaction)

📄 الشيفرة: [`Ch12_P10.R`](Ch12_P10.R)

```r
data(BCI)
bci10 <- BCI[1:10, ]
rowSums(bci10)                         # عدد الأشجار في كل قطعة
raremax <- min(rowSums(bci10))
round(rarefy(bci10, sample = raremax), 1)
rarecurve(bci10, step = 20, sample = raremax, col = "darkgreen",
          label = FALSE, xlab = "Number of trees", ylab = "Species")
```

<details><summary>الناتج نصاً</summary>

```
##   1   2   3   4   5   6   7   8   9  10 
## 448 435 463 508 505 412 416 431 409 483
##    1    2    3    4    5    6    7    8    9   10 
## 90.2 82.1 85.5 87.9 93.5 84.8 81.5 86.7 90.0 88.2 
## attr(,"Subsample")
## [1] 409
```

</details>

![Ch12_P10](Ch12_P10.gif)

---

## Ch12_P11 — مؤشرات المسافة

📄 الشيفرة: [`Ch12_P11.R`](Ch12_P11.R)

```r
bray <- vegdist(dune, method = "bray")
jac  <- vegdist(dune, method = "jaccard", binary = TRUE)
round(as.matrix(bray)[1:5, 1:5], 2)
```

<details><summary>الناتج نصاً</summary>

```
##      1    2    3    4    5
## 1 0.00 0.47 0.45 0.52 0.64
## 2 0.47 0.00 0.34 0.36 0.41
## 3 0.45 0.34 0.00 0.27 0.47
## 4 0.52 0.36 0.27 0.00 0.50
## 5 0.64 0.41 0.47 0.50 0.00
```

</details>

![Ch12_P11](Ch12_P11.gif)

---

## Ch12_P12 — تنوع بيتا لويتاكر

📄 الشيفرة: [`Ch12_P12.R`](Ch12_P12.R)

```r
gamma_div <- ncol(dune[, colSums(dune) > 0])
beta_w <- gamma_div / mean(S)
c(gamma = gamma_div, mean_alpha = mean(S), beta_whittaker = round(beta_w, 2))
```

<details><summary>الناتج نصاً</summary>

```
##          gamma     mean_alpha beta_whittaker 
##          30.00           9.85           3.05
```

</details>

![Ch12_P12](Ch12_P12.gif)

---

## Ch12_P13 — تشتت المجتمعات حسب المجموعات

📄 الشيفرة: [`Ch12_P13.R`](Ch12_P13.R)

```r
bd <- betadisper(bray, dune.env$Management)
anova(bd)
```

<details><summary>الناتج نصاً</summary>

```
## Analysis of Variance Table
## 
## Response: Distances
##           Df  Sum Sq  Mean Sq F value Pr(>F)
## Groups     3 0.13831 0.046104  1.9506 0.1622
## Residuals 16 0.37816 0.023635
```

</details>

![Ch12_P13](Ch12_P13.gif)

---
