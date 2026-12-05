<!-- Generated from schema/registers/mfr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFR in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/MFR%20-%20Levendef%C3%B8dte%20fra%20det%20medicinske%20f%C3%B8dselsregister.html)

**More in this guide:** [Pregnancy and birth: which table holds what](pregnancy-and-birth.qmd#tables); [Family links: the mother at birth from the Medical Birth Register](family-links.qmd#mfr).

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| `alder_moder` | numeric | value | Mother's age |  |
| [`bmi_moder`](#var-mfr-bmi_moder) | numeric | value | Mother's BMI | 2003 to 2018 |
| **[`cpr_barn`](#var-mfr-cpr_barn)** | character | join key | Child's CPR number |  |
| **[`cpr_moder`](#var-mfr-cpr_moder)** | character | join key | Mother's CPR number |  |
| [`flerfoldsfoedsel_beregnet`](#var-mfr-flerfoldsfoedsel_beregnet) | character | code | Child's order in a multiple birth (derived) |  |
| [`gestationsalder_dage`](#var-mfr-gestationsalder_dage) | numeric | value | Gestational age in days |  |
| `hoejde_moder` | numeric | value | Mother's height (cm) | 2003 to 2018 |
| `laengde_barn` | character | code | Child's length (cm) |  |
| [`paritet`](#var-mfr-paritet) | numeric | value | Parity: completed pregnancies including stillbirths, counting this birth |  |
| [`rygerstatus_moder`](#var-mfr-rygerstatus_moder) | character | code | Mother's smoking status in pregnancy |  |
| `vaegt_barn` | numeric | value | Child's weight (grams) |  |
| [`vaegt_moder`](#var-mfr-vaegt_moder) | numeric | value | Mother's weight | 2003 to 2018 |

**Worth knowing about the columns above:**

- []{#var-mfr-bmi_moder}**`bmi_moder`:** Only from 2003, unlike most of the register, which starts in 1997.
- []{#var-mfr-cpr_barn}**`cpr_barn`:** The child's CPR number, which is how the register joins to every other register about the child.
- []{#var-mfr-cpr_moder}**`cpr_moder`:** The mother's CPR number. There is a row per child, so a mother of three appears three times. See: [Family links: the mother at birth from the Medical Birth Register](family-links.qmd#mfr).
- []{#var-mfr-flerfoldsfoedsel_beregnet}**`flerfoldsfoedsel_beregnet`:** See: [Pregnancy and birth: how multiple births appear](pregnancy-and-birth.qmd#multiples-records).
- []{#var-mfr-gestationsalder_dage}**`gestationsalder_dage`:** Gestational age in days, not weeks. Divide by 7 for the usual clinical scale. See: [Pregnancy and birth: gestational age and preterm birth](pregnancy-and-birth.qmd#gestational-age).
- []{#var-mfr-paritet}**`paritet`:** Parity. Counts previous births, so it is not the same as the number of children currently alive. See: [Pregnancy and birth: what the parity variable means](pregnancy-and-birth.qmd#parity-definition).
- []{#var-mfr-rygerstatus_moder}**`rygerstatus_moder`:** [Codes: [Rygerstatus moder (MFR 1997-2018, two-digit code)](#cs-mfr-mfr_rygerstatus).]{.col-codes} A two-digit code (00, 10, 11, 20-23, 29, 99) without the DUT or RGAB prefix the same categories carry elsewhere, plus empty strings for nothing recorded. Convert those with na_if(rygerstatus_moder, "") before anything else: is.na("") is FALSE. This table starts in 1997, the year the nine categories were introduced. In 1991-1996 the Medical Birth Register recorded smoking only as smoker or non-smoker (Lindbo et al. 2022, doi:10.2147/CLEP.S368826), and those years are not in this table.
- []{#var-mfr-vaegt_moder}**`vaegt_moder`:** Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives the unit as grams, but for an adult's weight that may be an error in the documentation; check the range in your data before converting.

<details>
<summary>All other columns (79)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| `abdominalomfang` | numeric | value | Child's abdominal circumference (cm) |  |
| `abruptio` | character | code | Placental abruption (ICD-10 code) |  |
| `afdeling` | character | code | Hospital department |  |
| `alderveddoed_dage_barn` | numeric | value | Child's age at death (days) |  |
| `alder_fader` | numeric | value | Father's age |  |
| `amnioinfusion` | character | code | Amnioinfusion during birth (SKS procedure code) | 1998 to 2018 |
| `amnitomi_under_foedsel_hsp` | character | code | Amniotomy (SKS procedure code, or 1 = performed) |  |
| `andensutur` | character | code | Other suture after birth (SKS procedure code) |  |
| `apgarscore_efter5minutter` | numeric | value | Apgar score at 5 minutes (0-10, 99 = unknown) |  |
| `barnslevendenr_flerfoldfoedsel` | numeric | value | Live-born number in a multiple birth |  |
| `barnsnummer_flerfoldsfoedsel` | numeric | value | Number in a multiple birth |  |
| `besoeghosjordemoder` | character | code | Number of midwife visits during pregnancy |  |
| `besoeghoslaege` | character | code | Number of GP visits during pregnancy |  |
| `besoeghosspeciallaege` | character | code | Number of specialist visits during pregnancy |  |
| `bopaelskommune_moder` | character | code | Mother's municipality of residence |  |
| [`cpapbeh_neonatalafdeling`](#var-mfr-cpapbeh_neonatalafdeling) | character | code | Admitted to neonatal unit and given CPAP (SKS treatment code) | 2000 to 2018 |
| **`cpr_fader`** | character | join key | Father's CPR number |  |
| `disproportio` | character | code | Disproportion (obstructed labour from abnormal pelvis, ICD-10 code) |  |
| `doedsdato_barn` | date | date | Child's date of death |  |
| `doedsdato_moder` | date | date | Mother's date of death |  |
| `epiduralblokade` | character | code | Epidural block (SKS treatment or anaesthesia code) | 2000 to 2018 |
| `episiotomi` | character | code | Episiotomy (SKS procedure code, or 1 = performed) |  |
| `fastsiddendemoderkage` | character | code | Retained placenta and membranes without bleeding (ICD-10 code) |  |
| `flerfoldsgraviditet` | character | code | Multiple pregnancy diagnosis (ICD-10 code) |  |
| `foedested` | character | code | Place of birth (SKS code) |  |
| `foedselsaar` | character | code | Year of birth |  |
| `foedselsdato` | date | date | Child's date of birth |  |
| `foedselsdiagnose_moder` | character | code | Mother's birth diagnosis |  |
| `foedselsloebenummer` | numeric | value | Birth serial number |  |
| `foedselstime` | character | code | Hour of birth |  |
| `fosterpraesentation` | character | code | Fetal presentation (DUP codes) |  |
| `hjemmebesoeg` | character | code | Home visit | 2003 to 2018 |
| `hovedomfang` | numeric | value | Child's head circumference |  |
| `intrauterin_asfyxi` | character | code | Intrauterine asphyxia, threatened fetal hypoxia (SKS diagnosis code) |  |
| `intrauterin_palpation` | character | code | Manual exploration of the uterus after birth (SKS procedure code) |  |
| `kejsersnit_modersoenske` | character | code | Caesarean section at the mother's request | 2002 to 2018 |
| `koen_barn` | character | code | Child's sex |  |
| [`levende_eller_doedfoedt`](#var-mfr-levende_eller_doedfoedt) | character | code | Live birth or stillbirth |  |
| [`markoer_accreta`](#var-mfr-markoer_accreta) | character | code | Marker: Placenta accreta |  |
| [`markoer_anaestesi_til_operation`](#var-mfr-markoer_anaestesi_til_operation) | character | code | Marker: Anaesthesia for surgery | 2000 to 2018 |
| [`markoer_andre_foedselskomplikati`](#var-mfr-markoer_andre_foedselskomplikati) | character | code | Marker: Other birth complications |  |
| [`markoer_b_misdannelse`](#var-mfr-markoer_b_misdannelse) | character | code | Marker: Malformation in the child |  |
| [`markoer_cardiomyopati`](#var-mfr-markoer_cardiomyopati) | character | code | Marker: Cardiomyopathy |  |
| [`markoer_graviditetskomplikatio`](#var-mfr-markoer_graviditetskomplikatio) | character | code | Marker: Pregnancy complications |  |
| [`markoer_haemoperitoneum`](#var-mfr-markoer_haemoperitoneum) | character | code | Marker: Haemoperitoneum |  |
| [`markoer_hjemmefoedsel_beregnet`](#var-mfr-markoer_hjemmefoedsel_beregnet) | character | code | Marker: Home birth (derived) |  |
| [`markoer_igangsaettelse`](#var-mfr-markoer_igangsaettelse) | character | code | Marker: Induction of labour |  |
| [`markoer_infektioner`](#var-mfr-markoer_infektioner) | character | code | Marker: Infections |  |
| [`markoer_kejsersnit`](#var-mfr-markoer_kejsersnit) | character | code | Marker: Caesarean section |  |
| [`markoer_medicinske_sygdomme`](#var-mfr-markoer_medicinske_sygdomme) | character | code | Marker: Medical conditions |  |
| [`markoer_navlesnorsblod_analyse`](#var-mfr-markoer_navlesnorsblod_analyse) | character | code | Marker: Umbilical cord blood analysis | 2003 to 2018 |
| [`markoer_perineal_bristning`](#var-mfr-markoer_perineal_bristning) | character | code | Marker: Perineal tear |  |
| [`markoer_post_partum_bloedning`](#var-mfr-markoer_post_partum_bloedning) | character | code | Marker: Postpartum haemorrhage |  |
| [`markoer_ruptur`](#var-mfr-markoer_ruptur) | character | code | Marker: Uterine rupture |  |
| [`markoer_smertelindring`](#var-mfr-markoer_smertelindring) | character | code | Marker: Pain relief | 1999 to 2018 |
| [`markoer_ultralyd`](#var-mfr-markoer_ultralyd) | character | code | Marker: Ultrasound | 1999 to 2018 |
| [`markoer_vestimulation`](#var-mfr-markoer_vestimulation) | character | code | Marker: Labour stimulation | 1999 to 2018 |
| [`markoer_ydre_vending`](#var-mfr-markoer_ydre_vending) | character | code | Marker: External cephalic version |  |
| `navlesnorsfremfald` | character | code | Umbilical cord prolapse (SKS diagnosis code) |  |
| `pk_mfr` | character | code | Primary key, joins to fk_mfr in the satellite tables |  |
| `placentavaegt` | numeric | value | Placental weight (grams) |  |
| `polyhydramnios` | character | code | Polyhydramnios (SKS diagnosis code) |  |
| `pprom` | character | code | Preterm prelabour rupture of membranes (ICD-10 code) |  |
| `praevia` | character | code | Placenta praevia (ICD-10 code) |  |
| `prom` | character | code | Prelabour rupture of membranes (ICD-10 code) |  |
| [`respiratorbeh_neonatalafdeling`](#var-mfr-respiratorbeh_neonatalafdeling) | character | code | Admitted to neonatal unit and given ventilator treatment (1 = yes) | 2000 to 2018 |
| `sengedage_beregnet_barn` | numeric | value | Child's bed days for the birth admission (derived) |  |
| `sengedage_beregnet_moder` | numeric | value | Mother's bed days for the birth admission (derived) |  |
| `sengedage_neonatalafdeling_barn` | numeric | value | Bed days in a neonatal unit, if transferred |  |
| `sepsis_barn` | character | code | Sepsis in the child (ICD-10 code) |  |
| [`skalp_blodproeve`](#var-mfr-skalp_blodproeve) | character | code | Fetal scalp blood sampling, scalp pH (SKS treatment code) | 2000 to 2018 |
| `suturcollum` | character | code | Suture of the cervix after birth (SKS procedure code) |  |
| `sygehus` | character | code | Hospital code |  |
| `tang_forloesning` | character | code | Forceps delivery (SKS procedure code) |  |
| `tegn_paa_asphyxi` | character | code | Signs of asphyxia (ICD-10 code) |  |
| [`tidligerefoedsler_i_danmark`](#var-mfr-tidligerefoedsler_i_danmark) | character | code | Number of previous births in Denmark |  |
| [`tidligerekejsersnit_i_danmark`](#var-mfr-tidligerekejsersnit_i_danmark) | character | code | Number of previous caesarean sections in Denmark |  |
| `tidligerespontaneaborter` | character | code | Number of previous spontaneous abortions |  |
| `vakuumekstraktion` | character | code | Vacuum extraction (SKS procedure code) |  |

- []{#var-mfr-cpapbeh_neonatalafdeling}**`cpapbeh_neonatalafdeling`:** DST's variable list gives this column from 2000, but Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives it as valid from 2001. Check the first years in your own data before relying on them.
- []{#var-mfr-levende_eller_doedfoedt}**`levende_eller_doedfoedt`:** DST gives no values for this column. DST also delivers a separate stillbirth dataset, mfrdfoed, with the key FK_MFR. DST's documentation does not say whether stillborn children have rows in this table: count the values in your own delivery.
- []{#var-mfr-markoer_accreta}**`markoer_accreta`:** A flag only - the actual SKS-coded placenta accreta finding is in a separate dataset, mfraccre (see mfraccre.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_anaestesi_til_operation}**`markoer_anaestesi_til_operation`:** A flag only - the actual SKS-coded anaesthesia for an operation finding is in a separate dataset, mfranaes (see mfranaes.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_andre_foedselskomplikati}**`markoer_andre_foedselskomplikati`:** A flag only - the actual SKS-coded other birth complications not covered by the more specific sub-cuts finding is in a separate dataset, mfrakmpl (see mfrakmpl.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_b_misdannelse}**`markoer_b_misdannelse`:** A flag only - the actual SKS-coded congenital malformation finding is in a separate dataset, mfrmisda (see mfrmisda.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_cardiomyopati}**`markoer_cardiomyopati`:** A flag only - the actual SKS-coded cardiomyopathy finding is in a separate dataset, mfrcardi (see mfrcardi.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_graviditetskomplikatio}**`markoer_graviditetskomplikatio`:** A flag only - the actual SKS-coded pregnancy complications finding is in a separate dataset, mfrgkmpl (see mfrgkmpl.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_haemoperitoneum}**`markoer_haemoperitoneum`:** A flag only - the actual SKS-coded haemoperitoneum finding is in a separate dataset, mfrhaemo (see mfrhaemo.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_hjemmefoedsel_beregnet}**`markoer_hjemmefoedsel_beregnet`:** A flag only - the actual SKS-coded home births finding is in a separate dataset, mfrhjmfo (see mfrhjmfo.yaml), joined via FK_MFR. DST's variable list gives this column from 1997, but Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives it as valid from 2000. Check the first years in your own data before relying on them.
- []{#var-mfr-markoer_igangsaettelse}**`markoer_igangsaettelse`:** A flag only - the actual SKS-coded labour induction finding is in a separate dataset, mfrigang (see mfrigang.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_infektioner}**`markoer_infektioner`:** A flag only - the actual SKS-coded infections finding is in a separate dataset, mfrinfek (see mfrinfek.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_kejsersnit}**`markoer_kejsersnit`:** A flag only - the actual SKS-coded caesarean section finding is in a separate dataset, mfrkjsnt (see mfrkjsnt.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_medicinske_sygdomme}**`markoer_medicinske_sygdomme`:** A flag only - the actual SKS-coded medical conditions finding is in a separate dataset, mfrmedsg (see mfrmedsg.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_navlesnorsblod_analyse}**`markoer_navlesnorsblod_analyse`:** A flag only - the actual SKS-coded umbilical cord blood analysis, with the actual pH/base excess values finding is in a separate dataset, mfrnvlan (see mfrnvlan.yaml), joined via FK_MFR. Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives this as valid from 1998, while DST's variable list starts it in 2003, so DST may not deliver the years 1998-2002.
- []{#var-mfr-markoer_perineal_bristning}**`markoer_perineal_bristning`:** A flag only - the actual SKS-coded perineal tears finding is in a separate dataset, mfrbrist (see mfrbrist.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_post_partum_bloedning}**`markoer_post_partum_bloedning`:** A flag only - the actual SKS-coded postpartum blood loss, with the actual measured amount finding is in a separate dataset, mfrblodm (see mfrblodm.yaml), joined via FK_MFR. DST's variable list gives this column from 1997, but Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives it as valid from 2009. Check the first years in your own data before relying on them. The gap is twelve years, so a postpartum haemorrhage series built on this flag before 2009 is unlikely to mean what it means from 2009.
- []{#var-mfr-markoer_ruptur}**`markoer_ruptur`:** A flag only - the actual SKS-coded rupture finding is in a separate dataset, mfrruptu (see mfrruptu.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_smertelindring}**`markoer_smertelindring`:** A flag only - the actual SKS-coded pain relief finding is in a separate dataset, mfrsmlin (see mfrsmlin.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_ultralyd}**`markoer_ultralyd`:** A flag only - the actual SKS-coded ultrasound finding is in a separate dataset, mfrultra (see mfrultra.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_vestimulation}**`markoer_vestimulation`:** A flag only - the actual SKS-coded labour stimulation finding is in a separate dataset, mfrvestm (see mfrvestm.yaml), joined via FK_MFR.
- []{#var-mfr-markoer_ydre_vending}**`markoer_ydre_vending`:** A flag only - the actual SKS-coded external cephalic version finding is in a separate dataset, mfryvend (see mfryvend.yaml), joined via FK_MFR.
- []{#var-mfr-respiratorbeh_neonatalafdeling}**`respiratorbeh_neonatalafdeling`:** DST's variable list gives this column from 2000, but Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives it as valid from 2001. Check the first years in your own data before relying on them.
- []{#var-mfr-skalp_blodproeve}**`skalp_blodproeve`:** Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) gives this as valid from 1997, while DST's variable list starts it in 2000, so DST may not deliver the years 1997-1999.
- []{#var-mfr-tidligerefoedsler_i_danmark}**`tidligerefoedsler_i_danmark`:** In Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) the descriptions of this column and tidligerekejsersnit_i_danmark are swapped (this one is described as previous caesarean sections). The labels here follow the column names. Check which is which in your data: previous caesareans cannot outnumber previous births.
- []{#var-mfr-tidligerekejsersnit_i_danmark}**`tidligerekejsersnit_i_danmark`:** In Sundhedsdatastyrelsen's documentation of the birth register for 1997-2018 (Dokumentation_Foedselsregisteret_1997_2018.xlsx) the descriptions of this column and tidligerefoedsler_i_danmark are swapped (this one is described as previous births). The labels here follow the column names. Check which is which in your data: previous caesareans cannot outnumber previous births.

</details>

*No published source gives a data type for 91 of these 91 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `cpr_barn`.

**Joins to other registers:**

- `cpr_barn` joins to **BEF** (many-to-one).
- `cpr_moder` joins to **BEF** (many-to-one).
- `cpr_fader` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `mfr_rygerstatus` | `00` Moder ryger ikke, `10` Moder ophørt med rygning i 1. trimester, `11` Moder ophørt med rygning efter 1. trimester, `20` Moder ryger op til 5 cigaretter dagligt, `21` Moder ryger fra 6-10 cigaretter dagligt, `22` Moder ryger fra 11-20 cigaretter dagligt, `23` Moder ryger over 20 cigaretter dagligt, `29` Moder ryger, mængde ikke oplyst, `99` Moders rygestatus uoplyst |

What these code systems are:

- []{#cs-mfr-mfr_rygerstatus}**`mfr_rygerstatus`, Rygerstatus moder (MFR 1997-2018, two-digit code):** The mother's smoking status in pregnancy as it arrives in DST's MFR (Levendefoedte) column rygerstatus_moder: a bare two-digit code. The nine categories are the same as in the tobaksforbrug code system, which keys them with the SKS prefix (DUT20, RGAB20). Here the prefix is absent, so a lookup against tobaksforbrug matches nothing unless the prefix is added or removed first. Two kinds of missing, and R only sees one of them. 99 means the status was reported as unknown. An empty string ("") means nothing was recorded at all. is.na("") is FALSE, so empty strings pass every filter(!is.na(...)) and end up as their own category: convert them first with na_if(rygerstatus_moder, ""). Whether 99 and "" should be one missing category or two is a choice for the analysis.

Where these values come from:

- **`mfr_rygerstatus`:** [DSOG (Danish Society of Obstetrics and Gynaecology): kodeliste, April 2020](https://static1.squarespace.com/static/5467abcce4b056d72594db79/t/5ebe7e6216f2563dd8fa85fb/1589542505453/DSOG-kodeliste+april_2020-1.pdf).

</details>
