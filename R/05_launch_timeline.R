y <- ifelse(rq$vehicle_type == "PSLV", 2, 1)
failed <- rq$outcome == "Unsuccessful"

png("figures/figure2_launch_timeline.png", width = 2200, height = 1100, res = 300)
par(mar = c(5, 6, 4, 2))
plot(rq$launch_date, y, type = "n", xaxt = "n", yaxt = "n", ylim = c(0.5, 2.5),
     xlim = as.Date(c("1990-01-01", "2025-12-31")),
     xlab = "Launch date (year)", ylab = "",
     main = "Timeline of PSLV and GSLV launches, 1993-2023", cex.main = 0.9)
ticks <- seq(as.Date("1990-01-01"), as.Date("2025-01-01"), by = "5 years")
axis(1, at = ticks, labels = format(ticks, "%Y"))
axis(2, at = c(1, 2), labels = c("GSLV", "PSLV"), las = 1)
mtext("Launch vehicle", side = 2, line = 4.5)
abline(h = c(1, 2), col = "grey88")
points(rq$launch_date[!failed], y[!failed], pch = 16, col = "#2E7D5B", cex = 1)
points(rq$launch_date[failed], y[failed], pch = 4, col = "#C8553D", lwd = 2.5, cex = 1.4)
legend("topleft", legend = c("Successful", "Unsuccessful"), pch = c(16, 4),
       col = c("#2E7D5B", "#C8553D"), pt.lwd = c(1, 2.5),
       bty = "n", cex = 0.8, horiz = TRUE)
dev.off()
cat("Saved Figure 2 (launch timeline).\n")
