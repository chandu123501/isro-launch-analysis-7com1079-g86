counts <- table(Outcome = rq$outcome, Vehicle = rq$vehicle_type)

cat("\nContingency table (launches):\n")
print(addmargins(counts))
