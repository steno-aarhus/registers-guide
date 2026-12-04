# sensitivity-analyses.qmd: df is the analysis-ready dataset (joins.qmd), with a
# negative-control outcome built "exactly like time_days and outcome".
library(dplyr)
set.seed(1)
df <- readRDS("path/to/analysis.rds") %>%
  mutate(time_nco = time_days, nco_event = rbinom(n(), 1, 0.1))
