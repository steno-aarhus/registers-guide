<!-- Generated from schema/registers/cancer.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [CANCER in Sundhedsdatastyrelsen's documentation on esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=23)

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| [`c_icd10`](#var-cancer-c_icd10) | character | code | ICD10 diagnose | 1978 to 2024 |
| [`c_morfo03`](#var-cancer-c_morfo03) | character | code | ICD3 - Histologi og morfologi | 1978 to 2024 |
| [`c_topo3`](#var-cancer-c_topo3) | character | code | Tumorens lokalisation | 1978 to 2024 |
| [`d_diagnosedato`](#var-cancer-d_diagnosedato) | date | date | Diagnosedato |  |
| **[`k_cprnr`](#var-cancer-k_cprnr)** | character | join key | CPR-nummer |  |
| [`k_tumornr`](#var-cancer-k_tumornr) | character | code | Tumor løbenr. |  |
| [`v_diagnosealder`](#var-cancer-v_diagnosealder) | numeric | value | Patientens alder |  |

**Worth knowing about the columns above:**

- []{#var-cancer-c_icd10}**`c_icd10`:** [Codes: [ICD-10 (WHO form)](#cs-cancer-icd10).]{.col-codes} The modern diagnosis code. Older years also carry ICD-7 in c_idc7, so a series running back before ICD-10 has to use both.
- []{#var-cancer-c_morfo03}**`c_morfo03`:** Histology and morphology, ICD-O-3. Together with c_topo3 (site) this is what distinguishes tumour types; the ICD-10 code alone does not. M9999X is not an ordinary missing value: the cancer logic sets it as a temporary placeholder when it cannot match a tumour to a confirmed morphology from the Danish Pathology Register, or not within the expected time window of the diagnosis date. It is cleared later by manual review once the real morphology is found. Filtering out only blank/NA values will not catch it.
- []{#var-cancer-c_topo3}**`c_topo3`:** Where in the body the tumour sits, as an ICD-O-3 topography code: C plus three digits, such as C509 breast. It is not a diagnosis, even though it looks like an ICD-10 cancer code: it gives the site whether the tumour is malignant, benign, in situ or a dysplasia. Sundhedsdatastyrelsen normally does not deliver it to researchers and points to `c_icd10` instead, often together with the morphology in `c_morfo03`. Codes from 1978-2003 were converted to ICD-O-3 from the older classification. A means not stated at coding; B (not cancer) and C (does not exist before 1978) are marked as not used.
- []{#var-cancer-d_diagnosedato}**`d_diagnosedato`:** The diagnosis date, which is the incidence date for this register.
- []{#var-cancer-k_cprnr}**`k_cprnr`:** The person key. Named k_cprnr rather than pnr, so rename before joining to a DST register.
- []{#var-cancer-k_tumornr}**`k_tumornr`:** One person can appear several times: the register counts incident tumours, not people. Deduplicating on the person alone collapses second primaries.
- []{#var-cancer-v_diagnosealder}**`v_diagnosealder`:** Age at diagnosis, precomputed. Recompute from d_fdsdato if your index date differs.

<details>
<summary>All other columns (28)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| `c_amtf07` | character | code | Amtskode | 1968 to 2006 |
| `c_behandling` | character | code | Behandlingskode | 1943 to 2003 |
| `c_diaggr` | character | code | Diagnosegruppering ICD7 |  |
| `c_diaggr_kp` | character | code | Diagnosegruppering KP | 1978 to 2024 |
| `c_diaggr_nordcan` | character | code | Diagnosegruppering NordCan |  |
| [`c_grad`](#var-cancer-c_grad) | character | code | Gradering | 1943 to 2008 |
| [`c_idc7`](#var-cancer-c_idc7) | character | code | ICD7 diagnose | 1943 to 1977 |
| `c_komf07` | character | code | Patientens bopælskommune | 1968 to 2006 |
| [`c_kommune`](#var-cancer-c_kommune) | character | code | Bopælskommune | 1978 to 2024 |
| `c_lateral` | character | code | Lateralitet |  |
| `c_makrogrundlag` | character | code | Makroskopisk grundlag |  |
| `c_mikrogrundlag` | character | code | Mikroskopisk grundlag |  |
| `c_orggr` | character | code | ICD7 diagnosegruppering |  |
| [`c_orggr_idc10`](#var-cancer-c_orggr_idc10) | character | code | ICD10 diagnosegruppering | 1978 to 2024 |
| [`c_region`](#var-cancer-c_region) | character | code | Patientens bopælsregion | 2006 to 2024 |
| `c_sarc` | character | code | Sarcom. eller ej | 1943 to 2006 |
| `c_sex` | character | code | Patientens køn |  |
| `c_status` | character | code | Patientens status |  |
| `c_tnm_m` | character | code | Angiver fjernmetastaser | 2004 to 2024 |
| `c_tnm_n` | character | code | Angiver lymfeknudemetastaser | 2004 to 2024 |
| `c_tmn_t` | character | code | Størrelse af tumor | 2004 to 2024 |
| [`c_udbred`](#var-cancer-c_udbred) | character | code | Tumorens udbredelse | 1943 to 2003 |
| `c_udbred_klassifikation` | character | code | Anvendt udbredelsesklassifikation |  |
| `c_aa` | character | code | Ann Arbour klassifikation | 2004 to 2024 |
| `d_fdsdato` | date | date | Fødselsdato |  |
| `d_statdato` | date | date | Status dato |  |
| `v_diagmd` | numeric | value | Diagnosemåned |  |
| `v_diagaar` | numeric | value | Diagnoseår |  |

- []{#var-cancer-c_grad}**`c_grad`:** Only filled in for urinary tract tumours.
- []{#var-cancer-c_idc7}**`c_idc7`:** ICD-7, the coding used before ICD-10. A series running back before 1978 needs both this and c_icd10.
- []{#var-cancer-c_kommune}**`c_kommune`:** [Codes: [Kommunekode (municipality code)](#cs-cancer-kom).]{.col-codes}
- []{#var-cancer-c_orggr_idc10}**`c_orggr_idc10`:** [Codes: [ICD-10 (WHO form)](#cs-cancer-icd10).]{.col-codes}
- []{#var-cancer-c_region}**`c_region`:** [Codes: [Region](#cs-cancer-reg).]{.col-codes}
- []{#var-cancer-c_udbred}**`c_udbred`:** Replaced by the TNM columns and Ann Arbor from 2004, when the register moved from paper coding to electronic reporting through LPR. Nothing maps one to the other, so a stage variable across 2004 is two different things.

</details>

**Join key:** `k_cprnr`.

**Joins to other registers:**

- `k_cprnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (3)</summary>

| Code system | Values |
| --- | --- |
| `icd10` | Not listed here - see [WHO ICD-10 browser](https://icd.who.int/browse10/) |
| `kom` | Not listed here - see [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) |
| `reg` | `0` Uoplyst, `81` Region Nordjylland, `82` Region Midtjylland, `83` Region Syddanmark, `84` Region Hovedstaden, `85` Region Sjælland |

What these code systems are:

- []{#cs-cancer-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.
- []{#cs-cancer-kom}**`kom`, Kommunekode (municipality code):** Municipality of residence. Three-digit codes. 98 municipalities since the 2007 reform, which replaced the previous 271. Christiansø (411) is not under a municipality but administered directly by the state. These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality: 707 and 849 are reused, and today mean Norddjurs and Jammerbugt. The code list in this guide (on Find a variable) is the post-2007 set, the 98 municipalities plus Christiansø (411), which a `kom` column can hold although it is not a municipality. DST's classification has all 278 codes from both sides of the reform: use it for years before 2007.
- []{#cs-cancer-reg}**`reg`, Region:** Region of residence. The five regions created by the 2007 municipal reform, plus a code for unknown. DST's published classification writes these codes as text with a leading zero, "081" to "085". Check with `count(reg)` whether your delivery holds the number 81 or the text "081" before you filter on it. In R, `"081" == 81` is FALSE, so a filter written for one form returns nothing on the other. Code 0 for unknown is not in DST's published classification. Check with `count(reg)` whether your delivery uses it or leaves the value empty. Do not confuse these with AMT, the pre-2007 counties, which has 16 codes in the ranges 11-14, 21-24, 31-37 and 88. Different geography, different era.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).
- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).
- **`reg`:** [DST's classification of regions, landsdele and municipalities](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/nuts) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/5d18d1e0-400b-4505-92ad-6782915980a3csv_da)).

</details>
