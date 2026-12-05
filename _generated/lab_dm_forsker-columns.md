<!-- Generated from schema/registers/lab_dm_forsker.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LAB_DM_FORSKER in Sundhedsdatastyrelsen's documentation](https://sundhedsdatastyrelsen.dk/data-og-registre/nationale-sundhedsregistre/laboratoriedatabasen)

**More in this guide:** [Laboratory results: extract results for your cohort](laboratory-results.qmd#the-pattern).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`patient_cpr`](#var-lab_dm_forsker-patient_cpr)** | character | join key | Personal identifier |
| [`samplingdate`](#var-lab_dm_forsker-samplingdate) | date | date | Sampling date |
| [`analysiscode`](#var-lab_dm_forsker-analysiscode) | character | code | Analyte code |
| [`value`](#var-lab_dm_forsker-value) | character | value | Result |
| [`unit`](#var-lab_dm_forsker-unit) | character | code | Unit |

**Worth knowing about the columns above:**

- []{#var-lab_dm_forsker-patient_cpr}**`patient_cpr`:** Results carrying only a replacement CPR number are filtered out before the research table is built, so every row here has a real personal identifier. The narrower `laboratorieproevesvar` table calls this column `cprnummer`.
- []{#var-lab_dm_forsker-samplingdate}**`samplingdate`:** When the sample was taken, not when the result was reported. This guide previously called the column `samplingdato`, which does not exist.
- []{#var-lab_dm_forsker-analysiscode}**`analysiscode`:** Which analysis was done, coded in NPU or the Danish DNK terminology. This is the column the guide used to call `npu`, which does not exist. Only NPU- and DNK-coded results reach the research table, about 95 per cent of all results: anything coded with a laboratory's own local code is absent.
- []{#var-lab_dm_forsker-value}**`value`:** Text, not a number. Alongside numeric results the table holds a fixed set of words, among them POSITIV, NEG, NORMALT, IKKE PÅVIST, EJ PÅVIST, INGEN VÆKST, FORHØJET and the blood-type codes, some with a full stop and some with a garbled Å (SDS's documentation, version 4, pages 3 and 8). as.numeric() turns every one of those into NA without warning, which drops exactly the samples where something was found. The narrower `laboratorieproevesvar` table calls this column `samplevalue`. See: [Laboratory results: value is text, convert with care](laboratory-results.qmd#value-is-text).
- []{#var-lab_dm_forsker-unit}**`unit`:** Never compare values across laboratories without checking this. Different equipment and sample material mean the same analyte code can need different interpretation, within one laboratory over time as well.

<details>
<summary>All other columns (9)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`samplingtime`](#var-lab_dm_forsker-samplingtime) | character | value | Sampling time |
| [`resulttype`](#var-lab_dm_forsker-resulttype) | character | code | Result type |
| [`laboratorium_idcode`](#var-lab_dm_forsker-laboratorium_idcode) | character | code | Laboratory identifier |
| `referenceinterval_lowerlimit` | character | value | Reference interval, lower limit |
| `referenceinterval_upperlimit` | character | value | Reference interval, upper limit |
| [`resultvalidation`](#var-lab_dm_forsker-resultvalidation) | character | code | Result validation |
| `rekvirent_id` | character | code | Requester identifier |
| `rekvirent_idtype` | character | code | Requester identifier type |
| [`operator`](#var-lab_dm_forsker-operator) | character | code | Operator |

- []{#var-lab_dm_forsker-samplingtime}**`samplingtime`:** Not in the narrower `lab_forsker` table.
- []{#var-lab_dm_forsker-resulttype}**`resulttype`:** Whether the result is numeric or alphanumeric. Use it to split the two before converting anything.
- []{#var-lab_dm_forsker-laboratorium_idcode}**`laboratorium_idcode`:** A MedCom laboratory code. Coverage starts at different dates per laboratory, so this column is what tells you whether a gap in a series is clinical or administrative.
- []{#var-lab_dm_forsker-resultvalidation}**`resultvalidation`:** Not in the narrower `lab_forsker` table.
- []{#var-lab_dm_forsker-operator}**`operator`:** Carries the "less than" or "greater than" sign when a result is reported as below or above a detection limit. Ignoring it turns a censored value into an exact one.

</details>

*No published source gives a data type for 13 of these 14 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `patient_cpr`.

**Joins to other registers:**

- `patient_cpr` joins to **BEF** (many-to-one).
