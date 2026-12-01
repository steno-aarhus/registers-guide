# long-wide.qmd: "bef is a table in R here (fetched with collect())".
library(fastreg)
library(dplyr)
bef <- read_register("bef") %>% collect()
cohort <- readRDS("path/to/full_cohort.rds")
all_dx <- readRDS("path/to/all_dx.rds") # saved by extract-from-lpr.qmd
vnds <- read_register("vnds") %>% rename_with(tolower) %>% collect()
# df_long: repeated measurements, one row per person and time point
df_long <- tibble(pnr = rep(c("001", "002"), each = 2), timepoint = rep(c("weight_baseline", "weight_6mo"), 2),
                  weight = c(80, 78, 95, 97))
