@_default:
  just --list --unsorted

# Run all build-related recipes in the justfile
run-all: check-all format-md build-all

# Run all check-related recipes
check-all: check-spelling check-urls check-guide

# Regenerate the guide's register tables from /schema/. Run after editing YAML.
build-schema-tables:
  Rscript tools/build-schema-tables.R

# Build the search index for a LOCAL preview of "Search by meaning". The
# published site does not need this: the website build makes the index itself.
build-search-index:
  Rscript tools/build-search-index.R

# Measure how well the two searches rank: runs the queries in
# tools/search-queries.csv through "Search by meaning" and those in
# tools/variable-queries.csv through "Find a variable", each with the page's
# own script, and prints the rank of the expected place for each. A
# measurement, not a pass/fail check.
check-search: build-search-index
  node tools/search-quality.js
  node tools/variable-search-quality.js

# The weekly once-over: everything that can rot without the build noticing
check-weekly: check-guide check-urls check-spelling check-dst-overview

# Check coverage, reference type and open/closed against DST's register overview.
# DST wins: a disagreement means the schema is wrong. Needs network.
check-dst-overview:
  Rscript tools/check-dst-overview.R

# Check the guide itself: R code parses, functions exist, links + anchors, house style
# Sub-checks: just check-guide code | functions | links | style | schema
# A list, not a check: just check-guide unexplained (key code columns the guide
# does not explain)
check-guide check="all":
  Rscript tools/check-guide.R {{check}}

# Run every page's R code on synthetic data from the fiktive package and report
# per page: ran, failed or skipped. Generates the data on the first run; add
# --regenerate after a schema or fiktive change. One page: just run-on-fiktive joins.qmd
run-on-fiktive *args:
  Rscript tools/run-on-fiktive.R {{args}}

# Build the personal one-file code bundle for uploading to DST.
# LOCAL ONLY: both the script and its output live in _ignore/ (gitignored), so
# this recipe does nothing in a fresh clone. It is kept here for convenience.
build-code-examples:
  Rscript _ignore/build-code-examples.R

# Run all build-related recipes
build-all: build-contributors build-website build-readme

# List all TODO items in the repository
list-todos:
  grep -R -n \
    --exclude="*.code-snippets" \
    --exclude-dir=.quarto \
    --exclude=justfile \
    --exclude-dir=_site \
    "TODO" *

# Install the command-line tools this project uses (macOS + Homebrew)
install:
  brew install uv lychee air      # uv (tool runner), lychee (links), air (R formatter)
  uv tool install jarl-linter     # jarl (R linter); then run `uv tool update-shell` once so ~/.local/bin is on PATH

# Install the pre-commit hooks
install-precommit:
  uvx pre-commit install
  uvx pre-commit autoupdate
  uvx pre-commit run --all-files

# TODO: If you want to use the sdca-theme, we can uncomment this.
# Update (or add if not present) the Quarto sdca-theme extension
# update-quarto-theme:
#   quarto update steno-aarhus/sdca-theme --no-prompt

# Check for spelling errors in files
check-spelling:
  uvx typos --config .config/typos.toml

# Check that external URLs work (internal .qmd links: just check-guide links)
check-urls:
  lychee . \
    --config .config/lychee.toml \
    --verbose \
    --extensions md,qmd \
    --exclude "github\.com" \
    --exclude-path "_badges.qmd" \
    --exclude-path "README.md"

# Lint R code with jarl
check-r:
  uvx --from jarl-linter jarl check .

# Format the docs: markdown + R code cells (panache runs air on the R)
# PINNED ON PURPOSE. Unpinned, uvx pulls the latest panache-cli, and 3.3.0
# destroys content: formatting is not idempotent, so a second run pulls a :::
# callout into the preceding list and a third flattens the block. It also
# escapes link brackets. 3.0.2 is the same version the pre-commit hook pins and
# is verified clean on this repo. Do not drop the ==3.0.2.
format-md:
  uvx --from panache-cli==3.0.2 panache format .

# Re-build the README file from the Quarto version
build-readme:
  uvx --from quarto quarto render README.qmd --to gfm

# Generate a Quarto include file with the contributors
build-contributors:
  sh ./tools/get-contributors.sh register-guide/registers-guide > includes/_contributors.qmd
  Rscript tools/build-contributors-list.R register-guide/registers-guide includes/_contributors-list.qmd

# Build the website using Quarto
build-website:
  uvx --from quarto quarto render

# Preview the website with automatic reload on changes
preview-website:
  uvx --from quarto quarto preview

# Check for and apply updates from the template
update-from-template:
  uvx copier update --defaults

# Reset repo changes to match the template
reset-from-template:
  uvx copier recopy --defaults
