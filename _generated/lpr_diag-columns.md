<!-- Generated from schema/registers/lpr_diag.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_DIAG in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_DIAG%20-%20Landspatientregistret%20-%20diagnoser.html)

**More in this guide:** [Understand LPR: every extract is a join of contacts and diagnoses](understand-lpr.qmd#contact-and-diagnosis-tables); [Extract from LPR: LPR2 somatic](extract-from-lpr.qmd#step-1-lpr2-somatic).

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| **[`recnum`](#var-lpr_diag-recnum)** | character | join key | Contact identifier | 1977 to 2019 |
| [`c_diag`](#var-lpr_diag-c_diag) | character | code | Diagnosis code | 1977 to 2019 |
| [`c_diagtype`](#var-lpr_diag-c_diagtype) | character | code | Diagnosis type | 1977 to 2019 |
| [`c_tildiag`](#var-lpr_diag-c_tildiag) | character | code | Supplementary diagnosis | 1995 to 2019 |
| [`year`](#var-lpr_diag-year) | integer | date | Register year |  |

**Worth knowing about the columns above:**

- []{#var-lpr_diag-recnum}**`recnum`:** Sundhedsdatastyrelsen states that recnum is unique only within one update of the register. A contact can get a new recnum when the register is updated, and a recnum can be reused for a different contact. Join tables only within the same delivery, and never store recnum as a lasting id for a contact.
- []{#var-lpr_diag-c_diag}**`c_diag`:** [Codes: [ICD-10, Danish SKS form (D-prefixed)](#cs-lpr_diag-icd10_sks).]{.col-codes} Before 1994 it held [ICD-8](#cs-lpr_diag-icd8), so a code list for the later system finds nothing in those years. To get the text for a code, use the version of the classification valid on the contact's discharge date, because codes can change meaning over time. ICD-10 codes in SKS form start with D; ICD-8 codes never do (most are digits, and some start with E or Y). Sundhedsdatastyrelsen's own text is inconsistent about the changeover year: the t_adm section says every contact ended after 31 December 1994 is coded in ICD-10, while the t_diag section says the switch was in 1994 and ICD-8 was used before 1994. Telling the two apart by the shape of the code (starts with D or not) is safer than by year. Referral diagnoses use ICD-10 when the referral date is after 31 December 1994. See: [Understand LPR: ICD codes and the D-prefix](understand-lpr.qmd#icd-codes-and-the-d-prefix); [Understand LPR: before 1994 the codes are ICD-8](understand-lpr.qmd#icd8).
- []{#var-lpr_diag-c_diagtype}**`c_diagtype`:** [Codes: [Diagnosetype (LPR2 c_diagtype)](#cs-lpr_diag-diagtype).]{.col-codes} Which types exist depends on the year (see the code system), and Sundhedsdatastyrelsen adds when they were required. Referral diagnoses (H) were voluntary 1995-1998 and only required for some referral routes after that. Underlying disease (G) was voluntary 1995-2001, recorded only for psychiatric patients in 2002-2003, and then dropped. Complication (C) and temporary diagnosis (M) were dropped at the end of 2013. A count of H or G codes over time therefore tracks the reporting rules as much as the patients. See: [Understand LPR: diagnosis types](understand-lpr.qmd#diagtype).
- []{#var-lpr_diag-c_tildiag}**`c_tildiag`:** An add-on code to the diagnosis in c_diag on the same row, from 1995. Almost any SKS code can be used as an add-on, so it is not necessarily a diagnosis.
- []{#var-lpr_diag-year}**`year`:** Not a DST variable. It is the partition the yearly deliveries were written into, so filtering on it stops the other years being read at all. Use it to limit how much is read, not to decide when something happened: for that, use the register's own date column. See: [Pitfall: year is a folder name, not a date](dst-pitfalls.qmd#year-is-not-a-date).

<details>
<summary>All other columns (3)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| [`c_diagmod`](#var-lpr_diag-c_diagmod) | character | code | Diagnosis modification | 1977 to 1994 |
| `leverancedato` | date | date | Delivery date | 1977 to 2019 |
| `version` | character | code | Version | 1977 to 2019 |

- []{#var-lpr_diag-c_diagmod}**`c_diagmod`:** [Codes: [Diagnosemodifikator (LPR2 c_diagmod)](#cs-lpr_diag-c_diagmod).]{.col-codes} Modifier for the ICD-8 era, for example 'obs. pro.' or 'ej befundet' (not found). A diagnosis with such a modifier was suspected and not confirmed, so check this column before counting pre-1994 diagnoses as cases.

</details>

*No published source gives a data type for 5 of these 8 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).

<details>
<summary>Value sets for the coded columns (4)</summary>

| Code system | Values |
| --- | --- |
| `icd10_sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |
| `diagtype` | `A` Aktionsdiagnose, `B` Bidiagnose, `G` Grundmorbus, naar forskellig fra aktionsdiagnose, `H` Henvisningsdiagnose, `M` Midlertidig diagnose, kun for aabne somatisk ambulante besoeg, `C` Komplikation |
| `c_diagmod` | `0` Ingen modifikation, `1` Obs. pro., `2` Ej befundet, `3` Sequelae, `4` Antea, `5` Recidivans, `6` Traktatus, `7` Operatus |
| `icd8` | Not listed here - see [Sundhedsdatastyrelsen's ICD-8 list (SGDklass_ICD8.txt)](https://filer.sundhedsdata.dk/sks/data/skscomplete/SGDklass_ICD8.txt) |

What these code systems are:

- []{#cs-lpr_diag-icd10_sks}**`icd10_sks`, ICD-10, Danish SKS form (D-prefixed):** Diagnosis codes as the patient registers store them: the WHO code with the letter D in front, so WHO's E11 appears as DE11. This is an LPR form, not a property of Danish ICD-10 in general. The cause-of-death registers store the plain WHO code and use `icd10` instead. The D prefix is a Danish addition, not part of the WHO code. Matching WHO codes directly against LPR without allowing for it returns nothing. Do not carry the habit across to the cause-of-death registers: they hold the plain code, so stripping a D there removes the first real character instead.
- []{#cs-lpr_diag-diagtype}**`diagtype`, Diagnosetype (LPR2 c_diagtype):** Whether a diagnosis is the reason for the contact, an additional condition, or something else. Six codes, three of which were discontinued. The guide long described this as an A/B/G column. There are six codes, and three of them stop: **G runs 1995-2003 only**, M 1998-2013 and C 2002-2013. A and B run the whole period, H from 1995. So a comorbidity definition built on G silently covers nine years and nothing else, and filtering to A/B/G drops referral diagnoses entirely. Which types to keep is a case definition, not a technicality: outcomes usually use A and B. Carry the type column into the extract so the definition can be varied later.
- []{#cs-lpr_diag-c_diagmod}**`c_diagmod`, Diagnosemodifikator (LPR2 c_diagmod):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.1986, 31.12.1994.
- []{#cs-lpr_diag-icd8}**`icd8`, ICD-8:** Diagnosis codes as the patient registers stored them before 1994. Most are digits with no decimal point, so 446.30 is written 44630. Sundhedsdatastyrelsen's list also has codes that start with E (external causes of injury, such as E8000) or Y (examinations and observations, such as Y0099). None starts with D, which tells them apart from ICD-10 in SKS form. Nothing about them looks like ICD-10, which is what makes them easy to mistake for a broken column rather than a different classification. A study whose period starts before 1994 is reading two classifications out of one column. ICD-10 codes match nothing in the early years, and the usual substr(c_diag, 2, 4) returns a meaningless fragment of an ICD-8 code rather than failing, so nothing tells you it went wrong.

Where these values come from:

- **`icd10_sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`diagtype`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_diagmod`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`icd8`:** [Sundhedsdatastyrelsen's ICD-8 list (SGDklass_ICD8.txt)](https://filer.sundhedsdata.dk/sks/data/skscomplete/SGDklass_ICD8.txt).

</details>
