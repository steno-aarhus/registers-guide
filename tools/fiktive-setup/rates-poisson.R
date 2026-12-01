# rates-poisson.qmd: df_agg is "one row per group, outcome = number of events,
# followup_years = person-years", made here from the analysis dataset.
library(dplyr)
df_agg <- readRDS("path/to/analysis.rds") %>%
  mutate(age = 10 * round(age / 10)) %>%
  group_by(exposure, age, sex) %>%
  summarise(outcome = sum(outcome), followup_years = sum(followup_years), .groups = "drop")
