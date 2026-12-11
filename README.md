# ISRO launch outcomes: PSLV vs GSLV

7COM1079 Team Research and Development Project, Group 86, University of Hertfordshire.

## Research question

Is there a difference in the proportions of successful launches between ISRO missions launched on PSLV and those launched on GSLV?

- **H0:** There is no difference in the proportions of successful launches between ISRO missions launched on PSLV and those launched on GSLV.
- **H1:** There is a difference in the proportions of successful launches between ISRO missions launched on PSLV and those launched on GSLV.

## Data

`data/ISRO mission launches.csv` is dataset DS098 ([Kaggle, Anoop Johny](https://www.kaggle.com/datasets/anoopjohny/isro-dataset)), kept exactly as downloaded. It has 125 rows, one per spacecraft, from 1975 to 2023.

Things to know before using it:

- The column headers are shifted: "Launch Date" holds the spacecraft name, the first "Launch Vehicle" holds the date and the second holds the rocket. The R code renames the columns by position.
- The file is saved in Windows-1252 encoding, so it is read with `fileEncoding = "CP1252"`.
- One launch can carry several spacecraft (PSLV-C54 has five rows). The test uses one row per launch.
- Variables used: launch vehicle (nominal, independent: PSLV or GSLV) and launch outcome (nominal, dependent: successful or unsuccessful).
- GSLV Mk III / LVM3 is counted as its own vehicle, not as GSLV.

## How to run

Open `isro-launch-analysis-7com1079-g86.Rproj` in RStudio and source `run_all.R`. It uses base R only and writes figures to `figures/` and tables and the console log to `output/`.

| Script | Does |
|---|---|
| `R/01_load_clean.R` | reads and checks the data, renames columns, keeps one row per launch |
| `R/02_contingency_table.R` | contingency table of outcome by vehicle |
| `R/03_stacked_bar.R` | Figure 1, normalised stacked bar chart |
| `R/04_chi_square.R` | chi-square test and decision on H0 |
| `R/05_launch_timeline.R` | Figure 2, timeline of launches |

## Team

| Member | GitHub |
|---|---|
| Chandrakanth Chilukuri | chandu123501 |
| Naga Sambaiah Sajja | Kittu0708 |
| Sesha Sai Kalyan Abbigani | kalyan110903 |
| Tejaswi Pasam | Tejaswipasam |
| Venkateswarlu Gadde | gaddevenkatesh78-sudo |

How we work is in [CONTRIBUTING.md](CONTRIBUTING.md).
