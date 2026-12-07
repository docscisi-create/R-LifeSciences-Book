# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات
# حل النموذج اللوجستي بحزمة deSolve
# Ch14_P01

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
