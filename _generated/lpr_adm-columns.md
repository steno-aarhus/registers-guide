<!-- Generated from schema/registers/lpr_adm.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_ADM in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_ADM%20-%20Landspatientregistret%20-%20administrative%20oplysninger.html)

**More in this guide:** [Understand LPR: every extract is a join of contacts and diagnoses](understand-lpr.qmd#contact-and-diagnosis-tables); [Extract from LPR: LPR2 somatic](extract-from-lpr.qmd#step-1-lpr2-somatic).

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| **[`recnum`](#var-lpr_adm-recnum)** | character | join key | Contact identifier | 1977 to 2019 |
| `pnr` | character | identifier | Personal identifier | 1977 to 2019 |
| [`d_inddto`](#var-lpr_adm-d_inddto) | date | date | Date of admission | 1977 to 2019 |
| `d_uddto` | date | date | Date of discharge | 1977 to 2019 |
| [`c_pattype`](#var-lpr_adm-c_pattype) | character | code | Patient type | 1977 to 2019 |
| [`c_spec`](#var-lpr_adm-c_spec) | character | code | Specialty | 1977 to 2019 |
| [`c_adiag`](#var-lpr_adm-c_adiag) | character | code | Action diagnosis | 1977 to 2019 |
| [`c_indm`](#var-lpr_adm-c_indm) | character | code | Admission mode | 1977 to 2019 |
| [`year`](#var-lpr_adm-year) | integer | date | Register year |  |

**Worth knowing about the columns above:**

- []{#var-lpr_adm-recnum}**`recnum`:** The key every other LPR2 dataset joins on. It identifies a contact, not a person. Sundhedsdatastyrelsen states that recnum is unique only within one update of the register. A contact can get a new recnum when the register is updated, and a recnum can be reused for a different contact. Join tables only within the same delivery, and never store recnum as a lasting id for a contact. It does not join LPR2 to the DRG cost registers DRGSOMA_HEL and DRGSOMA_AMB, although they carry a column of the same name; see healthcare-costs.qmd (LPR2 DRG costs) for why and for DST's contact key.
- []{#var-lpr_adm-d_inddto}**`d_inddto`:** Use this as the contact date. It is the admission date, so for an outpatient course it is the date the course started, not the date of a particular visit. See: [Understand LPR: an LPR2 diagnosis has no date of its own](understand-lpr.qmd#lpr2-diagnosis-date).
- []{#var-lpr_adm-c_pattype}**`c_pattype`:** [Codes: [Patienttype (LPR2 c_pattype)](#cs-lpr_adm-pattype).]{.col-codes} Until 1993 only patient type 0 (inpatient) was recorded. Day patient (1) was discontinued in 2002, and hospitals then recorded those patients differently (some as outpatients, some as inpatients). Emergency room patient (3) was discontinued in 2014 and replaced by outpatient (2) with acute admission (c_indm = 1). See: [Understand LPR: patient type in LPR2](understand-lpr.qmd#patienttype-lpr2).
- []{#var-lpr_adm-c_spec}**`c_spec`:** DST publishes what each specialty code means in its department and specialty overview: https://www.dst.dk/da/Statistik/dokumentation/Times/moduldata-for-sociale-forhold--sundhedsvaesen--retsvaesen/spec (in Danish). The codes are not self-explanatory, so look them up rather than grouping on the digits.
- []{#var-lpr_adm-c_adiag}**`c_adiag`:** [Codes: [ICD-10, Danish SKS form (D-prefixed)](#cs-lpr_adm-icd10_sks).]{.col-codes} Before 1994 it held [ICD-8](#cs-lpr_adm-icd8), so a code list for the later system finds nothing in those years. A copy of the contact's action diagnosis. Use lpr_diag instead: it holds every diagnosis on the contact, not only the action one.
- []{#var-lpr_adm-c_indm}**`c_indm`:** [Codes: [Indlaeggelsesmaade (LPR2 c_indm)](#cs-lpr_adm-indm).]{.col-codes} Used together with c_pattype to separate emergency-room contacts from ordinary outpatient ones after about 2014, see the LPR extraction chapter. Available for the register's whole span, so a missing c_indm is an extract boundary rather than a coverage gap.
- []{#var-lpr_adm-year}**`year`:** Not a DST variable. It is the partition the yearly deliveries were written into, so filtering on it stops the other years being read at all. Use it to limit how much is read, not to decide when something happened: for that, use the register's own date column. See: [Pitfall: year is a folder name, not a date](dst-pitfalls.qmd#year-is-not-a-date).

<details>
<summary>All other columns (43)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| [`c_sgh`](#var-lpr_adm-c_sgh) | character | code | Hospital | 1977 to 2019 |
| [`c_afd`](#var-lpr_adm-c_afd) | character | code | Department | 1977 to 2019 |
| `v_alder` | numeric | value | Age at the start of the contact | 1977 to 2019 |
| [`c_udm`](#var-lpr_adm-c_udm) | character | code | Discharge mode | 1987 to 2019 |
| [`c_henm`](#var-lpr_adm-c_henm) | character | code | Referral mode | 1987 to 2019 |
| [`c_kontaars`](#var-lpr_adm-c_kontaars) | character | code | Reason for the contact | 1987 to 2019 |
| [`c_bopamt`](#var-lpr_adm-c_bopamt) | character | code | County of residence | 1977 to 2004 |
| `c_amt` | character | code | County | 2005 to 2019 |
| [`v_sengdage`](#var-lpr_adm-v_sengdage) | numeric | value | Bed days | 1994 to 2019 |
| [`v_behdage`](#var-lpr_adm-v_behdage) | numeric | value | Treatment days | 1977 to 2019 |
| [`c_sex`](#var-lpr_adm-c_sex) | character | code | Sex | 1977 to 2019 |
| `cprtjek` | character | code | CPR check | 1977 to 2019 |
| `cprtype` | character | code | CPR type | 1977 to 2019 |
| [`c_andenbeh`](#var-lpr_adm-c_andenbeh) | character | code | Planned other treatment | 1977 to 1986 |
| [`c_blok`](#var-lpr_adm-c_blok) | character | code | Specialty block | 1994 to 2019 |
| [`c_eakt`](#var-lpr_adm-c_eakt) | character | code | Activity at the time of the accident | 1987 to 2003 |
| [`c_emek`](#var-lpr_adm-c_emek) | character | code | Accident mechanism | 1987 to 2003 |
| [`c_emodpart`](#var-lpr_adm-c_emodpart) | character | code | Mode of transport of the counterpart in a traffic accident | 1994 to 2003 |
| [`c_epart`](#var-lpr_adm-c_epart) | character | code | Injured person's mode of transport in a traffic accident | 1994 to 2003 |
| [`c_ested`](#var-lpr_adm-c_ested) | character | code | Place of accident | 1987 to 2003 |
| [`c_etraf`](#var-lpr_adm-c_etraf) | character | code | Traffic accident or not | 1987 to 2003 |
| `c_hafd` | character | code | Referring department | 2004 to 2019 |
| `c_hsgh` | character | code | Referring hospital | 2004 to 2019 |
| [`c_indform`](#var-lpr_adm-c_indform) | character | code | Form of admission | 1977 to 1986 |
| [`c_indfra`](#var-lpr_adm-c_indfra) | character | code | Where the patient was admitted from | 1977 to 1986 |
| [`c_kom`](#var-lpr_adm-c_kom) | character | code | Patient's municipality of residence | 1977 to 2019 |
| `c_nyafd` | character | code |  | 2005 to 2019 |
| [`c_senstat`](#var-lpr_adm-c_senstat) | character | code | Planned later inpatient treatment | 1977 to 1986 |
| `c_sghamt` | character | code | Hospital county | 1977 to 2019 |
| [`c_udtil`](#var-lpr_adm-c_udtil) | character | code | Where the patient was discharged to | 1977 to 1986 |
| [`c_ulykke`](#var-lpr_adm-c_ulykke) | character | code | Accident code (1977-1986) | 1977 to 1986 |
| [`d_ebhdto`](#var-lpr_adm-d_ebhdto) | date | date | Date of final treatment | 1996 to 2019 |
| [`d_fusdto`](#var-lpr_adm-d_fusdto) | date | date | Date of preliminary examination | 1996 to 2019 |
| `d_hendto` | date | date | Referral date | 1977 to 2019 |
| [`d_opdatdto`](#var-lpr_adm-d_opdatdto) | date | date | Internal date the contact was last updated | 2005 to 2019 |
| `k_afd` | character | code | Department code | 2005 to 2019 |
| `leverancedato` | date | date |  | 1977 to 2019 |
| `version` | character | code | Version | 1977 to 2019 |
| `v_alddg` | numeric | value | Age in days at the start of the contact | 2001 to 2019 |
| `v_aldmdr` | numeric | value | Age in months at the start of the contact | 2001 to 2019 |
| `v_indminut` | numeric | value | Minute the contact started | 1994 to 2019 |
| `v_indtime` | numeric | date | Hour the contact started | 1977 to 2019 |
| `v_udtime` | numeric | value | Hour the contact ended | 1994 to 2019 |

- []{#var-lpr_adm-c_sgh}**`c_sgh`:** [Codes: [Sygehuskode (LPR hospital code)](#cs-lpr_adm-sgh).]{.col-codes}
- []{#var-lpr_adm-c_afd}**`c_afd`:** Three characters, naming a department within the hospital in `c_sgh`, so read the two together. The first two characters are the department (one head consultant's area), the third the section within it, such as a subspecialty, an outpatient clinic or an emergency room. DST publishes no list of department codes ([TIMES: AFD](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/afd)).
- []{#var-lpr_adm-c_udm}**`c_udm`:** [Codes: [Udskrivningsmaade (LPR2 c_udm)](#cs-lpr_adm-c_udm).]{.col-codes} Starts in 1987, ten years after the register itself.
- []{#var-lpr_adm-c_henm}**`c_henm`:** [Codes: [Henvisningsmaade (LPR2 c_henm)](#cs-lpr_adm-c_henm).]{.col-codes} Codes change twice: in 1999 code 6 was replaced by B, C and D, and in 2004 codes 3, 5, B, C and D were replaced by F and G.
- []{#var-lpr_adm-c_kontaars}**`c_kontaars`:** [Codes: [Kontaktaarsag (LPR2 c_kontaars)](#cs-lpr_adm-c_kontaars).]{.col-codes}
- []{#var-lpr_adm-c_bopamt}**`c_bopamt`:** Ends with the counties themselves: the 2007 local government reform is already visible here in 2004/2005, where c_bopamt stops and c_amt starts. Neither covers the whole register, so a geographic analysis spanning that point needs both.
- []{#var-lpr_adm-v_sengdage}**`v_sengdage`:** Starts in 1994. Before that, compute the stay from d_inddto and d_uddto instead.
- []{#var-lpr_adm-v_behdage}**`v_behdage`:** Ends in 2001.
- []{#var-lpr_adm-c_sex}**`c_sex`:** [Codes: [Koen in LPR2 (c_sex)](#cs-lpr_adm-sex_lpr).]{.col-codes} The coding changes in 2005, from 1/2 to M/K. Prefer koen from BEF for a study variable.
- []{#var-lpr_adm-c_andenbeh}**`c_andenbeh`:** [Codes: [Anden behandling (LPR2 c_andenbeh)](#cs-lpr_adm-c_andenbeh).]{.col-codes}
- []{#var-lpr_adm-c_blok}**`c_blok`:** [Codes: [Blokdiagnose (LPR2 c_blok)](#cs-lpr_adm-c_blok).]{.col-codes}
- []{#var-lpr_adm-c_eakt}**`c_eakt`:** [Codes: [Skade: aktivitet (LPR2 c_eakt)](#cs-lpr_adm-c_eakt).]{.col-codes} Until 1994 it only records whether the accident was a work accident (1 or 2); the code set was widened to other activities from 1995.
- []{#var-lpr_adm-c_emek}**`c_emek`:** [Codes: [Skade: mekanisme (LPR2 c_emek)](#cs-lpr_adm-c_emek).]{.col-codes}
- []{#var-lpr_adm-c_emodpart}**`c_emodpart`:** [Codes: [Skade: modpart (LPR2 c_emodpart)](#cs-lpr_adm-c_emodpart).]{.col-codes} Sundhedsdatastyrelsen gives this from 1995, a year later than DST's variable list.
- []{#var-lpr_adm-c_epart}**`c_epart`:** [Codes: [Skade: kropsdel (LPR2 c_epart)](#cs-lpr_adm-c_epart).]{.col-codes} Sundhedsdatastyrelsen gives this from 1995, a year later than DST's variable list.
- []{#var-lpr_adm-c_ested}**`c_ested`:** [Codes: [Skade: sted (LPR2 c_ested)](#cs-lpr_adm-c_ested).]{.col-codes}
- []{#var-lpr_adm-c_etraf}**`c_etraf`:** [Codes: [Skade: trafik (LPR2 c_etraf)](#cs-lpr_adm-c_etraf).]{.col-codes}
- []{#var-lpr_adm-c_indform}**`c_indform`:** [Codes: [Indlaeggelsesform (LPR2 c_indform)](#cs-lpr_adm-c_indform).]{.col-codes}
- []{#var-lpr_adm-c_indfra}**`c_indfra`:** [Codes: [Indlagt fra (LPR2 c_indfra)](#cs-lpr_adm-c_indfra).]{.col-codes}
- []{#var-lpr_adm-c_kom}**`c_kom`:** A finer subdivision briefly existed below municipality level: LPR2 had its own table, LPR_DISTKOD, giving a social district (socialdistrikt) for residents of large municipalities only, 1995-2003. Not modelled as a separate register here (per Sundhedsdatastyrelsen's own LPR documentation, esundhed.dk table t_distkod) - only relevant to a study needing sub-municipality geography for that narrow window and population. Municipality codes changed substantially at the 2007 reform, and old codes can still appear on contacts that started after 2007.
- []{#var-lpr_adm-c_senstat}**`c_senstat`:** [Codes: [Senstatus (LPR2 c_senstat)](#cs-lpr_adm-c_senstat).]{.col-codes}
- []{#var-lpr_adm-c_udtil}**`c_udtil`:** [Codes: [Udskrevet til (LPR2 c_udtil)](#cs-lpr_adm-c_udtil).]{.col-codes}
- []{#var-lpr_adm-c_ulykke}**`c_ulykke`:** [Codes: [Ulykke (LPR2 c_ulykke)](#cs-lpr_adm-c_ulykke).]{.col-codes}
- []{#var-lpr_adm-d_ebhdto}**`d_ebhdto`:** DST's label says it was discontinued after 31 December 2003, and Sundhedsdatastyrelsen gives it for 1999-2003 only.
- []{#var-lpr_adm-d_fusdto}**`d_fusdto`:** DST's label says it was discontinued after 31 December 2003; Sundhedsdatastyrelsen gives it for 1994-2003.
- []{#var-lpr_adm-d_opdatdto}**`d_opdatdto`:** Before 2005, the same fact (a contact's last-update date) lived in its own table, LPR_OPDTDTO, covering 2000-2004 - not modelled as a separate register here since Sundhedsdatastyrelsen's own LPR documentation (esundhed.dk, table t_opdatdto) confirms the fact simply moved onto lpr_adm from 2005 onward. A study needing this fact before 2005 has no column to read it from; DST's order list shows no earlier source. From 2005. Sundhedsdatastyrelsen keeps the update dates for 2000-2004 in a separate table (t_opdatdto).

</details>

*No published source gives a data type for 20 of these 52 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_DIAG** (one-to-many).

<details>
<summary>Value sets for the coded columns (22)</summary>

| Code system | Values |
| --- | --- |
| `pattype` | `0` Heldoegnspatient (to 2001), Indlagt patient (2002-), `1` Dagpatient (to 1986), Deldoegnspatient (1987-2001), `2` Natpatient (to 1986), Ambulant patient (1987-), `3` Skadestuepatient |
| `sgh` | Not listed here - see [DST's TIMES page for SGH (value set D282170.TXT_SGH)](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/sgh) |
| `icd10_sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |
| `indm` | `1` Akut, `2` Ikke akut, `9` Uoplyst |
| `c_udm` | `1` Udskrevet/afsluttet til alment praktiserende læge, `2` Udskrevet/afsluttet til praktiserende speciallæge, `3` Udskrevet/afsluttet til eget heldøgnsafsnit eller eget deldøgnsafsnit, `4` Ingen lægelig opfølgning (må kun anvendes for psykiatriske afdelinger), `5` Udskrevet/afsluttet til andet heldøgnsafsnit eller andet deldøgnsafsnit, `6` Udskrevet/afsluttet til ambulatorium, `7` Udeblevet (kun ambulante patienter), `8` Død, `9` Uoplyst, `A` Andet, `B` Udskrevet/afsluttet til eget ambulatorium, `C` Udskrevet/afsluttet til andet ambulatorium, `E` Behandling i udlandet (hvor sygehus beslutter behandling i udlandet), `F` Afsluttet til sygehusafsnit, `G` Afsluttet til sygehusafsnit, venteforløb, `K` Afsluttet til sygehusafsnit (hjemmet), `L` Afsluttet til sygehusafsnit, venteforløb (hjemmet) |
| `c_henm` | `0` Ingen henvisning, `1` Henvist fra alment praktiserende læge, `2` Henvist fra praktiserende speciallæge, `3` Henvist fra eget heldøgnsafsnit eller eget deldøgnsafsnit, `5` Henvist fra andet heldøgnsafsnit eller andet deldøgnsafsnit, `6` Henvist fra skadestue eller ambulatorium, `8` Herfødt, `9` Uoplyst, `A` Andet, `B` Eget ambulatorium, `C` Andet ambulatorium, `D` Skadestue, `E` Udlandet (kun direkte henvisninger), `F` Henvist fra sygehusafsnit, `G` Henvist fra sygehusafsnit, venteforløb |
| `c_kontaars` | `1` Sygdom og tilstand uden direkte sammenhæng med udefra påført læsion, `2` Ulykke, `3` Voldshandling, `4` Selvmord/selvmordsforsøg, `5` Senfølge, `6` Komplet skaderegistrering foretages på efterfølgende kontakt, `7` Komplet skaderegistrering foretaget på tidligere kontakt, `8` Andet, `9` Uoplyst |
| `sex_lpr` | `1` Mand (to 2004), `2` Kvinde (to 2004), `M` Mand (2005-), `K` Kvinde (2005-) |
| `c_andenbeh` | `0` Ja, eget ambulatorium, `1` Ja, andet ambulatorium, eget sygehus, `2` Ja, andet ambulatorium, andet sygehus, `3` Ja, egen læge, `6` Ja, anden, `7` Ingen, `8` Død, `9` Uoplyst |
| `c_blok` | `1` Medicinsk blok, `2` Kirurgisk blok, `5` Psykiatrisk blok, `6` Laboratorie blok, `8` Øvrige specialer, `9` Andre specialer, `99` Uden for specialer |
| `c_eakt` | `1` Idræt, sport og motion, `2` Leg, hobby og and fritidsvirksomhed, `3` Erhvervsarbejde, `4` Vitalaktivitet, `5` Ulønnet arbejde, `8` Anden aktivitet, `9` Ikke specificeret aktivitet |
| `c_emek` | `0` Slag, stød grundet fald på samme niveau, `1` Slag, stød grundet fald på trappe eller til lavere niveau, `2` Slag, stød grundet kontakt med anden genstand, person eller dyr, `3` Klemning, snit eller stik, `4` Fremmedlegeme, `5` Kvælning, `6` Kemisk påvirkning, `7` Termisk, elektrisk eller strålingspåvirkning, `8` Akut overbelastning af legeme eler legemesdel, `9` Anden og ukendt skadesmekanisme |
| `c_emodpart` | `0` Ingen modpart, `1` Til fods, `2` Cykel, `3` Knallert, `4` Motorcykel eller scooter, `5` Personbil, `6` Varevogn, `7` Lastbil, bus, m.m., `8` Anden transportform, modpart, `9` Ikke specificeret transportform, modpart |
| `c_epart` | `1` Til fods, `2` Cykel, `3` Knallert, `4` Motorcykel eller scooter, `5` Personbil, `6` Varevogn, `7` Lastbil, bus, m.m., `8` Anden transportform, tilskadekomne, `9` Ikke specificeret transportform, tilskadekomne |
| `c_ested` | `0` Trafikområde, `1` Boligområde, `2` Produktions- og værkstedsområde, `3` Butiks- handels- og serviceområde, `4` Skole, offentlig administrations- og institutionsområde, `5` Idræts- og sportsområdet, `6` Forlystelses- og parkområdet, `7` Fri natur, `8` Hav, sø og vådområder, `9` Uoplyst |
| `c_etraf` | `1` Færdselsuheld, `2` Ikke færdselsuheld |
| `c_indform` | `0` Akut indlæggelse, `1` Indkaldt via forambulatorium, `2` Indkaldt via andet ambulatorium, `3` Anden indkaldelse, `4` Genindkaldt, `5` Indkaldt via koordineret forundersøgelse, `8` Herfødt, `9` Uoplyst |
| `c_indfra` | `0` Hjemmet, `1` Hjemmet ekskl. døgnistitution, `2` Psykiatrisk hospital/sygehusafdeling, `3` Psykiatrisk dag/nathospital, `4` Somatisk afdeling, `5` Plejehjem/institution, `6` Andet, `8` Født her, `9` Uoplyst, `A` Andet |
| `c_senstat` | `0` Ja, samme afdeling, `1` Ja, anden afdeling, `2` Ja, andet sygehus, `3` Ja, alderdoms- eller plejehjem, `5` Ja, rekreationshjem, `6` Ja, andre institutioner, `7` Ingen, `8` Død, `9` Uoplyst |
| `c_udtil` | `0` Hjemmet, `1` Hjemmet ekskl. døgnistitution, `2` Psykiatrisk hospital/sygehusafdeling, `3` Psykiatrisk dag/nathospital, `4` Somatisk afdeling, `5` Plejehjem/institution, `6` Andet, `8` Død, `9` Uoplyst, `A` Andet |
| `c_ulykke` | `0` Nej, `1` Ja, trafikulykke, `2` Ja, arbejdsulykke, `3` Ja, idrætsulykke, `4` Ja, hjemmeulykke, `5` Ja, anden ulykke, `6` Uoplyst, `7` Uoplyst |
| `icd8` | Not listed here - see [Sundhedsdatastyrelsen's ICD-8 list (SGDklass_ICD8.txt)](https://filer.sundhedsdata.dk/sks/data/skscomplete/SGDklass_ICD8.txt) |

What these code systems are:

- []{#cs-lpr_adm-pattype}**`pattype`, Patienttype (LPR2 c_pattype):** The patient's administrative relationship to the hospital. LPR2 only: LPR3 has no equivalent, and the type has to be derived from contact duration plus an acute marker. There are four codes, not six, and three of them changed meaning. Code `1` was Dagpatient until 1986 and Deldoegnspatient from 1987, and then stops entirely at the end of 2001. Code `2` was Natpatient until 1986 and Ambulant from 1987. Code `0` was Heldoegnspatient until 2001 and Indlagt patient from 2002. The register only started using `1`, `2` and `3` in 1994, so before that essentially every contact is `0`. Code `3` was discontinued at the end of 2013, and from 2014 an emergency-room visit arrives as `2` with an acute admission mode in `c_indm`. Reading `2` as outpatient across the whole register therefore mislabels night patients before 1987 and emergency visits after 2013.
- []{#cs-lpr_adm-sgh}**`sgh`, Sygehuskode (LPR hospital code):** The four-digit code of a hospital in the National Patient Register before LPR3, for example 1301 Rigshospitalet. Private hospitals and clinics have codes too. Hospitals open, close and merge, so each code is valid for a period: 1303 Kommunehospitalet in Copenhagen ran until 2003, and 1309 Bispebjerg og Frederiksberg Hospitaler starts in 2013. DST's list has 840 codes, 354 of them with no end date. The department within the hospital is a separate column.
- []{#cs-lpr_adm-icd10_sks}**`icd10_sks`, ICD-10, Danish SKS form (D-prefixed):** Diagnosis codes as the patient registers store them: the WHO code with the letter D in front, so WHO's E11 appears as DE11. This is an LPR form, not a property of Danish ICD-10 in general. The cause-of-death registers store the plain WHO code and use `icd10` instead. The D prefix is a Danish addition, not part of the WHO code. Matching WHO codes directly against LPR without allowing for it returns nothing. Do not carry the habit across to the cause-of-death registers: they hold the plain code, so stripping a D there removes the first real character instead.
- []{#cs-lpr_adm-indm}**`indm`, Indlaeggelsesmaade (LPR2 c_indm):** Whether the contact was acute or planned. Three codes, one of which was discontinued. From 2014 this is what separates an emergency-room visit from an ordinary outpatient one, because `c_pattype` code `3` was discontinued and both arrive as `2`. Code `9` (Uoplyst) stops at the end of 2003, so a missing value after that is genuinely missing rather than coded as unknown.
- []{#cs-lpr_adm-c_udm}**`c_udm`, Udskrivningsmaade (LPR2 c_udm):** How the contact ended and where the patient went. Only four codes cover the whole register; the rest each have their own window, and the way a discharge to another hospital unit is coded changes completely at the end of 2003. Only codes 1, 8 and 9 reach back to 1987, and 9 stops in 2003. Discharge to another hospital unit is the trap: it was 3, 5, B or C until 2003 or 2004 and becomes F, G, K or L from 2004 onwards. Counting "discharged onwards to hospital" across the whole register therefore needs both sets, and either set alone gives a series with a hole in it. Codes 2, 4, 7 and A only begin in 1995, E in 2002, and K and L in 2006.
- []{#cs-lpr_adm-c_henm}**`c_henm`, Henvisningsmaade (LPR2 c_henm):** Where the patient was referred from. Almost every code carries its own validity window, and the set was restructured at the end of 2003, so the answer to "who referred this patient" is coded one way before 2004 and another way after. Only four codes cover the whole register: 0, 1, 2 and 8. Everything else has a window. Codes 3, 5, 9, B, C and D stop at the end of 2003 and 6 stops at the end of 1998, while F and G only begin in 2004, A in 1995 and E in 2002. The end of 2003 is a break: referrals from a hospital unit were coded 3, 5, B, C or D before it and F or G after it. Counting any of those across the whole period gives a number that changes for administrative reasons alone.
- []{#cs-lpr_adm-c_kontaars}**`c_kontaars`, Kontaktaarsag (LPR2 c_kontaars):** Why the contact happened: disease, accident, violence, self-harm or a late effect. It is the variable an injury or self-harm study filters on, and code 4 does not mean the same thing across the register. Code 4 was Selvtilføjet skade until the end of 1993 and Selvmord/selvmordsforsøg from 1994. Those are not the same population: self-inflicted injury is wider than an attempt at suicide, so a series that spans 1994 changes definition rather than changing level. Codes 5 and 9 stop at the end of 2013. Code 7 only starts in 2011 and code 6 only in 2014, so neither says anything about earlier contacts.
- []{#cs-lpr_adm-sex_lpr}**`sex_lpr`, Koen in LPR2 (c_sex):** Sex as recorded on a hospital contact. Not the same coding as BEF's `koen`, and not the same coding across the register's own lifetime. The coding changed at the start of 2005: `1`/`2` until the end of 2004, `M`/`K` from 2005. A study spanning that year that filters on `c_sex == "2"` keeps only the women seen before 2005 and silently drops the rest, with no error and no empty result to warn you. Take sex from BEF instead, where it is `koen` coded `1`/`2` throughout, unless you specifically need what the hospital recorded.
- []{#cs-lpr_adm-c_andenbeh}**`c_andenbeh`, Anden behandling (LPR2 c_andenbeh):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.1986.
- []{#cs-lpr_adm-c_blok}**`c_blok`, Blokdiagnose (LPR2 c_blok):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone.
- []{#cs-lpr_adm-c_eakt}**`c_eakt`, Skade: aktivitet (LPR2 c_eakt):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. 2 of the 7 codes were REUSED with a different meaning, so the same number does not mean the same thing across the register. The lookup above gives the current meaning; the periods block gives both. Code 1: arbejdsulykke, then idræt, sport og motion from 01.01.1995. Code 2: ikke arbejdsulykke, then leg, hobby og and fritidsvirksomhed from 01.01.1995. Every code in this variable stops by 31.12.2003, so it says nothing about later contacts.
- []{#cs-lpr_adm-c_emek}**`c_emek`, Skade: mekanisme (LPR2 c_emek):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.2003.
- []{#cs-lpr_adm-c_emodpart}**`c_emodpart`, Skade: modpart (LPR2 c_emodpart):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.2003.
- []{#cs-lpr_adm-c_epart}**`c_epart`, Skade: kropsdel (LPR2 c_epart):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.2003.
- []{#cs-lpr_adm-c_ested}**`c_ested`, Skade: sted (LPR2 c_ested):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.2003.
- []{#cs-lpr_adm-c_etraf}**`c_etraf`, Skade: trafik (LPR2 c_etraf):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.2003.
- []{#cs-lpr_adm-c_indform}**`c_indform`, Indlaeggelsesform (LPR2 c_indform):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.1986.
- []{#cs-lpr_adm-c_indfra}**`c_indfra`, Indlagt fra (LPR2 c_indfra):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. 4 of the 10 codes were REUSED with a different meaning, so the same number does not mean the same thing across the register. The lookup above gives the current meaning; the periods block gives both. Code 1: anden afdeling, then hjemmet ekskl. døgnistitution from 01.01.1995. Code 2: andet sygehus, then psykiatrisk hospital/sygehusafdeling from 01.01.1995. Code 3: alderdoms- eller plejehjem, then psykiatrisk dag/nathospital from 01.01.1995. Code 5: skadestue, then plejehjem/institution from 01.01.1995. Every code in this variable stops by 31.12.2000, so it says nothing about later contacts.
- []{#cs-lpr_adm-c_senstat}**`c_senstat`, Senstatus (LPR2 c_senstat):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.1986.
- []{#cs-lpr_adm-c_udtil}**`c_udtil`, Udskrevet til (LPR2 c_udtil):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. 4 of the 10 codes were REUSED with a different meaning, so the same number does not mean the same thing across the register. The lookup above gives the current meaning; the periods block gives both. Code 1: anden afdeling, then hjemmet ekskl. døgnistitution from 01.01.1995. Code 2: andet sygehus, then psykiatrisk hospital/sygehusafdeling from 01.01.1995. Code 3: alderdoms- eller plejehjem, then psykiatrisk dag/nathospital from 01.01.1995. Code 5: rekreationshjem, then plejehjem/institution from 01.01.1995. Every code in this variable stops by 31.12.2000, so it says nothing about later contacts.
- []{#cs-lpr_adm-c_ulykke}**`c_ulykke`, Ulykke (LPR2 c_ulykke):** Local LPR code list. Several codes have their own validity window, and a series that crosses one changes for administrative reasons alone. Not every code covers the whole register. The periods block gives the window for each one; codes stop being used at 31.12.1986.
- []{#cs-lpr_adm-icd8}**`icd8`, ICD-8:** Diagnosis codes as the patient registers stored them before 1994. Most are digits with no decimal point, so 446.30 is written 44630. Sundhedsdatastyrelsen's list also has codes that start with E (external causes of injury, such as E8000) or Y (examinations and observations, such as Y0099). None starts with D, which tells them apart from ICD-10 in SKS form. Nothing about them looks like ICD-10, which is what makes them easy to mistake for a broken column rather than a different classification. A study whose period starts before 1994 is reading two classifications out of one column. ICD-10 codes match nothing in the early years, and the usual substr(c_diag, 2, 4) returns a meaningless fragment of an ICD-8 code rather than failing, so nothing tells you it went wrong.

Where these values come from:

- **`pattype`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`sgh`:** [DST's TIMES page for SGH (value set D282170.TXT_SGH)](https://www.dst.dk/da/Statistik/dokumentation/Times/forebyggelsesregistret/sgh).
- **`icd10_sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`indm`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_udm`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_henm`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_kontaars`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`sex_lpr`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_andenbeh`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_blok`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_eakt`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_emek`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_emodpart`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_epart`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_ested`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_etraf`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_indform`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_indfra`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_senstat`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_udtil`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`c_ulykke`:** [Kodeark for Landspatientregisteret](https://www.esundhed.dk/-/media/Files/Dokumentation/Landspatientregisteret/5_Kodeark_LPR---pdf.ashx), published on [www.esundhed.dk](https://www.esundhed.dk/Dokumentation/DocumentationExtended?id=5).
- **`icd8`:** [Sundhedsdatastyrelsen's ICD-8 list (SGDklass_ICD8.txt)](https://filer.sundhedsdata.dk/sks/data/skscomplete/SGDklass_ICD8.txt).

</details>
