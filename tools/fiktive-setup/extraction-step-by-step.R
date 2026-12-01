# extraction-step-by-step.qmd talks about "a large register", "your register"
# and "my_object" without making them.
library(fastreg)
library(arrow)
large_register <- read_register("bef")
register <- read_register("lpr_diag")
my_object <- read_register("bef")
