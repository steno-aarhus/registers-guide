# regression.qmd: cc is the matched case-control dataset (Case-control page):
# case (0/1), exposure, covariates and match_id. A made-up one from the
# analysis dataset: sets of one case and four controls.
library(dplyr)
set.seed(1)
cc <- readRDS("path/to/analysis.rds") %>%
  mutate(match_id = (row_number() - 1) %/% 5 + 1, case = as.integer(row_number() %% 5 == 1),
         education = education_cat)
