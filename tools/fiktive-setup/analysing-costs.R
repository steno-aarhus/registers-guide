# analysing-costs.qmd starts from "one row per person: the summed cost" over
# follow-up, with followup_years, exposure and covariates, and from
# costs_by_year (one row per person and year of follow-up). Here the cost is
# the hospital cost from Healthcare costs (DRG tariffs, the only cost domain
# fiktive has), run first in this session.
library(dplyr)
run_page_first("healthcare-costs.qmd")
df <- cohort %>% mutate(cost = hospital_cost)
saveRDS(df, "path/to/cost_analysis.rds")
costs_by_year <- courses %>%
  inner_join(cohort %>% select(pnr, index_date, censor_date), by = "pnr") %>%
  filter(course_end > index_date, course_end <= censor_date) %>%
  mutate(year_since_start = floor(as.numeric(course_end - index_date) / 365.25)) %>%
  group_by(pnr, year_since_start) %>%
  summarise(cost_real = sum(cost), .groups = "drop")
