# file-formats.qmd: bef is opened in a DST-only block (an E: path); the other
# blocks need an open bef, a cohort and a finished table.
library(fastreg)
library(dplyr)
bef <- read_register("bef")
cohort <- bef %>%
  filter(year == 2015) %>%
  distinct(pnr, foed_dag, koen) %>%
  collect() %>%
  mutate(index_date = as.Date("2015-01-01"))
my_table <- cohort %>% count(koen)
