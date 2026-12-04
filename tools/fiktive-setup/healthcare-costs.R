# healthcare-costs.qmd starts from your cohort (pnr, index_date, censor_date)
# and a price index you download from StatBank PRIS8.
# The cohort: the analysis dataset from joins.qmd when it exists (Analysing
# costs runs this page after it). When this page runs before joins.qmd, it is
# the cohort from comparison-cohort.qmd with the study end as censor_date.
library(dplyr)
cohort <- if (file.exists("path/to/analysis.rds")) {
  readRDS("path/to/analysis.rds")
} else {
  readRDS("path/to/full_cohort.rds") %>% mutate(censor_date = as.Date("2023-12-31"))
}
# A made-up index stands in for PRIS8: 100 in every year, so no price change.
write.csv(data.frame(year = 2015:2026, index = 100), "path/to/price_index.csv", row.names = FALSE)
