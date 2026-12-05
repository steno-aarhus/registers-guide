<!-- Generated from schema/registers/lpr_udtilsgh.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_UDTILSGH in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_UDTILSGH%20-%20Landspatientregistret%20-%20oplysninger%20om%20sygehus%20og%20afdeling.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| [`c_udtilsgh`](#var-lpr_udtilsgh-c_udtilsgh) | character | code | Discharged to hospital code |

**Worth knowing about the columns above:**

- []{#var-lpr_udtilsgh-c_udtilsgh}**`c_udtilsgh`:** [Codes: [Sygehuskode (LPR hospital code)](#cs-lpr_udtilsgh-sgh).]{.col-codes}

<details>
<summary>All other columns (1)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `c_udtilafd` | character | code | Discharged to department code |

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `sgh` | Not listed here - see [DST's TIMES page for SGH (value set D282170.TXT_SGH)](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/sgh) |

What these code systems are:

- []{#cs-lpr_udtilsgh-sgh}**`sgh`, Sygehuskode (LPR hospital code):** The four-digit code of a hospital in the National Patient Register before LPR3, for example 1301 Rigshospitalet. Private hospitals and clinics have codes too. Hospitals open, close and merge, so each code is valid for a period: 1303 Kommunehospitalet in Copenhagen ran until 2003, and 1309 Bispebjerg og Frederiksberg Hospitaler starts in 2013. DST's list has 840 codes, 354 of them with no end date. The department within the hospital is a separate column.

Where these values come from:

- **`sgh`:** [DST's TIMES page for SGH (value set D282170.TXT_SGH)](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/sgh).

</details>
