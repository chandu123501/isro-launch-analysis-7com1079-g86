invisible(Sys.setlocale("LC_TIME", "C"))
raw <- read.csv("data/ISRO mission launches.csv", fileEncoding = "CP1252",
                stringsAsFactors = FALSE, check.names = FALSE)
stopifnot(nrow(raw) == 125, ncol(raw) == 7)

isro <- raw
names(isro) <- c("sl_no", "spacecraft", "launch_date", "vehicle",
                 "orbit", "application", "remarks")
isro$launch_date <- as.Date(isro$launch_date, format = "%d-%b-%y")
stopifnot(!anyNA(isro$launch_date))
isro$year <- as.integer(format(isro$launch_date, "%Y"))

cat("Spacecraft rows:", nrow(isro), "\n")
