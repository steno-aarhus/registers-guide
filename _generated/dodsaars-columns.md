<!-- Generated from schema/registers/dodsaars.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [DODSAARS in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/DODSAARS%20-%20D%C3%B8ds%C3%A5rssagsregistret.html)

**More in this guide:** [Pitfall: four death registers, and dodsaars stops in 2001](dst-pitfalls.qmd#death-registers).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`pnr`** | character | join key | Personal identifier |
| [`d_dodsdto`](#var-dodsaars-d_dodsdto) | date | date | Date of death |
| [`c_dodsmaade`](#var-dodsaars-c_dodsmaade) | character | code | Manner of death |
| [`c_dod1`](#var-dodsaars-c_dod1) | character | code | Underlying cause of death |
| [`c_dod2`](#var-dodsaars-c_dod2) | character | code | Contributing cause of death 2 |
| [`c_dod3`](#var-dodsaars-c_dod3) | character | code | Contributing cause of death 3 |
| [`c_dod4`](#var-dodsaars-c_dod4) | character | code | Contributing cause of death 4 |
| [`year`](#var-dodsaars-year) | integer | date | Register year |

**Worth knowing about the columns above:**

- []{#var-dodsaars-d_dodsdto}**`d_dodsdto`:** A date of death exists here, but the register stops in 2001. Censor on DOD instead, which covers the whole period.
- []{#var-dodsaars-c_dodsmaade}**`c_dodsmaade`:** [Codes: [Doedsmaade, to 2001 (DAR t_dodsaarsag_1)](#cs-dodsaars-c_dodsmaade).]{.col-codes}
- []{#var-dodsaars-c_dod1}**`c_dod1`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaars-icd10).]{.col-codes} Before 1994 it held [ICD-8](#cs-dodsaars-icd8), so a code list for the later system finds nothing in those years. The underlying cause. Coded in the ICD revision in force at the time of death, so the code system changes inside the register's own lifetime.
- []{#var-dodsaars-c_dod2}**`c_dod2`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaars-icd10).]{.col-codes} Before 1994 it held [ICD-8](#cs-dodsaars-icd8), so a code list for the later system finds nothing in those years.
- []{#var-dodsaars-c_dod3}**`c_dod3`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaars-icd10).]{.col-codes} Before 1994 it held [ICD-8](#cs-dodsaars-icd8), so a code list for the later system finds nothing in those years.
- []{#var-dodsaars-c_dod4}**`c_dod4`:** [Codes: [ICD-10 (WHO form)](#cs-dodsaars-icd10).]{.col-codes} Before 1994 it held [ICD-8](#cs-dodsaars-icd8), so a code list for the later system finds nothing in those years.
- []{#var-dodsaars-year}**`year`:** Not a DST variable. It is the partition the yearly deliveries were written into, so filtering on it stops the other years being read at all. Use it to limit how much is read, not to decide when something happened: for that, use the register's own date column. See: [Pitfall: year is a folder name, not a date](dst-pitfalls.qmd#year-is-not-a-date).

<details>
<summary>All other columns (27)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`c_dodskom`](#var-dodsaars-c_dodskom) | character | code | Municipality of death |
| [`c_attart`](#var-dodsaars-c_attart) | character | code | Type of certificate |
| `c_sex` | character | code | Sex |
| `v_alder` | numeric | value | Age at death |
| `daar` | integer | date | Year of death |
| [`c_bopkom`](#var-dodsaars-c_bopkom) | character | code | Municipality of residence at death |
| `c_handsted` | character | code | Place of the event |
| `c_liste_14` | character | code | Cause group, 14-item list |
| `c_liste_49` | character | code | Cause group, 49-item list |
| `c_liste_65` | character | code | Cause group, 65-item list |
| `cprtjek` | character | code | CPR check |
| `cprtype` | character | code | CPR type |
| [`c_aldertim`](#var-dodsaars-c_aldertim) | numeric | value | Age at death in hours |
| [`c_atckode1`](#var-dodsaars-c_atckode1) | character | code | Medicine code 1 (ATC) |
| [`c_atckode2`](#var-dodsaars-c_atckode2) | character | code | Medicine code 2 (ATC) |
| [`c_atckode3`](#var-dodsaars-c_atckode3) | character | code | Medicine code 3 (ATC) |
| [`c_atckode4`](#var-dodsaars-c_atckode4) | character | code | Medicine code 4 (ATC) |
| `c_civstd` | character | code | Marital status |
| `c_institut` | character | code | Place of death for a natural death |
| [`c_obduktio`](#var-dodsaars-c_obduktio) | character | code | Autopsy indication |
| `c_operatio` | character | code | Surgery indication |
| [`c_u28dg`](#var-dodsaars-c_u28dg) | numeric | value | Death under 28 days of age |
| [`c_ulyktype`](#var-dodsaars-c_ulyktype) | character | code | Type of accident |
| `v_aldermdr` | numeric | value | Age in months |
| `v_bopamt` | numeric | value | County of residence |
| `v_dodsamt` | numeric | value | County of death |
| `v_klok` | numeric | value | Time of death |

- []{#var-dodsaars-c_dodskom}**`c_dodskom`:** [Codes: [Kommunekode (municipality code)](#cs-dodsaars-kom).]{.col-codes}
- []{#var-dodsaars-c_attart}**`c_attart`:** Sundhedsdatastyrelsen gives it for 1971-1996 and 2000 only.
- []{#var-dodsaars-c_bopkom}**`c_bopkom`:** [Codes: [Kommunekode (municipality code)](#cs-dodsaars-kom).]{.col-codes}
- []{#var-dodsaars-c_aldertim}**`c_aldertim`:** Only 1980-1996 per Sundhedsdatastyrelsen. 1980 differs from the other years: besides the values 0-9 it holds values above 10.
- []{#var-dodsaars-c_atckode1}**`c_atckode1`:** [Codes: [ATC (Anatomical Therapeutic Chemical)](#cs-dodsaars-atc).]{.col-codes} Only filled in 1999-2001.
- []{#var-dodsaars-c_atckode2}**`c_atckode2`:** [Codes: [ATC (Anatomical Therapeutic Chemical)](#cs-dodsaars-atc).]{.col-codes} Only filled in 1999-2001.
- []{#var-dodsaars-c_atckode3}**`c_atckode3`:** [Codes: [ATC (Anatomical Therapeutic Chemical)](#cs-dodsaars-atc).]{.col-codes} Only filled in 1999-2001.
- []{#var-dodsaars-c_atckode4}**`c_atckode4`:** [Codes: [ATC (Anatomical Therapeutic Chemical)](#cs-dodsaars-atc).]{.col-codes} Only filled in 1999-2001.
- []{#var-dodsaars-c_obduktio}**`c_obduktio`:** Sundhedsdatastyrelsen gives it for 1971-1996 and 1998-2001, so 1997 is missing.
- []{#var-dodsaars-c_u28dg}**`c_u28dg`:** Only 1977-1996 per Sundhedsdatastyrelsen.
- []{#var-dodsaars-c_ulyktype}**`c_ulyktype`:** Only 1977-1993 per Sundhedsdatastyrelsen.

</details>

*DST publishes no labels for 4 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

*No published source gives a data type for 29 of these 35 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (5)</summary>

| Code system | Values |
| --- | --- |
| `c_dodsmaade` | `1` Naturlig død, `2` Ulykke, `3` Selvmord, `4` Drab/vold, `5` Uoplyst |
| `kom` | Not listed here - see [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |
| `atc` | Not listed here - see [WHO ATC/DDD Index](https://atcddd.fhi.no/atc/structure_and_principles/) |
| `icd8` | Not listed here - see [Sundhedsdatastyrelsen's ICD-8 list (SGDklass_ICD8.txt)](https://filer.sundhedsdata.dk/sks/data/skscomplete/SGDklass_ICD8.txt) |

What these code systems are:

- []{#cs-dodsaars-c_dodsmaade}**`c_dodsmaade`, Doedsmaade, to 2001 (DAR t_dodsaarsag_1):** How the person died, as coded in the FIRST cause-of-death table, which is what dodsaars holds. The set was reorganised on 1 January 1991, and the values listed here are the ones in force from that date. A second, different set of numbers is used from 2002: see `c_dodsmaade_2002`. Two separate traps. First, this code set is NOT the one used from 2002: in dodsaasg the same column holds `c_dodsmaade_2002`, where 1 is Voldshandling rather than Naturlig død. Second, code 4 changed meaning. It was Selvmord until 31 December 1990 and Drab/vold from 1 January 1991. dodsaars runs from 1970 to 2001 and so contains both, in one column, with nothing to tell them apart except the date of death. Reading code 4 as one thing across the whole register counts homicides as suicides or the reverse. Codes 6 (Drab/vold) and 9 (Uoplyst) belong only to the old set and stop at the end of 1990; codes 3 and 5 only start in 1991.
- []{#cs-dodsaars-kom}**`kom`, Kommunekode (municipality code):** Municipality of residence. Three-digit codes. 98 municipalities since the 2007 reform, which replaced the previous 271. Christiansø (411) is not under a municipality but administered directly by the state. These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality: 707 and 849 are reused, and today mean Norddjurs and Jammerbugt. The code list in this guide (on Find a variable) is the post-2007 set, the 98 municipalities plus Christiansø (411), which a `kom` column can hold although it is not a municipality. DST's classification has all 278 codes from both sides of the reform: use it for years before 2007.
- []{#cs-dodsaars-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- []{#cs-dodsaars-atc}**`atc`, ATC (Anatomical Therapeutic Chemical):** The WHO classification of medicines. Five cumulative levels: 1 character (anatomical main group), 3 (therapeutic subgroup), 4 (pharmacological subgroup), 5 (chemical subgroup), 7 (chemical substance). Each level repeats the levels above it and adds characters, so C09AA05 contains C, C09, C09A and C09AA. As a rule, filter on the full 7-character code rather than on the level columns: `atc2` holds three characters, so a longer pattern matched against it can never match, and it returns nothing at all with no error. The level columns are well suited to grouping, and to filtering when every code you want is the same length as the column.
- []{#cs-dodsaars-icd8}**`icd8`, ICD-8:** Diagnosis codes as the patient registers stored them before 1994. Most are digits with no decimal point, so 446.30 is written 44630. Sundhedsdatastyrelsen's list also has codes that start with E (external causes of injury, such as E8000) or Y (examinations and observations, such as Y0099). None starts with D, which tells them apart from ICD-10 in SKS form. Nothing about them looks like ICD-10, which is what makes them easy to mistake for a broken column rather than a different classification. A study whose period starts before 1994 is reading two classifications out of one column. ICD-10 codes match nothing in the early years, and the usual substr(c_diag, 2, 4) returns a meaningless fragment of an ICD-8 code rather than failing, so nothing tells you it went wrong.

Where these values come from:

- **`c_dodsmaade`:** [Kodeark for Doedsaarsagsregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Doedsaarsagsregisteret/17_Kodeark_DAR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=17).
- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).
- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`atc`:** [WHO ATC/DDD Index](https://atcddd.fhi.no/atc/structure_and_principles/).
- **`icd8`:** [Sundhedsdatastyrelsen's ICD-8 list (SGDklass_ICD8.txt)](https://filer.sundhedsdata.dk/sks/data/skscomplete/SGDklass_ICD8.txt).

</details>
