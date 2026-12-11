dir.create("figures", showWarnings = FALSE)
dir.create("output", showWarnings = FALSE)

sink("output/run_log.txt", split = TRUE)
source("R/01_load_clean.R")
source("R/02_contingency_table.R")
source("R/03_stacked_bar.R")
source("R/04_chi_square.R")
sink()
