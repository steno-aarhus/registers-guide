<!-- Generated from schema/registers/vnds_ud.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [VNDS_UD in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/VNDS_UD%20-%20Udvandringer.html)

**More in this guide:** [Death and emigration: emigration dates from the registers that replaced VNDS](death-and-emigration.qmd#vnds-split); [Immigrants and descendants: migration type and arrival](immigrants-and-descendants.qmd#migration).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`pnr`** | character | join key | Personal identifier |
| `haend_dato` | date | date | Date of emigration |
| [`udv_land`](#var-vnds_ud-udv_land) | character | code | Country emigration to |
| `udvmd` | character | date | Month of emigration |

**Worth knowing about the columns above:**

- []{#var-vnds_ud-udv_land}**`udv_land`:** [Codes: [Lande i personstatistik (CPR country codes)](#cs-vnds_ud-lande_psd).]{.col-codes}

<details>
<summary>All other columns (18)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`adresse_id`](#var-vnds_ud-adresse_id) | character | code |  |
| [`alder_haend`](#var-vnds_ud-alder_haend) | integer | value |  |
| [`alder_ult`](#var-vnds_ud-alder_ult) | integer | value |  |
| [`bank_statsb`](#var-vnds_ud-bank_statsb) | character | code |  |
| [`civst`](#var-vnds_ud-civst) | character | code |  |
| [`cprtjek`](#var-vnds_ud-cprtjek) | character | value |  |
| [`cprtype`](#var-vnds_ud-cprtype) | character | value |  |
| [`foedreg_kode`](#var-vnds_ud-foedreg_kode) | character | code |  |
| [`foed_dag`](#var-vnds_ud-foed_dag) | date | date |  |
| [`foed_land`](#var-vnds_ud-foed_land) | character | code |  |
| [`ie_type`](#var-vnds_ud-ie_type) | character | code |  |
| [`koen`](#var-vnds_ud-koen) | integer | code |  |
| [`kom`](#var-vnds_ud-kom) | character | code |  |
| [`opr_land`](#var-vnds_ud-opr_land) | character | code |  |
| [`referencetid`](#var-vnds_ud-referencetid) | date | date |  |
| [`reg`](#var-vnds_ud-reg) | character | code |  |
| [`statsb`](#var-vnds_ud-statsb) | character | code |  |
| [`version`](#var-vnds_ud-version) | character | value |  |

- []{#var-vnds_ud-adresse_id}**`adresse_id`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-alder_haend}**`alder_haend`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-alder_ult}**`alder_ult`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-bank_statsb}**`bank_statsb`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-civst}**`civst`:** [Codes: [Civilstand (marital status)](#cs-vnds_ud-civst).]{.col-codes}
- []{#var-vnds_ud-cprtjek}**`cprtjek`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-cprtype}**`cprtype`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-foedreg_kode}**`foedreg_kode`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-foed_dag}**`foed_dag`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-foed_land}**`foed_land`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-ie_type}**`ie_type`:** [Codes: [Herkomst (origin)](#cs-vnds_ud-herkomst).]{.col-codes} DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-koen}**`koen`:** [Codes: [Køn (sex)](#cs-vnds_ud-koen).]{.col-codes}
- []{#var-vnds_ud-kom}**`kom`:** [Codes: [Kommunekode (municipality code)](#cs-vnds_ud-kom).]{.col-codes}
- []{#var-vnds_ud-opr_land}**`opr_land`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-referencetid}**`referencetid`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-reg}**`reg`:** [Codes: [Region](#cs-vnds_ud-reg).]{.col-codes}
- []{#var-vnds_ud-statsb}**`statsb`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.
- []{#var-vnds_ud-version}**`version`:** DST's variable list gives this column no label, so the schema records the name only. Its meaning has not been sourced.

</details>

*No published source gives a data type for 22 of these 22 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (6)</summary>

| Code system | Values |
| --- | --- |
| `lande_psd` | Not listed here - see [DST's classification Lande i Personstatistik, v1:2021](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/lande-psd) |
| `civst` | `U` Ugift, `G` Gift (+ separeret), `F` Skilt, `E` Enke/Enkemand, `P` Registreret partnerskab, `O` Ophævet partnerskab, `L` Længstlevende af 2 partnere, `D` Død, `9` Uoplyst civilstand |
| `herkomst` | `1` Personer med dansk oprindelse, `2` Indvandrere, `3` Efterkommere, `9` Uoplyst |
| `koen` | `1` Mand, `2` Kvinde, `9` Uoplyst |
| `kom` | Not listed here - see [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) |
| `reg` | `0` Uoplyst, `81` Region Nordjylland, `82` Region Midtjylland, `83` Region Syddanmark, `84` Region Hovedstaden, `85` Region Sjælland |

What these code systems are:

- []{#cs-vnds_ud-lande_psd}**`lande_psd`, Lande i personstatistik (CPR country codes):** The country codes DST uses in person statistics, taken over from the Central Person Register (CPR). Four digits, almost all starting with 5: 5100 Denmark, 5110 Norway, 5120 Sweden, 5180 Germany. They are not ISO country codes. Codes for countries that no longer exist stay in the list and can appear in older records, for example 5184 East Germany (until 1990, then 5180). Several codes mean the country is unknown: 5102 and 5999 (abroad, country not stated), and 0, 5000, 5001, 5800 and 5906 (not stated at all). 5103 is stateless. DST groups the countries into regions with three-digit codes (100 Denmark, 361 EU-27, 374 Asia and so on); those are a grouping, not the codes in the column.
- []{#cs-vnds_ud-civst}**`civst`, Civilstand (marital status):** Marital status in the CPR data behind BEF. Single-letter codes. Codes P, O and L came in with the registered-partnership act of 1 October 1989; before that the set was smaller. Registered partnerships could no longer be entered into from 15 June 2012.
- []{#cs-vnds_ud-herkomst}**`herkomst`, Herkomst (origin):** Whether a person is of Danish origin, an immigrant or a descendant. Derived from the person's own and the parents' birthplace and citizenship. A descendant is born in Denmark: neither parent is both a Danish citizen and born in Denmark. So the category says something about the parents, not about where the person was born. It can still change over a lifetime: if a parent born in Denmark becomes a Danish citizen, the child is reclassified from descendant to Danish origin (DST's high-quality page for IE_TYPE, https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Udlaendinge/IE-TYPE). DST's high-quality page for IE_TYPE states that the variable has no value set; the codes here come from DST's herkomst classification, which does publish them. Used for IE_TYPE in BEF and in VNDS.
- []{#cs-vnds_ud-koen}**`koen`, Køn (sex):** Sex as coded in BEF. Small enumerated set. DST's classification KOEN_V1_1980 also defines `9` for not stated, which a delivery may not contain but a value set should. Sex is taken from the tenth digit of the CPR number: even is female, odd is male.
- []{#cs-vnds_ud-kom}**`kom`, Kommunekode (municipality code):** Municipality of residence. Three-digit codes. 98 municipalities since the 2007 reform, which replaced the previous 271. Christiansø (411) is not under a municipality but administered directly by the state. These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality: 707 and 849 are reused, and today mean Norddjurs and Jammerbugt. The code list in this guide (on Find a variable) is the post-2007 set, the 98 municipalities plus Christiansø (411), which a `kom` column can hold although it is not a municipality. DST's classification has all 278 codes from both sides of the reform: use it for years before 2007.
- []{#cs-vnds_ud-reg}**`reg`, Region:** Region of residence. The five regions created by the 2007 municipal reform, plus a code for unknown. DST's published classification writes these codes as text with a leading zero, "081" to "085". Check with `count(reg)` whether your delivery holds the number 81 or the text "081" before you filter on it. In R, `"081" == 81` is FALSE, so a filter written for one form returns nothing on the other. Code 0 for unknown is not in DST's published classification. Check with `count(reg)` whether your delivery uses it or leaves the value empty. Do not confuse these with AMT, the pre-2007 counties, which has 16 codes in the ranges 11-14, 21-24, 31-37 and 88. Different geography, different era.

Where these values come from:

- **`lande_psd`:** [DST's classification Lande i Personstatistik, v1:2021](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/lande-psd) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/eeed000d-3e4b-4acb-8a19-4e2a59772423csv_da)).
- **`civst`:** [DST's variable list for BEF](https://www.dst.dk/da/Statistik/dokumentation/Times/cpr-oplysninger/civst).
- **`herkomst`:** [DST's herkomst classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/herkomst) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/948ef1c3-072c-4d76-ba2b-ce7d34691593csv_da)).
- **`koen`:** [DST's classification KOEN_V1_1980](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/koen) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e267e7c0-d998-4922-b2c4-6b44b15dd149csv_da)).
- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).
- **`reg`:** [DST's classification of regions, landsdele and municipalities](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/nuts) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/5d18d1e0-400b-4505-92ad-6782915980a3csv_da)).

</details>
