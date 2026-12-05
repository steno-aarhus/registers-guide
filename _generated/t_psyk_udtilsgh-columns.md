<!-- Generated from schema/registers/t_psyk_udtilsgh.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [T_PSYK_UDTILSGH in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| [`c_udtilsgh`](#var-t_psyk_udtilsgh-c_udtilsgh) | character | code | Discharged to hospital code |

**Worth knowing about the columns above:**

- []{#var-t_psyk_udtilsgh-c_udtilsgh}**`c_udtilsgh`:** [Codes: [Sygehuskode (LPR hospital code)](#cs-t_psyk_udtilsgh-sgh).]{.col-codes}

<details>
<summary>All other columns (1)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `c_udtilafd` | character | code | Discharged to department code |

</details>

*No published source gives a data type for 3 of these 3 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `sgh` | Not listed here - see [DST's TIMES page for SGH (value set D282170.TXT_SGH)](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/sgh) |

What these code systems are:

- []{#cs-t_psyk_udtilsgh-sgh}**`sgh`, Sygehuskode (LPR hospital code):** The four-digit code of a hospital in the National Patient Register before LPR3, for example 1301 Rigshospitalet. Private hospitals and clinics have codes too. Hospitals open, close and merge, so each code is valid for a period: 1303 Kommunehospitalet in Copenhagen ran until 2003, and 1309 Bispebjerg og Frederiksberg Hospitaler starts in 2013. DST's list has 840 codes, 354 of them with no end date. The department within the hospital is a separate column.

Where these values come from:

- **`sgh`:** [DST's TIMES page for SGH (value set D282170.TXT_SGH)](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/sgh).

</details>
