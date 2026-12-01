# packages-overview.qmd shows each package on "your cohort" and the extracts
# its functions take. One cohort with every column the examples name, built
# from the analysis dataset (joins.qmd), and small extracts from the registers.
library(fastreg)
library(dplyr)
set.seed(1)
birth <- read_register("bef") %>% distinct(pnr, foed_dag) %>% collect() %>%
  distinct(pnr, .keep_all = TRUE)
cohort <- readRDS("path/to/analysis.rds") %>%
  left_join(birth, by = "pnr") %>%
  transmute(
    pnr, index_date, age, sex, occupation_cat,
    # fiktive rarely gives anyone an NMI condition, so nearly every score is 0
    # and a model cannot estimate it; add spread so the examples have a covariate
    nmi = coalesce(nmi, 0) + rpois(n(), 3),
    exposed = exposure, group = factor(exposure),
    inn = index_date, out = censor_date, event = outcome,
    time = followup_years, status = status_code,
    birth_date = foed_dag, koen = sex, birth_year = format(foed_dag, "%Y"),
    event_date = if_else(outcome == 1, censor_date, as.Date(NA)), end_date = censor_date
  ) %>%
  distinct(pnr, .keep_all = TRUE) # the examples take one row per person
lmdb_data <- read_register("lmdb") %>%
  select(pnr, eksd, atc, strnum, packsize, apk) %>%
  collect() %>%
  # fiktive's strengths are random numbers; give metformin real ones (mg)
  mutate(strnum = if_else(atc == "A10BA02", sample(c(500, 850, 1000), n(), replace = TRUE), strnum)) %>%
  mutate(trimester_1 = rbinom(n(), 1, 0.5), trimester_2 = rbinom(n(), 1, 0.5),
         trimester_3 = rbinom(n(), 1, 0.5))
lpr_contacts <- read_register("lpr_adm") %>% select(pnr, d_inddto, d_uddto) %>% collect()
lpr_diag_data <- read_register("lpr_adm") %>%
  select(pnr, recnum, d_inddto) %>%
  inner_join(read_register("lpr_diag") %>% select(recnum, c_diag), by = "recnum") %>%
  collect() %>%
  inner_join(cohort %>% select(pnr, index_date), by = "pnr")
faik_linked <- read_register("bef") %>%
  distinct(pnr, familie_id, year) %>%
  inner_join(read_register("faik") %>% distinct(familie_id, year, famaekvivadisp_13),
             by = c("familie_id", "year")) %>%
  select(pnr, year, famaekvivadisp_13) %>%
  collect()
my_extract <- cohort
# A made-up family of four for kinship2: two parents and their two children.
family <- tibble(pnr = c("p1", "p2", "c1", "c2"), pnr_father = c(NA, NA, "p1", "p1"),
                 pnr_mother = c(NA, NA, "p2", "p2"), koen = c(1, 2, 1, 2))
# dataReporter will not overwrite the report from an earlier run
unlink(c("dataReporter_my_extract.Rmd", "dataReporter_my_extract.html"))
