<!-- Generated from schema/registers/t_psyk_diag.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [T_PSYK_DIAG in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/PSYK_DIAG%20-%20Landspatientregistret%20psykiatri%20-%20diagnoser.html)

**More in this guide:** [Understand LPR: psychiatry, separate in LPR2, combined in LPR3](understand-lpr.qmd#psychiatry); [Extract from LPR: LPR2 psychiatric](extract-from-lpr.qmd#step-3-lpr2-psychiatric).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`recnum`](#var-t_psyk_diag-recnum)** | character | join key | Contact identifier |
| [`c_diag`](#var-t_psyk_diag-c_diag) | character | code | Diagnosis code |
| [`c_diagtype`](#var-t_psyk_diag-c_diagtype) | character | code | Diagnosis type |
| [`c_tildiag`](#var-t_psyk_diag-c_tildiag) | character | code | Supplementary diagnosis |

**Worth knowing about the columns above:**

- []{#var-t_psyk_diag-recnum}**`recnum`:** DST's variable list calls this column RECNUM. Some deliveries rename it, and not consistently: this table can arrive as `v_recnum` while the contact table gets `k_recnum`. One key, three names. Check and rename to recnum.
- []{#var-t_psyk_diag-c_diag}**`c_diag`:** [Codes: [ICD-10, Danish SKS form (D-prefixed)](#cs-t_psyk_diag-icd10_sks).]{.col-codes} See: [Understand LPR: ICD codes and the D-prefix](understand-lpr.qmd#icd-codes-and-the-d-prefix); [Understand LPR: before 1994 the codes are ICD-8](understand-lpr.qmd#icd8).
- []{#var-t_psyk_diag-c_diagtype}**`c_diagtype`:** [Codes: [Diagnosetype (LPR2 c_diagtype)](#cs-t_psyk_diag-diagtype).]{.col-codes} See: [Understand LPR: diagnosis types](understand-lpr.qmd#diagtype).
- []{#var-t_psyk_diag-c_tildiag}**`c_tildiag`:** An add-on code to the diagnosis in c_diag on the same row. Almost any SKS code can be used as an add-on, so it is not necessarily a diagnosis (Sundhedsdatastyrelsen documents this for the same field in lpr_diag).

<details>
<summary>All other columns (2)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `leverancedato` | date | date |  |
| `version` | character | code | Version |

</details>

*No published source gives a data type for 2 of these 6 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

| Code system | Values |
| --- | --- |
| `icd10_sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |
| `diagtype` | `A` Aktionsdiagnose, `B` Bidiagnose, `G` Grundmorbus, naar forskellig fra aktionsdiagnose, `H` Henvisningsdiagnose, `M` Midlertidig diagnose, kun for aabne somatisk ambulante besoeg, `C` Komplikation |

What these code systems are:

- []{#cs-t_psyk_diag-icd10_sks}**`icd10_sks`, ICD-10, Danish SKS form (D-prefixed):** Diagnosis codes as the patient registers store them: the WHO code with the letter D in front, so WHO's E11 appears as DE11. This is an LPR form, not a property of Danish ICD-10 in general. The cause-of-death registers store the plain WHO code and use `icd10` instead. The D prefix is a Danish addition, not part of the WHO code. Matching WHO codes directly against LPR without allowing for it returns nothing. Do not carry the habit across to the cause-of-death registers: they hold the plain code, so stripping a D there removes the first real character instead.
- []{#cs-t_psyk_diag-diagtype}**`diagtype`, Diagnosetype (LPR2 c_diagtype):** Whether a diagnosis is the reason for the contact, an additional condition, or something else. Six codes, three of which were discontinued. The guide long described this as an A/B/G column. There are six codes, and three of them stop: **G runs 1995-2003 only**, M 1998-2013 and C 2002-2013. A and B run the whole period, H from 1995. So a comorbidity definition built on G silently covers nine years and nothing else, and filtering to A/B/G drops referral diagnoses entirely. Which types to keep is a case definition, not a technicality: outcomes usually use A and B. Carry the type column into the extract so the definition can be varied later.

Where these values come from:

- **`icd10_sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`diagtype`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).

</details>
