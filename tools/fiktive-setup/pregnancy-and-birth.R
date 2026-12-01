# pregnancy-and-birth.qmd starts from things the reader already has:
#   ref         "one row per sex and completed week, from the chart you chose"
#   index_dates "cpr_moder, index_date (start of follow-up for each woman)"
library(fastreg)
library(dplyr)
mfr <- read_register("mfr") %>% rename_with(tolower) %>% select(cpr_moder, koen_barn) %>% collect()

# A made-up birth-weight chart (grams): any sex coding works, as long as ref
# uses the same one as births, so the sexes are taken from the register itself.
ref <- expand.grid(koen_barn = unique(mfr$koen_barn), ga_weeks = 22:44,
                   stringsAsFactors = FALSE) %>%
  mutate(p10 = 100 * ga_weeks - 1300, p90 = 100 * ga_weeks - 300)

index_dates <- mfr %>%
  distinct(cpr_moder) %>%
  mutate(index_date = as.Date("1997-01-01"))
