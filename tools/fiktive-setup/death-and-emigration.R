# death-and-emigration.qmd: the block for the registers that replaced VNDS
# reuses `migrations` from Build your study population, so that block is run.
run_block_containing('migrations <- read_register("vnds")', page = "build-study-population.qmd")
