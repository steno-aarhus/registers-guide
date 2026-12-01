# immigrants-and-descendants.qmd starts from your cohort: pnr and index_date per person, one row per
# person (Comparison cohort saves it as path/to/full_cohort.rds).
cohort <- readRDS("path/to/full_cohort.rds")
cohort_pnrs <- unique(cohort$pnr)
