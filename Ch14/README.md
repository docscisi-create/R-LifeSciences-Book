# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات

[⬅ العودة إلى الفهرس](../README.md)

## Ch14_P01 — حل النموذج اللوجستي بحزمة deSolve

📄 الشيفرة: [`Ch14_P01.R`](Ch14_P01.R)

```r
library(deSolve)
logistic <- function(t, state, pars) {
  with(as.list(c(state, pars)), {
    dN <- r * N * (1 - N / K)
    list(dN)
  })
}
times <- seq(0, 25, by = 0.1)
out <- ode(y = c(N = 5), times = times, func = logistic,
           parms = c(r = 0.5, K = 500))
head(out, 3)
 
plot(out[, "time"], out[, "N"], type = "l", lwd = 2, col = "darkgreen",
     xlab = "Time (days)", ylab = "Population size (N)", ylim = c(0, 600))
lines(times, 5 * exp(0.5 * times), lty = 2, col = "firebrick", lwd = 2)
abline(h = 500, lty = 3)
legend("bottomright", c("Logistic", "Exponential", "K"), lty = c(1, 2, 3),
       col = c("darkgreen", "firebrick", "black"), bty = "n")
```

<details><summary>الناتج نصاً</summary>

```
##      time        N
## [1,]  0.0 5.000000
## [2,]  0.1 5.253668
## [3,]  0.2 5.520048
```

</details>

![Ch14_P01](Ch14_P01.gif)

---

## Ch14_P02 — تقدير المعالم من البيانات: الانحدار غير الخطي

📄 الشيفرة: [`Ch14_P02.R`](Ch14_P02.R)

```r
yeast <- data.frame(
  hour    = seq(0, 30, by = 2),
  density = c(1.2, 2.1, 3.9, 6.8, 11.5, 18.9, 28.0, 38.6, 47.9, 55.1,
              59.6, 62.3, 63.9, 64.4, 65.1, 64.8)
)
```

![Ch14_P02](Ch14_P02.gif)

---

## Ch14_P03 — تقدير المعالم من البيانات: الانحدار غير الخطي

📄 الشيفرة: [`Ch14_P03.R`](Ch14_P03.R)

```r
fit <- nls(density ~ K / (1 + ((K - N0) / N0) * exp(-r * hour)),
           data = yeast, start = list(K = 65, N0 = 1, r = 0.3))
summary(fit)$coefficients
round(confint.default(fit), 3)
```

<details><summary>الناتج نصاً</summary>

```
##      Estimate  Std. Error   t value     Pr(>|t|)
## K  65.5257293 0.114793056 570.81614 5.529683e-30
## N0  1.0693283 0.028675585  37.29055 1.324205e-14
## r   0.3188644 0.002201201 144.85931 3.043138e-22
##     2.5 % 97.5 %
## K  65.301 65.751
## N0  1.013  1.126
## r   0.315  0.323
```

</details>

![Ch14_P03](Ch14_P03.gif)

---

## Ch14_P04 — تقدير المعالم من البيانات: الانحدار غير الخطي

📄 الشيفرة: [`Ch14_P04.R`](Ch14_P04.R)

```r
library(ggplot2)
pred <- data.frame(hour = seq(0, 30, 0.2))
pred$density <- predict(fit, newdata = pred)
ggplot(yeast, aes(hour, density)) +
  geom_point(size = 2.5) +
  geom_line(data = pred, colour = "steelblue", linewidth = 1) +
  geom_hline(yintercept = coef(fit)["K"], linetype = 3) +
  labs(x = "Time (h)", y = expression(Density~(10^6~cells~mL^-1))) +
  theme_bw()
```

![Ch14_P04](Ch14_P04.gif)

---

## Ch14_P05 — نموذج المفترس والفريسة (لوتكا-فولتيرا)

📄 الشيفرة: [`Ch14_P05.R`](Ch14_P05.R)

```r
lv <- function(t, state, pars) {
  with(as.list(c(state, pars)), {
    dH <- a * H - b * H * P
    dP <- c * b * H * P - m * P
    list(c(dH, dP))
  })
}
out_lv <- ode(y = c(H = 40, P = 9), times = seq(0, 60, 0.1), func = lv,
              parms = c(a = 0.5, b = 0.05, c = 0.4, m = 0.3))
 
lv_df <- as.data.frame(out_lv)
par(mfrow = c(1, 2), mar = c(4, 4, 1, 1))
matplot(lv_df$time, lv_df[, c("H", "P")], type = "l", lty = 1, lwd = 2,
        col = c("darkgreen", "firebrick"), xlab = "Time", ylab = "Population")
legend("topright", c("Prey", "Predator"), col = c("darkgreen", "firebrick"),
       lty = 1, bty = "n", cex = 0.8)
plot(lv_df$H, lv_df$P, type = "l", lwd = 2, col = "navy",
     xlab = "Prey (H)", ylab = "Predator (P)")
```

![Ch14_P05](Ch14_P05.gif)

---

## Ch14_P06 — نقطة التوازن

📄 الشيفرة: [`Ch14_P06.R`](Ch14_P06.R)

```r
pars <- c(a = 0.5, b = 0.05, c = 0.4, m = 0.3)
c(H_star = unname(pars["m"] / (pars["c"] * pars["b"])),
  P_star = unname(pars["a"] / pars["b"]))
```

<details><summary>الناتج نصاً</summary>

```
## H_star P_star 
##     15     10
```

</details>

![Ch14_P06](Ch14_P06.gif)

---

## Ch14_P07 — الجماعات ذات البنية العمرية: مصفوفة ليزلي

📄 الشيفرة: [`Ch14_P07.R`](Ch14_P07.R)

```r
L <- matrix(c(0,    1.5, 4.0, 6.0,
              0.30, 0,   0,   0,
              0,    0.5, 0,   0,
              0,    0,   0.6, 0), nrow = 4, byrow = TRUE,
            dimnames = list(paste0("age", 1:4), paste0("age", 1:4)))
L
```

<details><summary>الناتج نصاً</summary>

```
##      age1 age2 age3 age4
## age1  0.0  1.5  4.0    6
## age2  0.3  0.0  0.0    0
## age3  0.0  0.5  0.0    0
## age4  0.0  0.0  0.6    0
```

</details>

![Ch14_P07](Ch14_P07.gif)

---

## Ch14_P08 — الإسقاط عبر الزمن

📄 الشيفرة: [`Ch14_P08.R`](Ch14_P08.R)

```r
n0 <- c(100, 40, 20, 10)
years <- 15
Nmat <- matrix(NA, nrow = 4, ncol = years + 1)
Nmat[, 1] <- n0
for (t in 1:years) Nmat[, t + 1] <- L %*% Nmat[, t]
round(colSums(Nmat)[c(1, 2, 6, 11, 16)])
```

<details><summary>الناتج نصاً</summary>

```
## [1]  170  262  456  959 2081
```

</details>

![Ch14_P08](Ch14_P08.gif)

---

## Ch14_P09 — معدل النمو والبنية العمرية المستقرة

📄 الشيفرة: [`Ch14_P09.R`](Ch14_P09.R)

```r
e <- eigen(L)
lambda <- Re(e$values[1])
stable <- Re(e$vectors[, 1]); stable <- stable / sum(stable)
round(lambda, 3)
round(stable, 3)
```

<details><summary>الناتج نصاً</summary>

```
## [1] 1.167
## [1] 0.702 0.181 0.077 0.040
```

</details>

![Ch14_P09](Ch14_P09.gif)

---

## Ch14_P10 — تحليل الحساسية

📄 الشيفرة: [`Ch14_P10.R`](Ch14_P10.R)

```r
w <- Re(eigen(L)$vectors[, 1])
v <- Re(eigen(t(L))$vectors[, 1])
sens <- outer(v, w) / sum(v * w)
elas <- sens * L / lambda
round(elas, 3)
```

<details><summary>الناتج نصاً</summary>

```
##       age1  age2  age3  age4
## age1 0.000 0.112 0.128 0.098
## age2 0.338 0.000 0.000 0.000
## age3 0.000 0.226 0.000 0.000
## age4 0.000 0.000 0.098 0.000
```

</details>

![Ch14_P10](Ch14_P10.gif)

---
