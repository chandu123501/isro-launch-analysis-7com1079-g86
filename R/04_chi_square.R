test <- suppressWarnings(chisq.test(counts))
print(test)

alpha <- 0.05
decision <- ifelse(test$p.value < alpha, "Reject H0", "Fail to reject H0")
cat("Decision at alpha = 0.05:", decision, "\n")
