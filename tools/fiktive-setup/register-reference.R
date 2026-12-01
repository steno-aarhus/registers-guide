# register-reference.qmd: its examples use registers the reader has open
# (dod and others), shown one at a time.
library(fastreg)
library(dplyr)
dod <- read_register("dod") %>% rename_with(tolower)
dodsaars <- read_register("dodsaars") %>% rename_with(tolower)
# "your SKS codes"
MY_CODES <- c("KJDF10", "KJDF11")
SKS_CODES <- MY_CODES
