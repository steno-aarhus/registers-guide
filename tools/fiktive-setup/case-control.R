# This page starts from files that Build your study population saves:
# 00_population.R (its Step 1 block) and the .rds files in path/to/. Run that
# page to make them, then clear its objects, so this page is tested on what it
# loads itself. fiktive makes both vnds and the registers that replaced it, and
# the page runs the replacement fold-out after Step 1, so 00_population.R gets
# the same migrations the saved files were made with.
run_page_first("build-study-population.qmd")
writeLines(c(
  block_code("# Step 1: the person table, migrations and residence", page = "build-study-population.qmd"),
  block_code("# 1.2 with the registers that replaced VNDS", page = "build-study-population.qmd")
), "00_population.R")
rm(list = setdiff(ls(globalenv()), c("block_code", "run_block_containing", "run_page_first")), envir = globalenv())
