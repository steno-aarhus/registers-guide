# time-varying.qmd: df is the analysis-ready dataset (Phase 12, saved by
# joins.qmd) and measurements are repeated measurements: pnr, meas_date, value.
# The page's base is "one row per person"; the matched cohort can repeat a pnr
# (matching with replacement), so keep one row per pnr here.
library(dplyr)
df <- readRDS("path/to/analysis.rds") %>% distinct(pnr, .keep_all = TRUE)
set.seed(1)
measurements <- df %>%
  select(pnr, index_date) %>%
  slice(rep(seq_len(n()), each = 3)) %>%
  mutate(meas_date = index_date + sample(-200:900, n(), replace = TRUE),
         value = round(rnorm(n(), 7, 1), 1)) %>%
  select(pnr, meas_date, value)
