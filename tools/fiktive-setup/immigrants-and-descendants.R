# immigrants-and-descendants.qmd starts from your cohort: pnr and index_date per
# person (Comparison cohort saves it as path/to/full_cohort.rds), plus row_id,
# which the page says comes from Socioeconomic variables, so that block is run.
cohort <- readRDS("path/to/full_cohort.rds")
cohort_pnrs <- unique(cohort$pnr)
run_block_containing("row_id = row_number()", page = "socioeconomic-variables.qmd")
