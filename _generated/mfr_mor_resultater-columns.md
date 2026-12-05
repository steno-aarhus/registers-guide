<!-- Generated from schema/registers/mfr_mor_resultater.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFR_MOR_RESULTATER in Sundhedsdatastyrelsen's documentation](https://sundhedsdatastyrelsen.dk/data-og-registre/nationale-sundhedsregistre/foedselsregisteret)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`DW_EK_Foedsel`** | character | join key | Birth event key |
| [`ResultatType`](#var-mfr_mor_resultater-resultattype) | character | code | Result type |

**Worth knowing about the columns above:**

- []{#var-mfr_mor_resultater-resultattype}**`ResultatType`:** No `code_system` attached, same reasoning as mfr_barn_resultater.yaml's ResultatType.

<details>
<summary>All other columns (31)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `ResultatIndberetningsType` | character | code | Result-report type |
| [`ResultatIndberetningsStatus`](#var-mfr_mor_resultater-resultatindberetningsstatus) | character | code | Result-report status (complete/incomplete) |
| [`ResultatVaerdi`](#var-mfr_mor_resultater-resultatvaerdi) | character | value | Result value (polymorphic) |
| `Dato_Resultat` | date | date | Result date |
| `Tidspunkt_Resultat` | character | value | Result time |
| [`AnsvarligRegion_Geo_Kode`](#var-mfr_mor_resultater-ansvarligregion_geo_kode) | character | code | Geographic region of the responsible unit (code) |
| `AnsvarligRegion_Geo_Tekst` | character | derived | Geographic region of the responsible unit (text) |
| `AnsvarligRegion_Org_Kode` | character | code | Organisational region of the responsible unit (code) |
| `AnsvarligRegion_Org_Tekst` | character | derived | Organisational region of the responsible unit (text) |
| [`AnsvarligInstitution_Kode`](#var-mfr_mor_resultater-ansvarliginstitution_kode) | character | code | Responsible institution (code) |
| `AnsvarligInstitution_Tekst` | character | derived | Responsible institution (text) |
| `AnsvarligInstitution_KodeType` | character | code | Code type of AnsvarligInstitution_Kode |
| `EnhedensSpecialer` | character | value | Specialties of the responsible unit |
| `SOR_EjerEnhedsType` | character | code | SOR owner type (public/private) of the responsible unit |
| `SOR_EnhedsType` | character | code | SOR unit type (clinical/administrative) |
| `SOR_SundhedsInstitution` | character | code | SOR health institution code |
| `SOR_Enhed` | character | code | SOR unit code |
| `SHAK_Sygehus` | character | code | SHAK hospital code (4 characters) |
| `SHAK_Afdeling` | character | code | SHAK department code (6 characters) |
| `SHAK_Afsnit` | character | code | SHAK ward code (7 characters) |
| [`AktionsDiagnose`](#var-mfr_mor_resultater-aktionsdiagnose) | character | code | Action diagnosis of the contact this result belongs to |
| `StartDato_Kontakt` | date | date | Start date of the contact this result belongs to |
| `SlutDato_Kontakt` | date | date | End date of the contact this result belongs to |
| `ForloebLabel` | character | code | Course-element label |
| `StartDato_Forloeb` | date | date | Start date of the course element |
| `SlutDato_Forloeb` | date | date | End date of the course element |
| [`IndberetningsSystem`](#var-mfr_mor_resultater-indberetningssystem) | character | code | Reporting system for the result |
| [`PrioriteretFoedselsanmeldelse`](#var-mfr_mor_resultater-prioriteretfoedselsanmeldelse) | numeric | code | Priority birth-record indicator |
| `DW_EK_Kontakt` | character | code | LPR contact key |
| `DW_EK_Forloeb` | character | code | LPR course-element key |
| `DW_ID_Hjem` | character | code | Home/clinic birth paper-form key |

- []{#var-mfr_mor_resultater-resultatindberetningsstatus}**`ResultatIndberetningsStatus`:** See mfr_barn_resultater.yaml's ResultatIndberetningsStatus for the resolution-priority explanation - the same rule applies here for Vaegt_Mor, Hoejde_Mor and others.
- []{#var-mfr_mor_resultater-resultatvaerdi}**`ResultatVaerdi`:** Branch on `ResultatType` before parsing, same trap as mfr_barn_resultater.yaml's ResultatVaerdi.
- []{#var-mfr_mor_resultater-ansvarligregion_geo_kode}**`AnsvarligRegion_Geo_Kode`:** Not DST's `reg` numbering - see mfr_nyfoedte.yaml's AnsvarligRegion_Geo_Kode.
- []{#var-mfr_mor_resultater-ansvarliginstitution_kode}**`AnsvarligInstitution_Kode`:** SHAK before the LPR3 cutover, SOR from it, local code for paper-form results - see mfr_nyfoedte.yaml's AnsvarligInstitution_Kode.
- []{#var-mfr_mor_resultater-aktionsdiagnose}**`AktionsDiagnose`:** [Codes: [ICD-10 (WHO form)](#cs-mfr_mor_resultater-icd10).]{.col-codes}
- []{#var-mfr_mor_resultater-indberetningssystem}**`IndberetningsSystem`:** No `code_system` attached, same reasoning as mfr_barn_resultater.yaml's IndberetningsSystem.
- []{#var-mfr_mor_resultater-prioriteretfoedselsanmeldelse}**`PrioriteretFoedselsanmeldelse`:** Filter to `== 1` to reproduce Nyfoedte's own choice, same logic as the other satellite tables.

</details>

**Join key:** `DW_EK_Foedsel`.

**Joins to other registers:**

- `DW_EK_Foedsel` joins to **MFR_NYFOEDTE** (many-to-one).
- `DW_EK_Kontakt` joins to **MFR_MOR_KONTAKTER** (many-to-one).
- `DW_EK_Forloeb` joins to **MFR_MOR_FORLOEB** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `icd10` | Not listed here - see [DST's classification](https://icd.who.int/browse10/) |

What these code systems are:

- []{#cs-mfr_mor_resultater-icd10}**`icd10`, ICD-10 (WHO form):** Diagnosis codes in the plain WHO form, letter followed by digits, with no prefix: E119 rather than DE119. This is what the cause-of-death registers hold. The patient registers hold the D-prefixed SKS form instead, which is `icd10_sks`. Do not strip a leading D from these codes. The habit comes from LPR, where the D is really there, and applying it here removes the first character of a real code: E119 becomes 119, which matches nothing and raises no error. The danger is worst where a code genuinely begins with D. ICD-10 chapter D covers in-situ and benign neoplasms, so D46 is myelodysplastic syndrome, a whole code. Strip its "prefix" and you get 46, which looks like a code and is not one.

Where these values come from:

- **`icd10`:** [WHO ICD-10 browser](https://icd.who.int/browse10/).

</details>
