#!/usr/bin/env Rscript

# build-contributors-list.R - the People list on the about page
#
# Asks GitHub for everyone with a commit in the repository and writes one list
# row per person to includes/_contributors-list.qmd, which about.qmd includes:
# the name linked to their commits in the repository, followed by any text
# (affiliation) and about (a sentence or two on their area) from
# includes/contributors.yml.
# People in the YAML file come first, in its order; everyone else follows in
# GitHub's order, most commits first. Bots are left out.
#
# Usage:  Rscript tools/build-contributors-list.R register-guide/registers-guide [output]
#
# Needs the yaml package and the gh command line tool; in GitHub Actions gh
# reads the token from GH_TOKEN. Writes to standard output without an output
# path. Stops with an error if GitHub does not answer.

args <- commandArgs(trailingOnly = TRUE)
repo <- args[1]
out <- if (length(args) >= 2) args[2] else ""
if (is.na(repo)) stop("give the repository, e.g. register-guide/registers-guide")

`%||%` <- function(x, y) if (is.null(x)) y else x # base R has it only from 4.4

gh <- function(...) {
  res <- suppressWarnings(system2("gh", shQuote(c("api", ...)), stdout = TRUE, stderr = FALSE))
  if (!is.null(attr(res, "status"))) stop("gh api ", paste(c(...), collapse = " "), " failed")
  res
}

people <- yaml::read_yaml("includes/contributors.yml") %||% list()
listed <- vapply(people, function(p) p$github %||% "", "")
on_github <- gh(sprintf("/repos/%s/contributors", repo), "--paginate",
                "--jq", '.[] | select(.type == "User") | .login')
people <- c(people, lapply(setdiff(on_github, listed), function(login) list(github = login)))

# Names and text are free text: keep them from being read as markdown
plain <- function(x) gsub("([][*_`<>])", "\\\\\\1", x)

row <- function(p) {
  login <- p$github
  name <- p$name
  if (is.null(name) && !is.null(login)) {
    name <- gh(sprintf("/users/%s", login), "--jq", ".name // empty")
    if (length(name) == 0 || !nzchar(name)) name <- login
  }
  if (is.null(name)) stop("an entry in includes/contributors.yml has neither github nor name")
  line <- if (is.null(login)) sprintf("**%s**", plain(name)) else
    sprintf('**[%s](https://github.com/%s/commits?author=%s "Contributions on GitHub")**',
            plain(name), repo, login)
  if (!is.null(p$text)) line <- paste0(line, ", ", plain(p$text))
  if (!is.null(p$about)) line <- paste0(line, ". ", plain(p$about))
  paste("-", line)
}

writeLines(vapply(people, row, ""), if (nzchar(out)) out else stdout())
