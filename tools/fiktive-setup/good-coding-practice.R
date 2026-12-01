# good-coding-practice.qmd shows style with a made-up analysis data set
# ("data", "data.csv", data_a/data_b, covariates, prescriptions). A small one:
library(dplyr)
library(readr)
library(tableone)
library(fastreg)
set.seed(1)
n <- 200
data <- tibble(
  pnr = sprintf("%03d", seq_len(n)),
  age = sample(18:90, n, replace = TRUE),
  sex = sample(c("Male", "Female"), n, replace = TRUE),
  weight = round(rnorm(n, 80, 12)),
  height = round(rnorm(n, 1.72, 0.09), 2),
  smoking = sample(c("Never", "Former", "Current"), n, replace = TRUE),
  education = sample(c("Short", "Medium", "Long"), n, replace = TRUE),
  income = round(rnorm(n, 300000, 80000)),
  physical_activity = sample(1:4, n, replace = TRUE),
  energy_intake = round(rnorm(n, 9000, 1500)),
  alcohol = rpois(n, 7),
  operated = rbinom(n, 1, 0.3),
  outcome = rbinom(n, 1, 0.2)
) %>%
  mutate(bmi = weight / height^2)
write_csv(data, "data.csv")
covariates <- data %>% select(pnr, smoking, education)
baseline_vars <- c("age", "sex", "bmi")
data_a <- data
data_b <- data
my_data <- data
prescriptions <- read_register("lmdb") %>% select(pnr, eksd) %>% collect()
# The page shows the contents of 00_functions.R as a block and then source()s it.
writeLines(block_code("# 00_functions.R ---"), "00_functions.R")
