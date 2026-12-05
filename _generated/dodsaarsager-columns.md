<!-- Generated from schema/registers/dodsaarsager.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [DODSAARSAGER in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/DODSAARSAGER%20-%20D%C3%B8ds%C3%A5rsagsregister.html)

**More in this guide:** [Pitfall: four death registers, and dodsaars stops in 2001](dst-pitfalls.qmd#death-registers).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`pnr`** | character | join key | Personal identifier |
| `doedsdato` | date | date | Date of death |
| [`doedsaarsag_tilgrundliggende`](#var-dodsaarsager-doedsaarsag_tilgrundliggende) | character | code | Underlying cause of death |
| [`doedsaarsag_kode_1`](#var-dodsaarsager-doedsaarsag_kode_1) | character | code | Cause of death, code 1 |
| [`doedsmaade_kode`](#var-dodsaarsager-doedsmaade_kode) | character | code | Manner of death |

**Worth knowing about the columns above:**

- []{#var-dodsaarsager-doedsaarsag_tilgrundliggende}**`doedsaarsag_tilgrundliggende`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}
- []{#var-dodsaarsager-doedsaarsag_kode_1}**`doedsaarsag_kode_1`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}
- []{#var-dodsaarsager-doedsmaade_kode}**`doedsmaade_kode`:** Natural death, accident, homicide or violence, suicide, or not stated. Do not reuse code written for `dodsaasg` (2002-2021) without checking: Sundhedsdatastyrelsen's two documents for this table disagree. The code sheet gives 1 natural, 2 accident, 3 homicide or violence, 4 suicide, 5 not stated and 0 not selected; the table description still gives the 2002-2021 coding, where 5 is natural death, 0 accident, 1 violence, 2 suicide and 4 not known. The description also says the manner of death is aligned with the underlying cause of death, so tabulate this column against `doedsaarsag_tilgrundliggende` on your own delivery: suicides (X60-X84) carry 4 under the first coding and 2 under the second. If you have run this check, please tell us which coding you found in the feedback box on this page (just which one, no numbers), so the guide can give the codes instead of this warning.

<details>
<summary>All other columns (34)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `doedsaarsag_liste_14_kode` | character | code | Cause group, 14-item list |
| `doedsaarsag_liste_49_kode` | character | code | Cause group, 49-item list |
| `doedssted_kode` | character | code | Place of death |
| [`dw_ek_borger`](#var-dodsaarsager-dw_ek_borger) | character | code | Citizen key |
| `flag_valideret` | character | code | Validated flag |
| `borger_alder_doedsstatus` | numeric | value |  |
| `borger_bo_kom_doedsstatus` | character | code |  |
| `borger_bo_reg_doedsstatus` | character | code |  |
| `borger_koen_doedsstatus` | character | code |  |
| `cprtjek` | character | code |  |
| `cprtype` | character | code |  |
| `doedsaarsag_gruppering_a_kode` | character | code |  |
| `doedsaarsag_gruppering_b_kode` | character | code |  |
| [`doedsaarsag_kode_2`](#var-dodsaarsager-doedsaarsag_kode_2) | character | code |  |
| [`doedsaarsag_kode_3`](#var-dodsaarsager-doedsaarsag_kode_3) | character | code |  |
| [`doedsaarsag_kode_4`](#var-dodsaarsager-doedsaarsag_kode_4) | character | code |  |
| [`doedsaarsag_kode_a`](#var-dodsaarsager-doedsaarsag_kode_a) | character | code |  |
| [`doedsaarsag_kode_b`](#var-dodsaarsager-doedsaarsag_kode_b) | character | code |  |
| [`doedsaarsag_kode_c`](#var-dodsaarsager-doedsaarsag_kode_c) | character | code |  |
| [`doedsaarsag_kode_d`](#var-dodsaarsager-doedsaarsag_kode_d) | character | code |  |
| `doedsstatusdato` | date | date |  |
| `doedssted_praecisering_kode` | character | code |  |
| `doedstidspunkt` | date | date |  |
| `findedato` | date | date |  |
| `findested_kode` | character | code |  |
| `findested_praecisering_kode` | character | code |  |
| `findetidspunkt` | date | date |  |
| `haendelsessted_kode` | character | code |  |
| `hospice` | character | code |  |
| `laegefunktion_kode` | character | code |  |
| `obduktionstype_kode` | character | code |  |
| `sygehus_org_reg` | character | code |  |
| `sygehus_shaksghkode` | character | code |  |
| `sygehus_sorkode` | character | code |  |

- []{#var-dodsaarsager-dw_ek_borger}**`dw_ek_borger`:** An LPR3-style surrogate key alongside pnr. Not present in the two older cause-of-death registers.
- []{#var-dodsaarsager-doedsaarsag_kode_2}**`doedsaarsag_kode_2`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}
- []{#var-dodsaarsager-doedsaarsag_kode_3}**`doedsaarsag_kode_3`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}
- []{#var-dodsaarsager-doedsaarsag_kode_4}**`doedsaarsag_kode_4`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}
- []{#var-dodsaarsager-doedsaarsag_kode_a}**`doedsaarsag_kode_a`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}
- []{#var-dodsaarsager-doedsaarsag_kode_b}**`doedsaarsag_kode_b`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}
- []{#var-dodsaarsager-doedsaarsag_kode_c}**`doedsaarsag_kode_c`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}
- []{#var-dodsaarsager-doedsaarsag_kode_d}**`doedsaarsag_kode_d`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaarsager-icd10).]{.col-codes}

</details>

*DST publishes no labels for 10 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

*No published source gives a data type for 39 of these 39 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |

What these code systems are:

- []{#cs-dodsaarsager-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).

</details>
