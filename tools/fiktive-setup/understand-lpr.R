# understand-lpr.qmd starts from extracts the reader already has: lpr_adm,
# lpr_diag and lpr3_k (lpr_a_kontakt) fetched into R, and all_dx (diagnoses
# with a contact date, as built in extract-from-lpr.qmd).
library(fastreg)
library(dplyr)
lpr_adm <- read_register("lpr_adm") %>% collect()
lpr_diag <- read_register("lpr_diag") %>% collect()
lpr3_k <- read_register("lpr_a_kontakt") %>% collect()
all_dx <- lpr_adm %>% select(pnr, date_contact = d_inddto)
