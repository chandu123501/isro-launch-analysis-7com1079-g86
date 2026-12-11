y <- ifelse(rq$vehicle_type == "PSLV", 2, 1)

png("figures/figure2_launch_timeline.png", width = 2200, height = 1100, res = 300)
par(mar = c(5, 6, 4, 2))
plot(rq$launch_date, y, pch = 16, col = "#2E7D5B", yaxt = "n", ylim = c(0.5, 2.5),
     xlab = "Launch date (year)", ylab = "",
     main = "Timeline of PSLV and GSLV launches")
axis(2, at = c(1, 2), labels = c("GSLV", "PSLV"), las = 1)
mtext("Launch vehicle", side = 2, line = 4.5)
dev.off()
