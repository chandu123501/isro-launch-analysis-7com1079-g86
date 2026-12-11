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

# family
v <- toupper(gsub("[^A-Za-z0-9]", "", isro$vehicle))
isro$family <- ifelse(grepl("LVM3|MKIII", v), "LVM3",
               ifelse(grepl("SSLV", v), "SSLV",
               ifelse(grepl("ASLV", v), "ASLV",
               ifelse(grepl("PSLV", v), "PSLV",
               ifelse(grepl("GSLV", v), "GSLV",
               ifelse(grepl("SLV", v), "SLV", "Foreign"))))))

# launches
key <- paste(isro$launch_date, isro$family)
stopifnot(all(tapply(isro$remarks, key, function(x) length(unique(x))) == 1))
launches <- isro[!duplicated(key), ]
stopifnot(nrow(launches) == 112)

rq <- subset(launches, family %in% c("PSLV", "GSLV"))
rq$vehicle_type <- factor(rq$family, levels = c("PSLV", "GSLV"))
rq$outcome <- factor(ifelse(rq$remarks == "Launch successful", "Successful", "Unsuccessful"),
                     levels = c("Successful", "Unsuccessful"))
stopifnot(all(rq$remarks %in% c("Launch successful", "Launch unsuccessful")))

cat("Spacecraft rows:", nrow(isro), "\n")
cat("Launches:", nrow(launches), "\n")
cat("PSLV and GSLV launches used for the RQ:", nrow(rq), "\n")
