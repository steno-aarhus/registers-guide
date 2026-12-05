<!-- Generated from schema/registers/lpr_a_diagnose.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_DIAGNOSE in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_A_DIAGNOSE%20-%20Landspatientregistret%20%28LPR3%29%20-Diagnoseoplysning.html)

**More in this guide:** [Understand LPR: LPR3 is delivered in the LPR_A files](understand-lpr.qmd#lpr-a-files); [Extract from LPR: LPR3](extract-from-lpr.qmd#step-2-lpr3); [Pitfall: the lpr_a tables are not pure LPR3](dst-pitfalls.qmd#lpr-a-not-pure-lpr3); [Understand LPR: diagnosis counts jump around 2019-2020](understand-lpr.qmd#lpr3-spike).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`dw_ek_kontakt`](#var-lpr_a_diagnose-dw_ek_kontakt)** | character | join key | Contact identifier |
| [`diag_kode`](#var-lpr_a_diagnose-diag_kode) | character | code | Diagnosis code |
| [`diag_kode_type`](#var-lpr_a_diagnose-diag_kode_type) | character | code | Diagnosis type |
| [`senere_afkraeftet`](#var-lpr_a_diagnose-senere_afkraeftet) | character | code | Later retracted |
| [`diag_kode_tekst`](#var-lpr_a_diagnose-diag_kode_tekst) | character | value | Diagnosis code, text |
| [`year`](#var-lpr_a_diagnose-year) | integer | date | Register year |

**Worth knowing about the columns above:**

- []{#var-lpr_a_diagnose-dw_ek_kontakt}**`dw_ek_kontakt`:** Diagnoses have no key of their own: each row hangs on the contact it was registered on (Vejledning til LPR3_F, section 3.3).
- []{#var-lpr_a_diagnose-diag_kode}**`diag_kode`:** [Codes: [ICD-10, Danish SKS form (D-prefixed)](#cs-lpr_a_diagnose-icd10_sks).]{.col-codes} See: [Understand LPR: ICD codes and the D-prefix](understand-lpr.qmd#icd-codes-and-the-d-prefix).
- []{#var-lpr_a_diagnose-diag_kode_type}**`diag_kode_type`:** [Codes: [Diagnosis type (LPR3 diag_kode_type)](#cs-lpr_a_diagnose-lpr3_diagtype).]{.col-codes} Add-on codes have their own row in this table. diag_parent_kode and diag_parent_kode_type show which diagnosis an add-on belongs to. Filter on the type before counting diagnoses, or add-on rows are counted as diagnoses (Vejledning til LPR3_F, section 3.3). See: [Understand LPR: diagnosis types](understand-lpr.qmd#diagtype); [Pitfall: the "a" in lpr_a_diagnose does not mean A-type diagnoses](dst-pitfalls.qmd#lpr-a-not-a-diagnoses).
- []{#var-lpr_a_diagnose-senere_afkraeftet}**`senere_afkraeftet`:** A diagnosis that was subsequently withdrawn. Keeping these counts conditions the patient turned out not to have. See: [Understand LPR: retracted diagnoses in LPR3](understand-lpr.qmd#retracted-diagnoses).
- []{#var-lpr_a_diagnose-diag_kode_tekst}**`diag_kode_tekst`:** The code spelled out. Convenient for reading, but do not group on it: the text can change between years while the code stays the same.
- []{#var-lpr_a_diagnose-year}**`year`:** Not a DST variable. It is the partition the yearly deliveries were written into, so filtering on it stops the other years being read at all. Use it to limit how much is read, not to decide when something happened: for that, use the register's own date column. See: [Pitfall: year is a folder name, not a date](dst-pitfalls.qmd#year-is-not-a-date).

<details>
<summary>All other columns (6)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`diag_parent_kode`](#var-lpr_a_diagnose-diag_parent_kode) | character | code | Parent diagnosis code |
| [`lprindberetningssystem`](#var-lpr_a_diagnose-lprindberetningssystem) | character | code | Reporting system |
| `diag_kode_type_tekst` | character | value | Diagnosis type, text |
| `diag_parent_kode_tekst` | character | value | Parent diagnosis code, text |
| `diag_parent_kode_type` | character | code | Parent diagnosis type |
| `diag_parent_kode_type_tekst` | character | value | Parent diagnosis type, text |

- []{#var-lpr_a_diagnose-diag_parent_kode}**`diag_parent_kode`:** [Codes: [ICD-10, Danish SKS form (D-prefixed)](#cs-lpr_a_diagnose-icd10_sks).]{.col-codes}
- []{#var-lpr_a_diagnose-lprindberetningssystem}**`lprindberetningssystem`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-lpr_a_diagnose-lprindberetningssystem).]{.col-codes} Filter to "LPR3": the table holds rows from two reporting formats, and not doing so duplicates rows.

</details>

*DST publishes no labels for 11 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

**Join key:** `dw_ek_kontakt`.

**Joins to other registers:**

- `dw_ek_kontakt` joins to **LPR_A_KONTAKT** (many-to-one).

<details>
<summary>Value sets for the coded columns (3)</summary>

| Code system | Values |
| --- | --- |
| `icd10_sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |
| `lpr3_diagtype` | `A` Aktionsdiagnose, `B` Bidiagnose |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |

What these code systems are:

- []{#cs-lpr_a_diagnose-icd10_sks}**`icd10_sks`, ICD-10, Danish SKS form (D-prefixed):** Diagnosis codes as the patient registers store them: the WHO code with the letter D in front, so WHO's E11 appears as DE11. This is an LPR form, not a property of Danish ICD-10 in general. The cause-of-death registers store the plain WHO code and use `icd10` instead. The D prefix is a Danish addition, not part of the WHO code. Matching WHO codes directly against LPR without allowing for it returns nothing. Do not carry the habit across to the cause-of-death registers: they hold the plain code, so stripping a D there removes the first real character instead.
- []{#cs-lpr_a_diagnose-lpr3_diagtype}**`lpr3_diagtype`, Diagnosis type (LPR3 diag_kode_type):** Whether an LPR3 diagnosis row is the action diagnosis for the contact, a secondary diagnosis, or an add-on code attached to another diagnosis. Not the LPR2 c_diagtype set (the `diagtype` code system): LPR3 has no grundmorbus (G). A (main) and B (secondary), plus add-on codes, which get their own rows and point to their diagnosis through diag_parent_kode and diag_parent_kode_type. G (grundmorbus) is LPR2 only and does not occur here. Run `count(diag_kode_type)` on your own delivery to see the exact strings before filtering.
- []{#cs-lpr_a_diagnose-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`icd10_sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`lpr3_diagtype`:** [Vejledning til LPR3_F (Sundhedsdatastyrelsen), section 3.3](https://sundhedsdatastyrelsen.dk/media/16364/Vejledning%20til%20LPR3_F.pdf).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
