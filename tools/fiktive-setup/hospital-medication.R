# hospital-medication.qmd starts from `smr`, the reader's opened SMR table,
# opened with read_register(); the block itself does rename_with(tolower).
library(fastreg)
smr <- read_register("smr")
