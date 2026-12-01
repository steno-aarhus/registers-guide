# inspect-data.qmd continues from Phase 6 (first-extraction.qmd): bef_data and
# bef are open, lazy BEF connections.
library(fastreg)
library(dplyr)
bef_data <- read_register("bef")
bef <- read_register("bef")
