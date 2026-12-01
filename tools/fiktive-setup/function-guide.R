# function-guide.qmd is a reference page: its whole pipelines start from
# objects the reader already has. One of each, from the synthetic registers:
library(fastreg)
library(arrow)
library(dplyr)
library(lubridate)
lpr_adm <- read_register("lpr_adm") %>% rename_with(tolower)
large_register <- lpr_adm
full_cohort <- readRDS("path/to/full_cohort.rds")
cohort_pnrs <- unique(full_cohort$pnr)
my_pnrs <- cohort_pnrs
pool_pnrs <- cohort_pnrs
all_dx <- lpr_adm %>% select(pnr, date_contact = d_inddto) %>% collect()
my_object <- lpr_adm
# a small made-up data frame with the columns the mutate() examples use
df <- tibble(
  pnr = c("001", "002", "003"),
  weight = c(70, 85, 102), height = c(1.70, 1.80, 1.75), height_cm = c(170, 180, 175),
  weight_1 = c(70, 85, 102), weight_2 = c(69, 88, 99)
)
hip_fracture <- readRDS("path/to/extract_hip_fracture.rds")
