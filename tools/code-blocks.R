# code-blocks.R - pull the R code blocks out of a guide page
#
# Shared by tools/check-guide.R (parses the blocks) and tools/run-on-fiktive.R
# (runs them on synthetic data), so both scripts agree on what counts as an R
# block. Base R only.

# Returns a list of blocks: info (the fence text), code (the lines), start (the
# line number of the fence). Handles fences with 3 or more backticks, so a
# ```` block that SHOWS a ``` block does not confuse the parser.
extract_blocks <- function(lines) {
  blocks <- list()
  in_block <- FALSE
  ticks <- 0L
  info <- ""
  buf <- character()
  start <- 0L

  for (i in seq_along(lines)) {
    line <- lines[i]
    m <- regmatches(line, regexec("^(`{3,})(.*)$", line))[[1]]

    if (!in_block && length(m) == 3) {
      # Opening fence.
      in_block <- TRUE
      ticks <- nchar(m[2])
      info <- trimws(m[3])
      buf <- character()
      start <- i
      next
    }

    if (in_block) {
      # Closing fence: at least as many backticks and nothing else on the line.
      if (length(m) == 3 && nchar(m[2]) >= ticks && trimws(m[3]) == "") {
        blocks[[length(blocks) + 1L]] <- list(info = info, code = buf, start = start)
        in_block <- FALSE
        next
      }
      buf <- c(buf, line)
    }
  }
  blocks
}

# Is this an R block we should check?
# Accepts every form the fence can take: ```r, ```r {.attr}, ```{r ...},
# ```{.r ...}. Panache normalises ```{.r .no-check} to ```r {.no-check}, so both
# have to be recognised. Otherwise a block with attributes would be skipped
# silently and nobody would notice.
# Skipped if .no-check appears in the fence.
is_r_block <- function(info) {
  if (grepl("no-check", info, fixed = TRUE)) return(FALSE)
  grepl("^\\{?\\.?r\\b", info)
}
