# Table 1 for the report: the five most recent rows of the data.
first_rows <- head(isro[order(isro$launch_date, decreasing = TRUE),
                        c("spacecraft", "launch_date", "vehicle", "orbit", "application", "remarks")], 5)
write.csv(first_rows, "output/table1_first_five_rows.csv", row.names = FALSE)

# Contingency table: outcome (dependent) in rows, vehicle (independent) in columns.
counts <- table(Outcome = rq$outcome, Vehicle = rq$vehicle_type)
counts_total <- addmargins(counts)

# Column percentages, so each vehicle adds up to 100% (used by Figure 1).
percent <- round(100 * prop.table(counts, margin = 2), 1)

write.csv(as.data.frame.matrix(counts_total), "output/table2_contingency_counts.csv")
write.csv(as.data.frame.matrix(percent), "output/table2_contingency_percent.csv")

cat("\nContingency table (launches):\n")
print(counts_total)
cat("\nPercentage of launches within each vehicle:\n")
print(percent)
