#!/usr/bin/env Rscript

# run-on-fiktive.R - run the guide's R code on synthetic data
#
# The about page says the code examples have been run on synthetic data from
# the fiktive package. This script is how that is checked:
#
#   1. Generate fictitious registers with fiktive, from the guide's own schema/,
#      and write them as parquet in the layout fastreg::read_register() reads
#      (<register>/year=YYYY/part-0.parquet).
#   2. Run every page's ```r blocks in order, top to bottom, the way a reader
#      would paste them into a script. Pages run in the order of the menu
#      (_quarto.yml), after the few pages listed in RUN_FIRST below, each in a
#      fresh R session but all in one shared working folder, so a file one
#      page saves (saveRDS(x, "path/to/x.rds")) is there when a later page
#      reads it, as on a real project.
#   3. Report per page: ran, failed (first failing block and its error) or
#      skipped (with the reason).
#
# Usage:  Rscript tools/run-on-fiktive.R [page.qmd ...] [--regenerate]
#         just run-on-fiktive
#
# The data are generated once into _ignore/fiktive-registers/ (gitignored) and
# reused; --regenerate makes them again (needed after a schema or fiktive
# change). The shared working folder is _ignore/fiktive-work/. A full run
# empties it first; a run of single pages keeps it, so after one full run a
# single page can be run again on its own. Needs fiktive,
# fastreg, arrow and callr, plus the packages the pages themselves load.
#
# Setup files: many pages start from something the reader already has ("births
# = your mfr table", "cohort = your study population"). For those pages,
# tools/fiktive-setup/<page>.R makes that object from the synthetic registers
# and runs before the page's own blocks. A setup file only makes what the page
# says the reader has; it never changes or replaces the page's code. When a page
# uses something before it shows it (a function defined further down), the
# setup can run that block first with run_block_containing("<text in it>"),
# also from another page: run_block_containing("<text>", page = "page.qmd").
# block_code("<text>") gives the block's code, e.g. to write a file the page
# then source()s.
# When a page continues from another page in the same R session ("your cohort,
# saved on Comparison cohort"), the setup can run that page first with
# run_page_first("page.qmd"), or only up to the block that contains some text:
# up_to = "<text>". skip = "<text>" leaves out the blocks that contain it.
#
# What the runner does NOT run:
#   - Pseudocode marked ```{.r .no-check} (same rule as check-guide).
#   - Blocks marked ```{.r .dst-only}: real R that needs something only DST's
#     machines have (the E: drive, DST's SAS format catalogue).
#   - Blocks marked ```{.r .fragment}: a piece of code shown on its own, such
#     as one mutate() line out of a pipeline, that is not meant to run by
#     itself. check-guide still parses both kinds.
#   - Lines that install packages (install.packages, remotes::, pak::) are
#     commented out: they need the internet and change the library, and they
#     are not what is being tested.
#   - A page stops at its first failing block, because later blocks usually
#     need the objects the failing one should have made.
#
# Synthetic data only show that the code runs and the joins match. The numbers
# it produces say nothing about the real registers.

suppressPackageStartupMessages({
  library(fiktive)
  library(callr)
})

ROOT <- normalizePath(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), ".."))
if (is.na(ROOT) || !dir.exists(ROOT)) ROOT <- getwd()
source(file.path(ROOT, "tools", "code-blocks.R"))

DATA_DIR <- file.path(ROOT, "_ignore", "fiktive-registers")
WORK_DIR <- file.path(ROOT, "_ignore", "fiktive-work")
SETUP_DIR <- file.path(ROOT, "tools", "fiktive-setup")

# Settings for the synthetic data. Changing any of them changes the data.
SEED <- 2026
N_PEOPLE <- 2000
# From 1977, when LPR2 starts, so code that reads diagnoses from before 1994
# meets ICD-8 as it would in a real delivery. fiktive draws ICD-8 from
# Sundhedsdatastyrelsen's list, which it downloads only when asked (see
# generate_data() below).
FROM <- as.Date("1977-01-01")
TO <- as.Date("2023-12-31")

# The codes the guide's examples look for. fiktive draws codes evenly from the
# whole code list (all of SKS, all of ATC), so a given code almost never occurs
# and an example that looks for hip fractures would find none. After
# generating, this share of the rows in each column gets one of these codes
# instead. Nothing else in the data changes.
EXAMPLE_CODES <- list(
  diagnoses = list(
    columns = c("lpr_diag.c_diag", "lpr_a_diagnose.diag_kode", "uaf_diag.c_diag", "t_psyk_diag.c_diag"),
    codes = c("DS720", "DS721", "DE100", "DE110", "DE119", "DI210", "DI219", "DI250"), # hip fracture, diabetes, IHD
    # The same conditions in ICD-8, for rows from before 1994, all valid from
    # 1977 to 1993 in Sundhedsdatastyrelsen's list: 82000 and 82001 hip
    # fracture, 25000 and 25009 diabetes (non-insulin-dependent only from
    # 1987), 41099 acute myocardial infarction, 41399 angina pectoris.
    icd8_codes = c("82000", "82001", "25000", "25009", "41099", "41399"),
    share = 0.15
  ),
  procedures = list(
    columns = c("lpr_sksopr.c_opr", "lpr_a_procregistrering.proc_kode"),
    codes = c("KJDF10", "KJDF11", "KJDF40", "KJDF41"), # bariatric surgery
    share = 0.10
  ),
  drugs = list(
    columns = c("lmdb.atc"),
    codes = c("A10BA02", "A10BJ06", "C10AA01", "C09AA02", "N02BE01", "M01AE01"),
    share = 0.30
  )
)

# Seconds a single page may take before it counts as failed.
PAGE_TIMEOUT <- 600

# 1. Synthetic registers -------------------------------------------------------

# fastreg reads a register as a dataset partitioned by year=YYYY, like the
# converted DST deliveries. fiktive's tables have no year column, so the year of
# the row's first date column is used (rows without a date go in the last
# year of the window). DST delivers the DRG tables one file per tariff year,
# which for 2021 on is the activity year, so those use aktivitetsaar.
add_year <- function(tbl) {
  if ("year" %in% names(tbl)) return(tbl)
  if ("aktivitetsaar" %in% names(tbl)) {
    tbl$year <- as.integer(tbl$aktivitetsaar)
    return(tbl)
  }
  date_cols <- names(tbl)[vapply(tbl, inherits, logical(1), what = "Date")]
  year <- if (length(date_cols)) as.integer(format(tbl[[date_cols[1]]], "%Y")) else NA_integer_
  year[is.na(year)] <- as.integer(format(TO, "%Y"))
  tbl$year <- year
  tbl
}

generate_data <- function() {
  cat("Generating synthetic registers into ", DATA_DIR, "\n", sep = "")
  unlink(DATA_DIR, recursive = TRUE)
  dir.create(DATA_DIR, recursive = TRUE)

  schema <- load_registers_schema(source = file.path(ROOT, "schema"))
  # Lets fiktive download Sundhedsdatastyrelsen's ICD-8 list (the url in
  # schema/code-systems/icd8.yaml) into its cache; without it, years before
  # 1994 stop with a SCHEMA GAP.
  options(fiktive.fetch_icd8 = TRUE)
  pop <- generate_background_population(N_PEOPLE, seed = SEED, schema = schema)

  # Every register in the schema is tried; the ones fiktive cannot make yet are
  # listed, so a page that reads one of them fails with a clear reason.
  ids <- sort(names(schema$registers))
  set.seed(SEED) # for the example codes below
  made <- character()
  not_made <- character()
  for (id in ids) {
    tbl <- tryCatch(
      generate_register(id, pop, schema, from = FROM, to = TO, seed = SEED),
      error = function(e) conditionMessage(e)
    )
    if (is.character(tbl)) {
      not_made[id] <- sub("\n.*$", "", tbl)
      next
    }
    if (nrow(tbl) == 0) {
      not_made[id] <- "fiktive made 0 rows"
      next
    }
    for (ex in EXAMPLE_CODES) {
      for (col in sub("^.*\\.", "", ex$columns[startsWith(ex$columns, paste0(id, "."))])) {
        rows <- stats::runif(nrow(tbl)) < ex$share
        # A diagnosis column holds ICD-8 before 1994 and ICD-10 (with a D in
        # front) after, as fiktive drew it, so an example code replaces a code
        # of its own kind: an ICD-10 code in 1985 would be a row no real
        # delivery has.
        if (!is.null(ex$icd8_codes)) {
          icd8 <- rows & !is.na(tbl[[col]]) & !startsWith(tbl[[col]], "D")
          tbl[[col]][icd8] <- sample(ex$icd8_codes, sum(icd8), replace = TRUE)
          rows <- rows & !icd8
        }
        tbl[[col]][rows] <- sample(ex$codes, sum(rows), replace = TRUE)
      }
    }
    write_register(add_year(tbl), file.path(DATA_DIR, id), format = "parquet", hive_year = TRUE)
    made <- c(made, id)
  }
  writeLines(made, file.path(DATA_DIR, "_made.txt"))
  writeLines(paste0(names(not_made), ": ", not_made), file.path(DATA_DIR, "_not_made.txt"))
  cat("Made ", length(made), " registers; fiktive cannot make ", length(not_made),
      " (see _ignore/fiktive-registers/_not_made.txt).\n", sep = "")
}

# 2. Run one page --------------------------------------------------------------

# Runs inside a fresh R process (callr), so one page's library() calls and
# objects cannot leak into the next. Returns how far the page got.
run_page_blocks <- function(blocks, setup, data_dir, work_dir, root) {
  Sys.setenv(LANGUAGE = "en") # error messages in English, whatever the computer's language
  setwd(work_dir)
  options(
    fastreg.project_rawdata_dir = data_dir,
    fastreg.project_workdata_dir = data_dir,
    width = 120
  )
  grDevices::pdf(NULL) # figures are drawn but not shown or saved

  run <- function(code) {
    code <- sub("^(\\s*)(install\\.packages|remotes::|pak::)", "\\1# \\2", code)
    tryCatch(
      {
        utils::capture.output(eval(parse(text = code), envir = globalenv()), type = "output")
        NULL
      },
      error = function(e) conditionMessage(e)
    )
  }

  # For setup files: the code of the block that contains `pattern`, from this
  # page or from another page; run_block_containing() runs it
  # ("get_lpr_diagnoses() is the helper from the page Extract from LPR").
  assign("block_code", function(pattern, page = NULL) {
    from <- blocks
    if (!is.null(page)) {
      source(file.path(root, "tools", "code-blocks.R"), local = TRUE)
      from <- extract_blocks(readLines(file.path(root, page), warn = FALSE))
    }
    hit <- Filter(function(b) any(grepl(pattern, b$code, fixed = TRUE)), from)
    if (length(hit) != 1) stop("block_code(): ", length(hit), " blocks match '", pattern, "'")
    hit[[1]]$code
  }, envir = globalenv())
  assign("run_block_containing", function(pattern, page = NULL) {
    eval(parse(text = block_code(pattern, page)), envir = globalenv())
  }, envir = globalenv())

  # For setup files: run all of another page's blocks (and its own setup) first.
  # skip: leave out the blocks that contain this text, e.g. the second of two
  # alternative examples, which would otherwise overwrite the first one's objects.
  assign("run_page_first", function(page, up_to = NULL, skip = NULL) {
    source(file.path(root, "tools", "code-blocks.R"), local = TRUE)
    other_setup <- file.path(root, "tools", "fiktive-setup", sub("\\.qmd$", ".R", page))
    if (file.exists(other_setup)) eval(parse(other_setup), envir = globalenv())
    for (b in extract_blocks(readLines(file.path(root, page), warn = FALSE))) {
      if (!is.null(skip) && any(grepl(skip, b$code, fixed = TRUE))) next
      if (is_r_block(b$info) && !grepl("dst-only|fragment", b$info)) {
        eval(parse(text = b$code), envir = globalenv())
        # up_to: stop after the block that contains this text
        if (!is.null(up_to) && any(grepl(up_to, b$code, fixed = TRUE))) break
      }
    }
  }, envir = globalenv())

  if (!is.null(setup)) {
    err <- run(setup)
    if (!is.null(err)) {
      return(list(status = "failed", line = NA_integer_, n_ran = 0L, error = paste("setup:", err)))
    }
  }
  for (i in seq_along(blocks)) {
    err <- run(blocks[[i]]$code)
    if (!is.null(err)) {
      return(list(status = "failed", line = blocks[[i]]$start, n_ran = i - 1L, error = err))
    }
  }
  list(status = "ran", line = NA_integer_, n_ran = length(blocks), error = "")
}

run_page <- function(page) {
  lines <- readLines(file.path(ROOT, page), warn = FALSE)
  r_blocks <- Filter(function(b) is_r_block(b$info), extract_blocks(lines))
  not_run <- vapply(r_blocks, function(b) grepl("dst-only|fragment", b$info), logical(1))
  blocks <- r_blocks[!not_run]

  setup_file <- file.path(SETUP_DIR, sub("\\.qmd$", ".R", page))
  setup <- if (file.exists(setup_file)) readLines(setup_file, warn = FALSE) else NULL

  row <- function(status, n_ran = 0L, line = NA_integer_, note = "") {
    data.frame(
      page = page, status = status, blocks = length(blocks), ran = n_ran,
      not_run = sum(not_run), setup = !is.null(setup), line = line, note = note,
      stringsAsFactors = FALSE
    )
  }

  if (!length(blocks)) {
    return(row("skipped", note = if (any(not_run)) "only DST-only or fragment blocks" else "no R blocks"))
  }

  res <- tryCatch(
    callr::r(
      run_page_blocks,
      args = list(blocks = blocks, setup = setup, data_dir = DATA_DIR, work_dir = WORK_DIR, root = ROOT),
      timeout = PAGE_TIMEOUT
    ),
    error = function(e) {
      list(status = "failed", line = NA_integer_, n_ran = NA_integer_,
           error = paste("runner:", conditionMessage(e)))
    }
  )
  err <- gsub("\\s+", " ", res$error)
  row(res$status, n_ran = res$n_ran, line = res$line, note = substr(err, 1, 160))
}

# Pages that save a file another page reads, in the order they have to run.
# They run first. The menu is ordered for the reader, so it cannot be relied
# on to put the page that saves a file before the pages that read it: Extract
# from LPR comes before Comparison cohort in the guide, but its examples need
# a cohort to exist. Two pages save path/to/full_cohort.rds: File types saves
# a small example cohort to show saveRDS(), and Comparison cohort saves the
# real one. File types must run first, or its example would replace the real
# cohort for every page after it.
RUN_FIRST <- c(
  "file-formats.qmd",            # an example cohort, saved as full_cohort.rds
  "first-extraction.qmd",        # synth_data/bef and lpr_adm
  "extract-from-lpr.qmd",        # all_dx.rds, extract_hip_fracture.rds
  # These two save full_cohort.rds for their own design (no comparison group,
  # case-control). They run before Comparison cohort for the same reason as
  # File types: the pages after them read the matched cohort.
  "build-study-population.qmd",
  "case-control.qmd",
  "comparison-cohort.qmd",       # the real full_cohort.rds, read by most pages
  "outcomes.qmd",                # extract_hip_fracture.rds
  "death-and-emigration.qmd",    # extract_death.rds, extract_emigration.rds
  "socioeconomic-variables.qmd", # extract_ses.rds
  "joins.qmd"                    # analysis.rds, read by the analysis pages
)

# RUN_FIRST, then every other page in the order of the menu in _quarto.yml.
# Pages not in the menu (about.qmd) go last.
pages_in_order <- function() {
  yml <- readLines(file.path(ROOT, "_quarto.yml"), warn = FALSE)
  # Only the menu counts. The top bar above it names three look-up pages, and
  # reading the whole file would put those first.
  yml <- yml[grep("^  sidebar:", yml):grep("^  page-footer:", yml)]
  in_menu <- unique(unlist(regmatches(yml, gregexpr("[a-z0-9-]+\\.qmd", yml))))
  all_pages <- setdiff(basename(list.files(ROOT, pattern = "\\.qmd$")), c("README.qmd", "404.qmd"))
  ordered <- c(intersect(in_menu, all_pages), setdiff(all_pages, in_menu))
  c(RUN_FIRST, setdiff(ordered, RUN_FIRST))
}

# 3. Run -----------------------------------------------------------------------

args <- commandArgs(trailingOnly = TRUE)
regenerate <- "--regenerate" %in% args
pages <- setdiff(args, "--regenerate")
# A full run starts from an empty working folder, so no page can pass only
# because of a file an earlier run left behind. A run of single pages keeps
# the folder: those pages need what the full run saved.
if (!length(pages)) {
  unlink(WORK_DIR, recursive = TRUE)
  pages <- pages_in_order()
}

if (regenerate || !file.exists(file.path(DATA_DIR, "_made.txt"))) generate_data()

# Folders the pages save into: saveRDS(x, "path/to/x.rds"), output/, datasets/.
for (d in c("path/to", "output", "datasets", "synth_data")) {
  dir.create(file.path(WORK_DIR, d), recursive = TRUE, showWarnings = FALSE)
}
# Pages that open the parquet files themselves use placeholder folders:
# "path/to/parquet-registers/<register>/" or "path/to/<register>/". Point both
# at the synthetic registers.
links <- c("parquet-registers" = DATA_DIR)
for (id in readLines(file.path(DATA_DIR, "_made.txt"))) links[id] <- file.path(DATA_DIR, id)
for (nm in names(links)) {
  link <- file.path(WORK_DIR, "path/to", nm)
  if (!file.exists(link)) file.symlink(links[[nm]], link)
}

results <- do.call(rbind, lapply(pages, function(p) {
  cat("Running ", p, " ...\n", sep = "")
  run_page(p)
}))

cat("\n")
print(results[, c("page", "status", "blocks", "ran", "not_run", "setup", "line", "note")],
      right = FALSE, row.names = FALSE)
cat("\n", sum(results$status == "ran"), " ran, ",
    sum(results$status == "failed"), " failed, ",
    sum(results$status == "skipped"), " skipped.\n", sep = "")

write.csv(results, file.path(ROOT, "_ignore", "run-on-fiktive.csv"), row.names = FALSE)
if (any(results$status == "failed")) quit(status = 1)
