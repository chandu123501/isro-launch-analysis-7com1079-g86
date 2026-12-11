dir.create("figures", showWarnings = FALSE)
dir.create("output", showWarnings = FALSE)

sink("output/run_log.txt", split = TRUE)
source("R/01_load_clean.R")
sink()
