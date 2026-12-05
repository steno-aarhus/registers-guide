# comparison-cohort.qmd continues from build-study-population.qmd in the same
# R session: exposed, exp_lpr2, exp_lpr3, diagnoses and OUTCOME_CODES
# come from there.
# Example B (exposure by diagnosis) is skipped: it would replace the
# bariatric-surgery `exposed` from Example A, while exp_dt on this page is
# built from Example A's exp_lpr2 and exp_lpr3. The exposed would then have no
# exposure date and could be drawn as their own comparison person.
run_page_first("build-study-population.qmd",
               skip = "Step 2B: identify the exposed via ICD diagnosis")
