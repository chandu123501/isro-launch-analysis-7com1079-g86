png("figures/figure1_stacked_bar_outcome_by_vehicle.png", width = 2000, height = 1500, res = 300)
par(mar = c(5, 5, 4, 9), xpd = TRUE)
barplot(percent, col = c("#2E7D5B", "#C8553D"), ylim = c(0, 110), las = 1,
        xlab = "Launch vehicle",
        ylab = "Percentage of launches (%)",
        main = "Outcome of ISRO launches by vehicle, PSLV vs GSLV")
legend("right", inset = c(-0.32, 0), legend = rev(rownames(percent)),
       fill = rev(c("#2E7D5B", "#C8553D")), bty = "n")
dev.off()
