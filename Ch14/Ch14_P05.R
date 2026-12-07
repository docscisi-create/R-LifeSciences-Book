# الفصل الرابع عشر: نمذجة ديناميكيات الجماعات
# نموذج المفترس والفريسة (لوتكا-فولتيرا)
# Ch14_P05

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
