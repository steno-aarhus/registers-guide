<!-- Generated from schema/registers/t_psyk_adm.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [T_PSYK_ADM in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/PSYK_ADM%20-%20Landspatientregistret%20psykiatri%20-%20administrative%20oplysninger.html)

**More in this guide:** [Understand LPR: psychiatry, separate in LPR2, combined in LPR3](understand-lpr.qmd#psychiatry); [Extract from LPR: LPR2 psychiatric](extract-from-lpr.qmd#step-3-lpr2-psychiatric).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`pnr`](#var-t_psyk_adm-pnr)** | character | join key | Personal identifier |
| **[`recnum`](#var-t_psyk_adm-recnum)** | character | join key | Contact identifier |
| [`c_pattype`](#var-t_psyk_adm-c_pattype) | character | code | Contact type |
| [`c_adiag`](#var-t_psyk_adm-c_adiag) | character | code | Primary diagnosis |
| `d_inddto` | date | date | Admission date |
| `d_uddto` | date | date | Discharge date |

**Worth knowing about the columns above:**

- []{#var-t_psyk_adm-pnr}**`pnr`:** DST's variable list calls this column PNR. Some deliveries rename it: some deliveries hand it over as `v_cpr`. The name is a product of the data processing, not of the register, so check your own columns and rename.
- []{#var-t_psyk_adm-recnum}**`recnum`:** DST's variable list calls this column RECNUM, the same name the somatic lpr_adm uses. Some deliveries rename it, and not consistently: the contact table can arrive as `k_recnum` and the diagnosis table as `v_recnum`. Rename both to recnum before joining.
- []{#var-t_psyk_adm-c_pattype}**`c_pattype`:** [Codes: [Patienttype (LPR2 c_pattype)](#cs-t_psyk_adm-pattype).]{.col-codes} Present here even where the somatic lpr_adm extract leaves it out, so the psychiatric side of a study can be classified when the somatic side cannot. Do not assume symmetry between the two extracts. Until 1993 only patient type 0 (inpatient) was recorded. Day patient (1) was discontinued in 2002, and hospitals then recorded those patients differently (some as outpatients, some as inpatients). Emergency room patient (3) was discontinued in 2014 and replaced by outpatient (2) with acute admission (c_indm = 1). See: [Understand LPR: patient type in LPR2](understand-lpr.qmd#patienttype-lpr2).
- []{#var-t_psyk_adm-c_adiag}**`c_adiag`:** [Codes: [ICD-10, Danish SKS form (D-prefixed)](#cs-t_psyk_adm-icd10_sks).]{.col-codes}

<details>
<summary>All other columns (32)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`c_indm`](#var-t_psyk_adm-c_indm) | character | code | Admission mode |
| [`c_udm`](#var-t_psyk_adm-c_udm) | character | code | Discharge mode |
| [`c_sgh`](#var-t_psyk_adm-c_sgh) | character | code | Hospital |
| [`c_afd`](#var-t_psyk_adm-c_afd) | character | code | Department |
| `c_spec` | character | code | Specialty |
| `v_indtime` | integer | value | Admission hour |
| `v_indminut` | integer | value | Admission minute |
| `v_udtime` | integer | value | Discharge hour |
| `cprtjek` | character | code | CPR check |
| `cprtype` | character | code | CPR type |
| [`c_amt`](#var-t_psyk_adm-c_amt) | character | code | Patient's county of residence |
| [`c_blok`](#var-t_psyk_adm-c_blok) | character | code | Specialty block |
| `c_hafd` | character | code | Referring department |
| [`c_henm`](#var-t_psyk_adm-c_henm) | character | code | Referral mode |
| `c_hsgh` | character | code | Referring hospital |
| [`c_kom`](#var-t_psyk_adm-c_kom) | character | code | Patient's municipality of residence |
| [`c_kontaars`](#var-t_psyk_adm-c_kontaars) | character | code | Reason for contact |
| `c_nyafd` | character | code |  |
| [`c_sex`](#var-t_psyk_adm-c_sex) | character | code | Sex |
| `c_sghamt` | character | code | Hospital county |
| [`d_ebhdto`](#var-t_psyk_adm-d_ebhdto) | date | date | Date of final treatment |
| [`d_fusdto`](#var-t_psyk_adm-d_fusdto) | date | date | Date of preliminary examination |
| `d_hendto` | date | date | Referral date |
| [`d_opdatdto`](#var-t_psyk_adm-d_opdatdto) | date | date | Internal date the contact was last updated |
| `k_afd` | character | code | Department code |
| `leverancedato` | date | date |  |
| `version` | character | code | Version |
| `v_alddg` | numeric | value | Age in days at the start of the contact |
| `v_alder` | numeric | value | Age in years at the start of the contact |
| `v_aldmdr` | numeric | value | Age in months at the start of the contact |
| [`v_behdage`](#var-t_psyk_adm-v_behdage) | numeric | value | Treatment days |
| `v_sengdage` | numeric | value | Bed days |

- []{#var-t_psyk_adm-c_indm}**`c_indm`:** [Codes: [Indlaeggelsesmaade (LPR2 c_indm)](#cs-t_psyk_adm-indm).]{.col-codes}
- []{#var-t_psyk_adm-c_udm}**`c_udm`:** [Codes: [Udskrivningsmaade (LPR2 c_udm)](#cs-t_psyk_adm-c_udm).]{.col-codes}
- []{#var-t_psyk_adm-c_sgh}**`c_sgh`:** [Codes: [Sygehuskode (LPR hospital code)](#cs-t_psyk_adm-sgh).]{.col-codes}
- []{#var-t_psyk_adm-c_afd}**`c_afd`:** Three characters, naming a department within the hospital in `c_sgh`, so read the two together. The first two characters are the department (one head consultant's area), the third the section within it, such as a subspecialty, an outpatient clinic or an emergency room. DST publishes no list of department codes ([TIMES: AFD](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/afd)).
- []{#var-t_psyk_adm-c_amt}**`c_amt`:** Called c_bopamt until 2005, when it was renamed c_amt; Sundhedsdatastyrelsen reports no break in the content.
- []{#var-t_psyk_adm-c_blok}**`c_blok`:** [Codes: [Blokdiagnose (LPR2 c_blok)](#cs-t_psyk_adm-c_blok).]{.col-codes}
- []{#var-t_psyk_adm-c_henm}**`c_henm`:** [Codes: [Henvisningsmaade (LPR2 c_henm)](#cs-t_psyk_adm-c_henm).]{.col-codes} Codes change twice: in 1999 code 6 was replaced by B, C and D, and in 2004 codes 3, 5, B, C and D were replaced by F and G.
- []{#var-t_psyk_adm-c_kom}**`c_kom`:** Municipality codes changed substantially at the 2007 reform, and old codes can still appear on contacts that started after 2007.
- []{#var-t_psyk_adm-c_kontaars}**`c_kontaars`:** [Codes: [Kontaktaarsag (LPR2 c_kontaars)](#cs-t_psyk_adm-c_kontaars).]{.col-codes}
- []{#var-t_psyk_adm-c_sex}**`c_sex`:** [Codes: [Koen in LPR2 (c_sex)](#cs-t_psyk_adm-sex_lpr).]{.col-codes} The coding changes in 2005, from 1/2 to M/K. Prefer koen from BEF for a study variable.
- []{#var-t_psyk_adm-d_ebhdto}**`d_ebhdto`:** DST's label says it was discontinued after 31 December 2003, and Sundhedsdatastyrelsen gives it for 1999-2003 only.
- []{#var-t_psyk_adm-d_fusdto}**`d_fusdto`:** DST's label says it was discontinued after 31 December 2003; Sundhedsdatastyrelsen gives it for 1994-2003.
- []{#var-t_psyk_adm-d_opdatdto}**`d_opdatdto`:** From 2005. Sundhedsdatastyrelsen keeps the update dates for 2000-2004 in a separate table (t_opdatdto).
- []{#var-t_psyk_adm-v_behdage}**`v_behdage`:** DST's label says it was discontinued after 31 December 2001.

</details>

*No published source gives a data type for 6 of these 38 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_DIAG** (one-to-many).

<details>
<summary>Value sets for the coded columns (9)</summary>

| Code system | Values |
| --- | --- |
| `pattype` | `0` Heldoegnspatient (to 2001), Indlagt patient (2002-), `1` Dagpatient (to 1986), Deldoegnspatient (1987-2001), `2` Natpatient (to 1986), Ambulant patient (1987-), `3` Skadestuepatient |
| `icd10_sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |
| `indm` | `1` Akut, `2` Ikke akut, `9` Uoplyst |
| `c_udm` | `1` Udskrevet/afsluttet til alment praktiserende læge, `2` Udskrevet/afsluttet til praktiserende speciallæge, `3` Udskrevet/afsluttet til eget heldøgnsafsnit eller eget deldøgnsafsnit, `4` Ingen lægelig opfølgning (må kun anvendes for psykiatriske afdelinger), `5` Udskrevet/afsluttet til andet heldøgnsafsnit eller andet deldøgnsafsnit, `6` Udskrevet/afsluttet til ambulatorium, `7` Udeblevet (kun ambulante patienter), `8` Død, `9` Uoplyst, `A` Andet, `B` Udskrevet/afsluttet til eget ambulatorium, `C` Udskrevet/afsluttet til andet ambulatorium, `E` Behandling i udlandet (hvor sygehus beslutter behandling i udlandet), `F` Afsluttet til sygehusafsnit, `G` Afsluttet til sygehusafsnit, venteforløb, `K` Afsluttet til sygehusafsnit (hjemmet), `L` Afsluttet til sygehusafsnit, venteforløb (hjemmet) |
| `sgh` | Not listed here - see [DST's TIMES page for SGH (value set D282170.TXT_SGH)](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/sgh) |
| `c_blok` | `1` Medicinsk blok, `2` Kirurgisk blok, `5` Psykiatrisk blok, `6` Laboratorie blok, `8` Øvrige specialer, `9` Andre specialer, `99` Uden for specialer |
| `c_henm` | `0` Ingen henvisning, `1` Henvist fra alment praktiserende læge, `2` Henvist fra praktiserende speciallæge, `3` Henvist fra eget heldøgnsafsnit eller eget deldøgnsafsnit, `5` Henvist fra andet heldøgnsafsnit eller andet deldøgnsafsnit, `6` Henvist fra skadestue eller ambulatorium, `8` Herfødt, `9` Uoplyst, `A` Andet, `B` Eget ambulatorium, `C` Andet ambulatorium, `D` Skadestue, `E` Udlandet (kun direkte henvisninger), `F` Henvist fra sygehusafsnit, `G` Henvist fra sygehusafsnit, venteforløb |
| `c_kontaars` | `1` Sygdom og tilstand uden direkte sammenhæng med udefra påført læsion, `2` Ulykke, `3` Voldshandling, `4` Selvmord/selvmordsforsøg, `5` Senfølge, `6` Komplet skaderegistrering foretages på efterfølgende kontakt, `7` Komplet skaderegistrering foretaget på tidligere kontakt, `8` Andet, `9` Uoplyst |
| `sex_lpr` | `1` Mand (to 2004), `2` Kvinde (to 2004), `M` Mand (2005-), `K` Kvinde (2005-) |

What these code systems are:

- []{#cs-t_psyk_adm-pattype}**`pattype`, Patienttype (LPR2 c_pattype):** The patient's administrative relationship to the hospital. LPR2 only: LPR3 has no equivalent, and the type has to be derived from contact duration plus an acute marker. There are four codes, not six, and three of them changed meaning. Code `1` was Dagpatient until 1986 and Deldoegnspatient from 1987, and then stops entirely at the end of 2001. Code `2` was Natpatient until 1986 and Ambulant from 1987. Code `0` was Heldoegnspatient until 2001 and Indlagt patient from 2002. The register only started using `1`, `2` and `3` in 1994, so before that essentially every contact is `0`. Code `3` was discontinued at the end of 2013, and from 2014 an emergency-room visit arrives as `2` with an acute admission mode in `c_indm`. Reading `2` as outpatient across the whole register therefore mislabels night patients before 1987 and emergency visits after 2013.
- []{#cs-t_psyk_adm-icd10_sks}**`icd10_sks`, ICD-10, Danish SKS form (D-prefixed):** Diagnosis codes as the patient registers store them: the WHO code with the letter D in front, so WHO's E11 appears as DE11. This is an LPR form, not a property of Danish ICD-10 in general. The cause-of-death registers store the plain WHO code and use `icd10` instead. The D prefix is a Danish addition, not part of the WHO code. Matching WHO codes directly against LPR without allowing for it returns nothing. Do not carry the habit across to the cause-of-death registers: they hold the plain code, so stripping a D there removes the first real character instead.
- []{#cs-t_psyk_adm-indm}**`indm`, Indlaeggelsesmaade (LPR2 c_indm):** Whether the contact was acute or planned. Three codes, one of which was discontinued. From 2014 this is what separates an emergency-room visit from an ordinary outpatient one, because `c_pattype` code `3` was discontinued and both arrive as `2`. Code `9` (Uoplyst) stops at the end of 2003, so a missing value after that is genuinely missing rather than coded as unknown.
- []{#cs-t_psyk_adm-c_udm}**`c_udm`, Udskrivningsmaade (LPR2 c_udm):** How the contact ended and where the patient went. Only four codes cover the whole register; the rest each have their own window, and the way a discharge to another hospital unit is coded changes completely at the end of 2003. Only codes 1, 8 and 9 reach back to 1987, and 9 stops in 2003. Discharge to another hospital unit is the trap: it was 3, 5, B or C until 2003 or 2004 and becomes F, G, K or L from 2004 onwards. Counting "discharged onwards to hospital" across the whole register therefore needs both sets, and either set alone gives a series with a hole in it. Codes 2, 4, 7 and A only begin in 1995, E in 2002, and K and L in 2006.
- []{#cs-t_psyk_adm-sgh}**`sgh`, Sygehuskode (LPR hospital code):** The four-digit code of a hospital in the National Patient Register before LPR3, for example 1301 Rigshospitalet. Private hospitals and clinics have codes too. Hospitals open, close and merge, so each code is valid for a period: 1303 Kommunehospitalet in Copenhagen ran until 2003, and 1309 Bispebjerg og Frederiksberg Hospitaler starts in 2013. DST's list has 840 codes, 354 of them with no end date. The department within the hospital is a separate column.
- []{#cs-t_psyk_adm-c_blok}**`c_blok`, Blokdiagnose (LPR2 c_blok):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone.
- []{#cs-t_psyk_adm-c_henm}**`c_henm`, Henvisningsmaade (LPR2 c_henm):** Where the patient was referred from. Almost every code carries its own validity window, and the set was restructured at the end of 2003, so the answer to "who referred this patient" is coded one way before 2004 and another way after. Only four codes cover the whole register: 0, 1, 2 and 8. Everything else has a window. Codes 3, 5, 9, B, C and D stop at the end of 2003 and 6 stops at the end of 1998, while F and G only begin in 2004, A in 1995 and E in 2002. The end of 2003 is a break: referrals from a hospital unit were coded 3, 5, B, C or D before it and F or G after it. Counting any of those across the whole period gives a number that changes for administrative reasons alone.
- []{#cs-t_psyk_adm-c_kontaars}**`c_kontaars`, Kontaktaarsag (LPR2 c_kontaars):** Why the contact happened: disease, accident, violence, self-harm or a late effect. It is the variable an injury or self-harm study filters on, and code 4 does not mean the same thing across the register. Code 4 was Selvtilføjet skade until the end of 1993 and Selvmord/selvmordsforsøg from 1994. Those are not the same population: self-inflicted injury is wider than an attempt at suicide, so a series that spans 1994 changes definition rather than changing level. Codes 5 and 9 stop at the end of 2013. Code 7 only starts in 2011 and code 6 only in 2014, so neither says anything about earlier contacts.
- []{#cs-t_psyk_adm-sex_lpr}**`sex_lpr`, Koen in LPR2 (c_sex):** Sex as recorded on a hospital contact. Not the same coding as BEF's `koen`, and not the same coding across the register's own lifetime. The coding changed at the start of 2005: `1`/`2` until the end of 2004, `M`/`K` from 2005. A study spanning that year that filters on `c_sex == "2"` keeps only the women seen before 2005 and silently drops the rest, with no error and no empty result to warn you. Take sex from BEF instead, where it is `koen` coded `1`/`2` throughout, unless you specifically need what the hospital recorded.

Where these values come from:

- **`pattype`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`icd10_sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`indm`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_udm`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`sgh`:** [DST's TIMES page for SGH (value set D282170.TXT_SGH)](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/sgh).
- **`c_blok`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_henm`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_kontaars`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`sex_lpr`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).

</details>
