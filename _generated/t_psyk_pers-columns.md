<!-- Generated from schema/registers/t_psyk_pers.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [T_PSYK_PERS in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/PSYK_PERS%20-%20Landspatientregistret%20psykiatri%20-%20oplysninger%20om%20ambulante%20bes%C3%B8g.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| [`c_psykyd`](#var-t_psyk_pers-c_psykyd) | character | code | Outpatient psychiatric service |
| [`d_ambdto`](#var-t_psyk_pers-d_ambdto) | date | date | Date of outpatient visit |

**Worth knowing about the columns above:**

- []{#var-t_psyk_pers-c_psykyd}**`c_psykyd`:** [Codes: [Ambulant psykiatrisk ydelse (LPR2 c_psykyd)](#cs-t_psyk_pers-c_psykyd).]{.col-codes}
- []{#var-t_psyk_pers-d_ambdto}**`d_ambdto`:** Sundhedsdatastyrelsen's LPR documentation notes several visits can share the same date for the same patient - do not deduplicate by date alone when counting visits.

<details>
<summary>All other columns (4)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`c_perskat1`](#var-t_psyk_pers-c_perskat1) | character | code | Staff category involved in the visit (1) |
| `c_perskat2` | character | code | Staff category involved in the visit (2) |
| `c_perskat3` | character | code | Staff category involved in the visit (3) |
| [`c_ydsted`](#var-t_psyk_pers-c_ydsted) | character | code | Location of the outpatient service |

- []{#var-t_psyk_pers-c_perskat1}**`c_perskat1`:** Three parallel staff-category columns (c_perskat1/2/3) share the identical label on DST's page - up to three staff categories can be recorded per visit, not one per column type.
- []{#var-t_psyk_pers-c_ydsted}**`c_ydsted`:** Distinguishes a home visit from an on-site visit from 2003 onward, per Sundhedsdatastyrelsen's LPR documentation (table t_pers).

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `c_psykyd` | `1` Samtale med psykiatrisk behandlingsmæssig sigte, `2` Psykologisk testning, `3` Samtale mhp. Udredning og/eller afhjælpning af sociale forhold, `4` Individuel psykoterapi, `5` Gruppeterapi, `6` Familie/parterapi, `7` Genoptræning (fysio-, ergo- og miljøterapi samt neuropsykologisk genoptræning), `8` Lokal kode, `9` Lokal kode, `A` Andet |

What these code systems are:

- []{#cs-t_psyk_pers-c_psykyd}**`c_psykyd`, Ambulant psykiatrisk ydelse (LPR2 c_psykyd):** What kind of service an outpatient psychiatric visit was: a treatment conversation, psychological testing, psychotherapy and so on. Codes 1-7 and A were valid 1995-2000 but stayed in use until 2010-2013, depending on the code. 8 and 9 are local codes with no common meaning.

Where these values come from:

- **`c_psykyd`:** [Kodeark for Landspatientregisteret (CSV)](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).

</details>
