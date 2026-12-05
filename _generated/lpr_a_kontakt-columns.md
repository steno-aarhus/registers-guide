<!-- Generated from schema/registers/lpr_a_kontakt.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_KONTAKT in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_A_KONTAKT%20-%20Landspatientregistret%20%28LPR3%29%20-Kontaktoplysninger%20omkring%20de%20enkelte%20kontakter.html)

**More in this guide:** [Understand LPR: LPR3 is delivered in the LPR_A files](understand-lpr.qmd#lpr-a-files); [Extract from LPR: LPR3](extract-from-lpr.qmd#step-2-lpr3); [Pitfall: the lpr_a tables are not pure LPR3](dst-pitfalls.qmd#lpr-a-not-pure-lpr3); [Understand LPR: diagnosis counts jump around 2019-2020](understand-lpr.qmd#lpr3-spike).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`dw_ek_kontakt`](#var-lpr_a_kontakt-dw_ek_kontakt)** | character | join key | Contact identifier |
| [`dw_ek_forloeb`](#var-lpr_a_kontakt-dw_ek_forloeb) | character | code | Course identifier |
| `pnr` | character | identifier | Personal identifier |
| [`kont_starttidspunkt`](#var-lpr_a_kontakt-kont_starttidspunkt) | datetime | date | Contact start |
| `kont_sluttidspunkt` | datetime | date | Contact end |
| [`kont_type`](#var-lpr_a_kontakt-kont_type) | character | code | Contact type |
| [`lprindberetningssystem`](#var-lpr_a_kontakt-lprindberetningssystem) | character | code | Reporting system |
| [`adiag`](#var-lpr_a_kontakt-adiag) | character | code | Primary diagnosis |
| [`prioritet`](#var-lpr_a_kontakt-prioritet) | character | code | Priority |
| [`kont_ans_hovedspec`](#var-lpr_a_kontakt-kont_ans_hovedspec) | character | code | Responsible main specialty |
| [`year`](#var-lpr_a_kontakt-year) | integer | date | Register year |

**Worth knowing about the columns above:**

- []{#var-lpr_a_kontakt-dw_ek_kontakt}**`dw_ek_kontakt`:** The key the diagnosis and procedure tables join on. Sundhedsdatastyrelsen's guide to its own LPR3 research model (Vejledning til LPR3_F, 2023, https://sundhedsdatastyrelsen.dk/media/16364/Vejledning%20til%20LPR3_F.pdf) says the dw_ek keys are made by Sundhedsdatastyrelsen and stay the same when a report is updated. They only change if the whole LPR3 base model is reloaded. That is the opposite of LPR2's recnum. DST does not document whether LPR_A carries the same keys, so treat this as likely, not confirmed.
- []{#var-lpr_a_kontakt-dw_ek_forloeb}**`dw_ek_forloeb`:** One level above the contact: a course of treatment can span several contacts, so joining on this is not the same as joining on the contact. Procedures and results registered on the course rather than on a contact hang on dw_ek_forloeb, and this column is the way to reach them when the course table is not delivered (Vejledning til LPR3_F, sections 3.4 and 3.7).
- []{#var-lpr_a_kontakt-kont_starttidspunkt}**`kont_starttidspunkt`:** A datetime, not a date. as.Date() it before comparing with an index date. See: [Understand LPR: patient type in LPR3 is derived from duration](understand-lpr.qmd#patient-type-in-lpr3-derived-from-duration).
- []{#var-lpr_a_kontakt-kont_type}**`kont_type`:** [Codes: [Contact type (LPR3 kont_type)](#cs-lpr_a_kontakt-kont_type).]{.col-codes} See: [Understand LPR: inpatient, outpatient or emergency](understand-lpr.qmd#patienttype).
- []{#var-lpr_a_kontakt-lprindberetningssystem}**`lprindberetningssystem`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-lpr_a_kontakt-lprindberetningssystem).]{.col-codes} Filter to "LPR3". The table reaches back to 2017, and the outpatient contacts from before March 2019 are also in LPR2, so combining the two without this filter counts the same contact twice. This is a different thing from LPR_F vs LPR_A: those are two file formats, a choice made before you even open a file, not a value this column can hold. See the lprindberetningssystem code system for the full value set and its confidence levels. See: [Pitfall: the lpr_a tables are not pure LPR3](dst-pitfalls.qmd#lpr-a-not-pure-lpr3).
- []{#var-lpr_a_kontakt-adiag}**`adiag`:** [Codes: [ICD-10, Danish SKS form (D-prefixed)](#cs-lpr_a_kontakt-icd10_sks).]{.col-codes} The contact's action diagnosis, repeated here so simple analyses need not join lpr_a_diagnose. Secondary diagnoses are only in the diagnosis table, so filtering on this column alone misses them.
- []{#var-lpr_a_kontakt-prioritet}**`prioritet`:** The code ATA1 marks an acute contact. Together with the contact's duration this is how LPR3 substitutes for LPR2's c_pattype. See: [Understand LPR: inpatient, outpatient or emergency](understand-lpr.qmd#patienttype).
- []{#var-lpr_a_kontakt-kont_ans_hovedspec}**`kont_ans_hovedspec`:** The main specialty of the unit responsible for the contact, as that unit is registered in the health service's organisation register (SOR). In LPR3 a contact counts as psychiatric when that main specialty is psychiatry or child and adolescent psychiatry. DST documents neither a label nor a value set for this column. The column beside it, `kont_ans_hovedspec_shak`, is by its name the specialty in the older SHAK coding, for which DST lists two-digit codes ([TIMES: SPEC](https://www.dst.dk/da/Statistik/dokumentation/Times/moduldata-for-sociale-forhold--sundhedsvaesen--retsvaesen/spec)). This column itself holds the specialty as a name in text, not as a code: the [osdc package](https://github.com/steno-aarhus/osdc/blob/705ebffbecb947faa36b208d91221e6aa12759a0/R/algorithm.R#L95-L102), written against DST data, lowercases it and matches names such as "medicinsk endokrinologi" and "intern medicin", which are the labels on DST's SPEC list. It accepts variants too ("akut medicin" and "akutmedicin"), so match on lowercased text and check the distinct values in your own delivery.
- []{#var-lpr_a_kontakt-year}**`year`:** Not a DST variable. It is the partition the yearly deliveries were written into, so filtering on it stops the other years being read at all. Use it to limit how much is read, not to decide when something happened: for that, use the register's own date column. See: [Pitfall: year is a folder name, not a date](dst-pitfalls.qmd#year-is-not-a-date).

<details>
<summary>All other columns (43)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`dw_sk_sygehusophold`](#var-lpr_a_kontakt-dw_sk_sygehusophold) | character | code | Hospital stay identifier |
| `dw_ek_helbredsforloeb` | character | code | Health course identifier |
| [`dw_ek_borger`](#var-lpr_a_kontakt-dw_ek_borger) | character | code | Citizen identifier |
| `adiag_tekst` | character | value | Primary diagnosis, text |
| `kont_type_tekst` | character | value | Contact type, text |
| `kont_patient_type` | character | code | Patient type |
| `kont_patient_type_tekst` | character | value | Patient type, text |
| `prioritet_tekst` | character | value | Priority, text |
| `kont_aarsag` | character | code | Reason for the contact |
| `kont_aarsag_tekst` | character | value | Reason for the contact, text |
| `kont_henv_aarsag` | character | code | Referral reason |
| `kont_henv_aarsag_tekst` | character | value | Referral reason, text |
| `kont_henv_maade` | character | code | Referral mode |
| `kont_henv_maade_tekst` | character | value | Referral mode, text |
| `kont_henv_instans` | character | code | Referring body |
| `kont_henv_tidspunkt` | datetime | date | Referral time |
| [`kont_indb_tidspunkt`](#var-lpr_a_kontakt-kont_indb_tidspunkt) | datetime | date | Reporting time |
| `beh_starttidspunkt` | datetime | date | Treatment start |
| [`flag_kont_afsluttet`](#var-lpr_a_kontakt-flag_kont_afsluttet) | numeric | code | Contact closed flag |
| `kont_ans` | character | code | Responsible unit |
| `kont_ans_inst` | character | code | Responsible institution |
| `kont_ans_hovedspec_shak` | character | code | Responsible main specialty, SHAK |
| [`kont_ans_geo_reg`](#var-lpr_a_kontakt-kont_ans_geo_reg) | character | code | Region of the treating unit, geographic |
| `kont_ans_geo_reg_tekst` | character | value | Region of the treating unit, text |
| [`kont_ans_org_reg`](#var-lpr_a_kontakt-kont_ans_org_reg) | character | code | Region of the treating unit, organisational |
| `kont_ans_org_reg_tekst` | character | value | Organisational region, text |
| `kont_inst_ejertype` | character | code | Institution ownership type |
| `kont_fir_kode` | character | code | Company code |
| `kont_fir_tekst` | character | value | Company, text |
| `kont_fritvalg` | character | code | Free choice of hospital |
| `kont_fritvalg_tekst` | character | value | Free choice, text |
| `kont_lpr_entity_id` | character | code | LPR entity identifier |
| [`borger_koen`](#var-lpr_a_kontakt-borger_koen) | character | code | Sex |
| [`borger_foedselsdato`](#var-lpr_a_kontakt-borger_foedselsdato) | date | date | Date of birth |
| [`borger_doedsdato`](#var-lpr_a_kontakt-borger_doedsdato) | date | date | Date of death |
| `borger_alder_aar_ind` | numeric | value | Age in years at contact start |
| `borger_alder_aar_ud` | numeric | value | Age in years at contact end |
| [`borger_bo_kom`](#var-lpr_a_kontakt-borger_bo_kom) | character | code | Municipality of residence |
| `borger_bo_kom_tekst` | character | value | Municipality of residence, text |
| [`borger_bo_reg`](#var-lpr_a_kontakt-borger_bo_reg) | character | code | Region of residence |
| `borger_bo_reg_tekst` | character | value | Region of residence, text |
| `cprtjek` | character | code | CPR check |
| `cprtype` | character | code | CPR type |

- []{#var-lpr_a_kontakt-dw_sk_sygehusophold}**`dw_sk_sygehusophold`:** A stay can gather several contacts. Counting rows here is not the same as counting admissions.
- []{#var-lpr_a_kontakt-dw_ek_borger}**`dw_ek_borger`:** An internal person key. Use pnr for joins to other registers; this one does not travel outside LPR3.
- []{#var-lpr_a_kontakt-kont_indb_tidspunkt}**`kont_indb_tidspunkt`:** When the contact was reported, not when it happened. Recent months look incomplete because reporting lags.
- []{#var-lpr_a_kontakt-flag_kont_afsluttet}**`flag_kont_afsluttet`:** An open contact has no end time yet, so durations computed near the end of the data are wrong rather than missing.
- []{#var-lpr_a_kontakt-kont_ans_geo_reg}**`kont_ans_geo_reg`:** [Codes: [Region](#cs-lpr_a_kontakt-reg).]{.col-codes}
- []{#var-lpr_a_kontakt-kont_ans_org_reg}**`kont_ans_org_reg`:** [Codes: [Region](#cs-lpr_a_kontakt-reg).]{.col-codes}
- []{#var-lpr_a_kontakt-borger_koen}**`borger_koen`:** Sex as recorded on the contact, as text rather than a number. **No published source gives its value set, so this schema records none.** Checked without success: Sundhedsdatastyrelsen's Vejledning til LPR3_F, which documents these very research tables; the LPR3 reporting guidance; esundhed's LPR documentation, which covers LPR2 only; and DST's variable list, which names the column but gives neither label nor values. Treat this as settled rather than as something still to look up. The neighbouring register is no guide either: LPR2's c_sex switched from 1/2 to M/K in 2005, so both codings exist in the family and neither can be assumed here. If you need sex as a study variable, take koen from BEF, which is documented and stable; if you need what the hospital recorded, check what your own column contains before filtering on it.
- []{#var-lpr_a_kontakt-borger_foedselsdato}**`borger_foedselsdato`:** A copy from CPR carried on the contact, so it only exists for people who had a hospital contact. BEF is the source to use for a study variable.
- []{#var-lpr_a_kontakt-borger_doedsdato}**`borger_doedsdato`:** A death date carried on the contact. It is not a death register: use DOD for mortality, or you only see people who had a hospital contact.
- []{#var-lpr_a_kontakt-borger_bo_kom}**`borger_bo_kom`:** [Codes: [Kommunekode (municipality code)](#cs-lpr_a_kontakt-kom).]{.col-codes}
- []{#var-lpr_a_kontakt-borger_bo_reg}**`borger_bo_reg`:** [Codes: [Region](#cs-lpr_a_kontakt-reg).]{.col-codes}

</details>

*DST publishes no labels for 53 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

**Join key:** `dw_ek_kontakt`.

**Joins to other registers:**

- `dw_ek_kontakt` joins to **LPR_A_DIAGNOSE** (one-to-many).

<details>
<summary>Value sets for the coded columns (5)</summary>

| Code system | Values |
| --- | --- |
| `kont_type` | Not listed here - see [Vejledning til indberetning til LPR3](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/media/15700/LPR_indberetningsvejledning_v.1.2.pdf) |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |
| `icd10_sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |
| `reg` | `0` Uoplyst, `81` Region Nordjylland, `82` Region Midtjylland, `83` Region Syddanmark, `84` Region Hovedstaden, `85` Region Sjælland |
| `kom` | Not listed here - see [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) |

What these code systems are:

- []{#cs-lpr_a_kontakt-kont_type}**`kont_type`, Contact type (LPR3 kont_type):** The LPR3 contact type. Documented as SKS codes rather than the single digits LPR2 used, so the values look nothing like LPR2's c_pattype and cannot be mapped across one to one. In practice the column holds BOTH, and which one a row holds is decided by `lprindberetningssystem`, not by the year: rows reported through LPR3 carry the SKS codes, rows reported through MiniPAS carry LPR2 patient types (`0` and `2`, see the `pattype` code system). Both were present as late as 2024 in a delivery checked in 2026. `ALCA00` means physical attendance, which is the closest LPR3 gets to LPR2's inpatient flag. It marks attendance, not admission, so a study that treats it as "was admitted" will include outpatient visits. Check what your own delivery holds before filtering: single digits and SKS codes have been seen side by side in the same year, so `kont_type == "ALCA00"` can silently drop rows that are the same kind of contact recorded in the other form. Cross-tabulate it against `lprindberetningssystem` first. MiniPAS was the route private providers reported through, so the two forms are not only two notations, they are also two different parts of the health service.
- []{#cs-lpr_a_kontakt-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.
- []{#cs-lpr_a_kontakt-icd10_sks}**`icd10_sks`, ICD-10, Danish SKS form (D-prefixed):** Diagnosis codes as the patient registers store them: the WHO code with the letter D in front, so WHO's E11 appears as DE11. This is an LPR form, not a property of Danish ICD-10 in general. The cause-of-death registers store the plain WHO code and use `icd10` instead. The D prefix is a Danish addition, not part of the WHO code. Matching WHO codes directly against LPR without allowing for it returns nothing. Do not carry the habit across to the cause-of-death registers: they hold the plain code, so stripping a D there removes the first real character instead.
- []{#cs-lpr_a_kontakt-reg}**`reg`, Region:** Region of residence. The five regions created by the 2007 municipal reform, plus a code for unknown. DST's published classification writes these codes as text with a leading zero, "081" to "085". Check with `count(reg)` whether your delivery holds the number 81 or the text "081" before you filter on it. In R, `"081" == 81` is FALSE, so a filter written for one form returns nothing on the other. Code 0 for unknown is not in DST's published classification. Check with `count(reg)` whether your delivery uses it or leaves the value empty. Do not confuse these with AMT, the pre-2007 counties, which has 16 codes in the ranges 11-14, 21-24, 31-37 and 88. Different geography, different era.
- []{#cs-lpr_a_kontakt-kom}**`kom`, Kommunekode (municipality code):** Municipality of residence. Three-digit codes. 98 municipalities since the 2007 reform, which replaced the previous 271. Christiansø (411) is not under a municipality but administered directly by the state. These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality: 707 and 849 are reused, and today mean Norddjurs and Jammerbugt. The code list in this guide (on Find a variable) is the post-2007 set, the 98 municipalities plus Christiansø (411), which a `kom` column can hold although it is not a municipality. DST's classification has all 278 codes from both sides of the reform: use it for years before 2007.

Where these values come from:

- **`kont_type`:** [Vejledning til indberetning til LPR3](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/media/15700/LPR_indberetningsvejledning_v.1.2.pdf), published on [medinfo.dk](https://medinfo.dk/sks/brows.php).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).
- **`icd10_sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`reg`:** [DST's classification of regions, landsdele and municipalities](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/nuts) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/5d18d1e0-400b-4505-92ad-6782915980a3csv_da)).
- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).

</details>
