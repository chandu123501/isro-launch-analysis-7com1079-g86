period <- paste0(min(rq$year), "-", max(rq$year))
n <- colSums(counts)

png("figures/figure1_stacked_bar_outcome_by_vehicle.png", width = 2000, height = 1500, res = 300)
par(mar = c(5, 5, 4, 9), xpd = TRUE)
bars <- barplot(percent, col = c("#2E7D5B", "#C8553D"), ylim = c(0, 110), las = 1,
                width = 0.6, space = 0.6, border = "white",
                xlab = "Launch vehicle",
                ylab = "Percentage of launches (%)",
                main = paste0("Outcome of ISRO launches by vehicle, PSLV vs GSLV (", period, ")"),
                cex.main = 0.9)
text(bars, 104, paste0("n = ", n, " launches"), cex = 0.8)
text(bars, percent["Successful", ] / 2, paste0(percent["Successful", ], "%"), col = "white", cex = 0.85)
small <- percent["Unsuccessful", ] < 8
text(bars + ifelse(small, 0.42, 0), 100 - percent["Unsuccessful", ] / 2,
     paste0(percent["Unsuccessful", ], "%"), col = ifelse(small, "#C8553D", "white"), cex = 0.85)
legend("right", inset = c(-0.32, 0), legend = rev(rownames(percent)),
       fill = rev(c("#2E7D5B", "#C8553D")), border = "white", title = "Launch outcome",
       bty = "n", cex = 0.85)
dev.off()
cat("\nSaved Figure 1 (normalised stacked bar chart).\n")
