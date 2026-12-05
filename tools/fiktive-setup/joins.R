# joins.qmd starts from your cohort (build-study-population.qmd) and your
# extracts (the pages under extract-variables.qmd), and its first examples use
# tables the reader already has open.
library(fastreg)
library(dplyr)
cohort <- readRDS("path/to/full_cohort.rds")
hip_fracture <- readRDS("path/to/extract_hip_fracture.rds") # pnr, index_date, event_date
lpr_adm <- read_register("lpr_adm") %>% rename_with(tolower)
lpr_diag <- read_register("lpr_diag") %>% rename_with(tolower)
bef <- read_register("bef") %>% rename_with(tolower)
akm <- read_register("akm") %>% rename_with(tolower)
lpr2_dx <- lpr_adm %>% select(pnr, date_contact = d_inddto) %>% collect() %>% mutate(icd3 = "S72")
lpr3_dx <- read_register("lpr_a_kontakt") %>% select(pnr, date_contact = kont_starttidspunkt) %>%
  collect() %>% mutate(date_contact = as.Date(date_contact), icd3 = "S72")

# joins.qmd reads path/to/extract_nmi.rds, which nmi.qmd saves. nmi.qmd can run
# after joins.qmd, so make the file first if it is not there.
# Only up to that save: further down, nmi.qmd reads the file joins.qmd makes.
if (!file.exists("path/to/extract_nmi.rds")) {
  run_page_first("nmi.qmd", up_to = "path/to/extract_nmi.rds")
}
