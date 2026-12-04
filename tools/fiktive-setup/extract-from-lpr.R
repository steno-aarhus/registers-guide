# extract-from-lpr.qmd assumes a cohort (pnr and index_date per person, built
# on build-study-population.qmd). file-formats.qmd saved one to
# path/to/full_cohort.rds.
cohort <- readRDS("path/to/full_cohort.rds")

# The page calls get_lpr_diagnoses() before the section that defines it ("the
# whole pattern as one function"), as its text says. Define it first.
library(fastreg)
library(dplyr)
run_block_containing("get_lpr_diagnoses <- function")
