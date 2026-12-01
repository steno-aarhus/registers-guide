# formatting-tables.qmd: the DST format files are DST-only; the remaining
# examples use the reader's open registers and extracts.
library(fastreg)
library(dplyr)
bef_data <- read_register("bef")
udda <- read_register("udda")
akm_data <- read_register("akm")
