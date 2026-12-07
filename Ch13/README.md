# الفصل الثالث عشر: التحليل متعدد المتغيرات للمجتمعات البيئية

[⬅ العودة إلى الفهرس](../README.md)

## Ch13_P01 — تحليل المكونات الرئيسة (PCA)

📄 الشيفرة: [`Ch13_P01.R`](Ch13_P01.R)

```r
library(vegan)
data(varechem); data(varespec)
pca <- prcomp(varechem, scale. = TRUE)   # التقييس ضروري لاختلاف الوحدات
summary(pca)$importance[, 1:4]
```

<details><summary>الناتج نصاً</summary>

```
##                             PC1      PC2      PC3      PC4
## Standard deviation     2.278498 1.786853 1.298271 1.033922
## Proportion of Variance 0.370830 0.228060 0.120390 0.076360
## Cumulative Proportion  0.370830 0.598890 0.719280 0.795640
```

</details>

![Ch13_P01](Ch13_P01.gif)

---

## Ch13_P02 — التحميلات (Loadings)

📄 الشيفرة: [`Ch13_P02.R`](Ch13_P02.R)

```r
round(pca$rotation[, 1:2], 2)
biplot(pca, cex = c(0.7, 0.8), col = c("grey40", "firebrick"),
       xlab = "PC1", ylab = "PC2")
```

<details><summary>الناتج نصاً</summary>

```
##            PC1   PC2
## N         0.09  0.12
## P        -0.36 -0.21
## K        -0.36 -0.16
## Ca       -0.36 -0.08
## Mg       -0.35 -0.10
## S        -0.33 -0.30
## Al        0.12 -0.48
## Fe        0.20 -0.38
## Mn       -0.29  0.19
## Zn       -0.35 -0.16
## Mo       -0.04 -0.23
## Baresoil -0.16  0.32
## Humdepth -0.24  0.34
## pH        0.17 -0.32
```

</details>

![Ch13_P02](Ch13_P02.gif)

---

## Ch13_P03 — التحميلات (Loadings)

📄 الشيفرة: [`Ch13_P03.R`](Ch13_P03.R)

```r
ملاحظة: استخدم scale. = TRUE دائماً عندما تختلف وحدات المتغيرات (ملغم/كغم، ونسبة مئوية، وأس هيدروجيني)، وإلا سيسيطر المتغير ذو التباين الأكبر على النتائج لمجرد اختلاف وحدته.
```

![Ch13_P03](Ch13_P03.gif)

---

## Ch13_P04 — التدريج متعدد الأبعاد غير القياسي (NMDS)

📄 الشيفرة: [`Ch13_P04.R`](Ch13_P04.R)

```r
set.seed(1)
nmds <- metaMDS(dune, distance = "bray", k = 2, trymax = 50, trace = FALSE)
nmds$stress
```

<details><summary>الناتج نصاً</summary>

```
## [1] 0.1183186
```

</details>

![Ch13_P04](Ch13_P04.gif)

---

## Ch13_P05 — رسم NMDS بحزمة ggplot2

📄 الشيفرة: [`Ch13_P05.R`](Ch13_P05.R)

```r
library(ggplot2)
data(dune.env)
scores_sites <- as.data.frame(scores(nmds, display = "sites"))
scores_sites$Management <- dune.env$Management
 
# الرطوبة والسماد عوامل مرتبة، فنحوّلها إلى أرقام لتظهر كمتجهات
env_num <- data.frame(A1 = dune.env$A1,
                      Moisture = as.numeric(as.character(dune.env$Moisture)),
                      Manure = as.numeric(as.character(dune.env$Manure)))
set.seed(1)
ef <- envfit(nmds, env_num, permutations = 999)
vec <- as.data.frame(scores(ef, display = "vectors")) * ordiArrowMul(ef)
vec$var <- rownames(vec)
 
ggplot(scores_sites, aes(NMDS1, NMDS2)) +
  stat_ellipse(aes(colour = Management), linetype = 2) +
  geom_point(aes(colour = Management), size = 3) +
  geom_segment(data = vec, aes(x = 0, y = 0, xend = NMDS1, yend = NMDS2),
               arrow = arrow(length = unit(0.2, "cm")), colour = "grey30") +
  geom_text(data = vec, aes(NMDS1 * 1.1, NMDS2 * 1.1, label = var), size = 3.5) +
  annotate("text", x = Inf, y = -Inf, hjust = 1.1, vjust = -0.6,
           label = paste("Stress =", round(nmds$stress, 3))) +
  coord_equal() + theme_bw()
```

![Ch13_P05](Ch13_P05.gif)

---

## Ch13_P06 — رسم NMDS بحزمة ggplot2

📄 الشيفرة: [`Ch13_P06.R`](Ch13_P06.R)

```r
ef
```

<details><summary>الناتج نصاً</summary>

```
## 
## ***VECTORS
## 
##             NMDS1    NMDS2     r2 Pr(>r)    
## A1        0.96474  0.26321 0.3649  0.014 *  
## Moisture  0.98808  0.15394 0.7429  0.001 ***
## Manure   -0.19582 -0.98064 0.6932  0.001 ***
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
## Permutation: free
## Number of permutations: 999
```

</details>

![Ch13_P06](Ch13_P06.gif)

---

## Ch13_P07 — اختبار الفروق: PERMANOVA

📄 الشيفرة: [`Ch13_P07.R`](Ch13_P07.R)

```r
set.seed(123)
adonis2(dune ~ Management, data = dune.env, method = "bray", permutations = 999)
```

<details><summary>الناتج نصاً</summary>

```
## Permutation test for adonis under reduced model
## Terms added sequentially (first to last)
## Permutation: free
## Number of permutations: 999
## 
## adonis2(formula = dune ~ Management, data = dune.env, permutations = 999, method = "bray")
##            Df SumOfSqs      R2      F Pr(>F)   
## Management  3   1.4686 0.34161 2.7672  0.005 **
## Residual   16   2.8304 0.65839                 
## Total      19   4.2990 1.00000                 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

</details>

![Ch13_P07](Ch13_P07.gif)

---

## Ch13_P08 — التدريج المقيد: RDA و CCA

📄 الشيفرة: [`Ch13_P08.R`](Ch13_P08.R)

```r
dune_hel <- decostand(dune, method = "hellinger")
rda_m <- rda(dune_hel ~ A1 + Moisture + Management, data = dune.env)
rda_m
RsquareAdj(rda_m)
anova(rda_m, by = "terms", permutations = 999)
plot(rda_m, scaling = 2, type = "n")
points(rda_m, display = "sites", pch = 19,
       col = as.integer(dune.env$Management), scaling = 2)
text(rda_m, display = "species", cex = 0.6, col = "grey40", scaling = 2)
text(rda_m, display = "bp", col = "firebrick", cex = 0.9, scaling = 2)
legend("topleft", legend = levels(dune.env$Management), pch = 19,
       col = 1:4, bty = "n", cex = 0.8)
```

<details><summary>الناتج نصاً</summary>

```
## Call: rda(formula = dune_hel ~ A1 + Moisture + Management, data
## = dune.env)
## 
##               Inertia Proportion Rank
## Total          0.5559     1.0000     
## Constrained    0.3232     0.5815    7
## Unconstrained  0.2327     0.4185   12
## Inertia is variance 
## 
## Eigenvalues for constrained axes:
##    RDA1    RDA2    RDA3    RDA4    RDA5    RDA6    RDA7 
## 0.14961 0.08943 0.02795 0.02204 0.01380 0.01130 0.00912 
## 
## Eigenvalues for unconstrained axes:
##     PC1     PC2     PC3     PC4     PC5     PC6     PC7     PC8     PC9 
## 0.06107 0.04163 0.03676 0.02534 0.01888 0.01517 0.01132 0.00951 0.00566 
##    PC10    PC11    PC12 
## 0.00438 0.00214 0.00080
## $r.squared
## [1] 0.5814833
## 
## $adj.r.squared
## [1] 0.3373485
## Permutation test for rda under reduced model
## Terms added sequentially (first to last)
## Permutation: free
## Number of permutations: 999
## 
## Model: rda(formula = dune_hel ~ A1 + Moisture + Management, data = dune.env)
##            Df Variance      F Pr(>F)   
## A1          1 0.072151 3.7215  0.003 **
## Moisture    3 0.142117 2.4434  0.002 **
## Management  3 0.108979 1.8737  0.012 * 
## Residual   12 0.232654                 
## ---
## Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```

</details>

![Ch13_P08](Ch13_P08.gif)

---

## Ch13_P09 — التحليل العنقودي الهرمي

📄 الشيفرة: [`Ch13_P09.R`](Ch13_P09.R)

```r
hc <- hclust(vegdist(dune, "bray"), method = "ward.D2")
plot(hc, labels = paste(rownames(dune), dune.env$Management),
     main = "", xlab = "", sub = "", ylab = "Height", cex = 0.8)
rect.hclust(hc, k = 4, border = "firebrick")
```

![Ch13_P09](Ch13_P09.gif)

---

## Ch13_P10 — التحليل العنقودي الهرمي

📄 الشيفرة: [`Ch13_P10.R`](Ch13_P10.R)

```r
groups <- cutree(hc, k = 4)
table(cluster = groups, Management = dune.env$Management)
```

<details><summary>الناتج نصاً</summary>

```
##        Management
## cluster BF HF NM SF
##       1  3  3  1  1
##       2  0  2  0  4
##       3  0  0  3  1
##       4  0  0  2  0
```

</details>

![Ch13_P10](Ch13_P10.gif)

---
