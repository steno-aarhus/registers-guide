# dst-pitfalls.qmd starts from your cohort and the registers you have open.
library(fastreg)
library(dplyr)
cohort <- readRDS("path/to/full_cohort.rds")
cohort_pnrs <- unique(cohort$pnr)
bef <- read_register("bef") %>% rename_with(tolower)
lpr_a_kontakt <- read_register("lpr_a_kontakt") %>% rename_with(tolower)
# "register_a" and "register_b": two registers that both have koen
register_a <- bef %>% select(koen) %>% collect()
register_b <- read_register("lpr_a_kontakt") %>% select(koen = borger_koen) %>% collect()
lpr_a_diagnose <- read_register("lpr_a_diagnose") %>% rename_with(tolower)
