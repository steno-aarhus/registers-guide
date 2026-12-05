# time-varying.qmd reads the analysis-ready dataset (saved by joins.qmd) itself.
# measurements are the reader's repeated measurements: pnr, meas_date, value.
library(dplyr)
set.seed(1)
measurements <- readRDS("path/to/analysis.rds") %>%
  distinct(pnr, index_date) %>%
  slice(rep(seq_len(n()), each = 3)) %>%
  mutate(meas_date = index_date + sample(-200:900, n(), replace = TRUE),
         value = round(rnorm(n(), 7, 1), 1)) %>%
  select(pnr, meas_date, value)
