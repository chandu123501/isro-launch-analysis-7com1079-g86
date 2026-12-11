test <- suppressWarnings(chisq.test(counts))
cat("\nPearson's chi-squared test with Yates' continuity correction:\n")
print(test)

cat("Expected counts if H0 were true:\n")
print(round(test$expected, 2))
cat("Cells with an expected count below 5:", sum(test$expected < 5), "of 4\n")

set.seed(86)
check <- chisq.test(counts, simulate.p.value = TRUE, B = 10000)
cat("\nSame test with a simulated p-value (10,000 tables), as a check on the small cells:\n")
cat("p-value =", format(check$p.value, digits = 3), "\n")

alpha <- 0.05
decision <- ifelse(test$p.value < alpha, "Reject H0", "Fail to reject H0")
cat("\nDecision at alpha = 0.05:", decision, "\n")
