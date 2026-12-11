# 1. Introduction

## 1.1 Problem statement and research motivation

A failed launch destroys its satellite, delays the services that satellite was built to provide and affects the insurance cover for later launches (Guikema and Paté-Cornell, 2004). India launches most of its own satellites on two rockets. The Polar Satellite Launch Vehicle (PSLV) carries most Earth-observation satellites, and the Geosynchronous Satellite Launch Vehicle (GSLV) carries heavier communication and navigation satellites. GSLV has lost several missions to problems in its cryogenic upper stage (ISRO, 2022). We want to know whether the two rockets have succeeded at different rates.

## 1.2 The data set

We use DS098, "ISRO mission launches" (Johny, 2023): 125 spacecraft launched for ISRO between 1975 and 2023, with launch date, launch vehicle, orbit, application and outcome (Table 1). One rocket can carry several spacecraft, so we kept one row per launch, giving 112 launches, of which 63 used PSLV or GSLV. Both variables are nominal: launch vehicle (independent) and launch outcome, successful or unsuccessful (dependent).

Table 1. The five most recent rows of DS098 after renaming the columns.

| Spacecraft | Launch date | Launch vehicle | Orbit | Application | Outcome |
|---|---|---|---|---|---|
| Aditya-L1 | 2023-09-02 | PSLV-C57/Aditya-L1 Mission | Lunar | Planetary Observation | Launch successful |
| Chandrayaan-3 | 2023-07-14 | LVM3 M4 / Chandrayaan-3 Mission | Lunar | Planetary Observation | Launch successful |
| NVS-01 | 2023-05-29 | GSLV-F12/NVS-01 Mission | (blank) | Navigation | Launch successful |
| EOS-07 | 2023-02-10 | SSLV-D2/EOS-07 Mission | (blank) | Earth Observation | Launch successful |
| Thybolt | 2022-11-26 | PSLV-C54/EOS-06 Mission | (blank) | Earth Observation | Launch successful |

## 1.3 Research question

Is there a difference in the proportions of successful launches between ISRO missions launched on PSLV and those launched on GSLV?

## 1.4 Null hypothesis and alternative hypothesis (H0/H1)

H0: There is no difference in the proportions of successful launches between ISRO missions launched on PSLV and those launched on GSLV.

H1: There is a difference in the proportions of successful launches between ISRO missions launched on PSLV and those launched on GSLV.

The test is two-sided, at a significance level of 0.05.
