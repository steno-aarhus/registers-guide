# comorbidity.qmd starts from your cohort and uses get_lpr_diagnoses() from Extract
# from LPR.
library(fastreg)
library(dplyr)
cohort <- readRDS("path/to/full_cohort.rds")
cohort_pnrs <- unique(cohort$pnr)
run_block_containing("get_lpr_diagnoses <- function", page = "extract-from-lpr.qmd")
