# figures.qmd: `model` is "a fitted regression model, e.g. coxph()".
library(survival)
model <- coxph(Surv(time_days, outcome) ~ exposure + age + sex, data = readRDS("path/to/analysis.rds"))
