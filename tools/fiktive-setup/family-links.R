# family-links.qmd starts from your cohort: pnr and index_date per person (Comparison
# cohort saves it as path/to/full_cohort.rds).
library(fastreg)
library(dplyr)
cohort <- readRDS("path/to/full_cohort.rds")
cohort_pnrs <- unique(cohort$pnr)
