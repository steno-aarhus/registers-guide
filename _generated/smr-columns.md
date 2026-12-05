<!-- Generated from schema/registers/smr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [SMR in Sundhedsdatastyrelsen's documentation](https://cdn1.gopublic.dk/sundhedsdatastyrelsen/Media/639178923683784980/datadeklaration-smr-v2-juni-2026.pdf)

**More in this guide:** [Hospital medication: completeness by region and drug](hospital-medication.qmd#completeness).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`k_adm_id`](#var-smr-k_adm_id) | character | identifier | Administration identifier |
| [`k_region_id`](#var-smr-k_region_id) | character | code | Reporting region |
| [`d_adm`](#var-smr-d_adm) | datetime | date | Administration time |
| **[`v_cpr`](#var-smr-v_cpr)** | character | join key | Personal identifier |
| [`v_adm_dosis`](#var-smr-v_adm_dosis) | numeric | value | Dose given or dispensed |
| [`c_atc`](#var-smr-c_atc) | character | code | ATC code |
| [`c_slettet`](#var-smr-c_slettet) | integer | code | Deleted |

**Worth knowing about the columns above:**

- []{#var-smr-k_adm_id}**`k_adm_id`:** Unique only together with `k_region_id`. Under reporting guide 2.0 it is a new synthetic key that "Er ikke kompatibel, med nøglen i version 1.x", so it cannot link rows from before and after a region's move to 2.0.
- []{#var-smr-k_region_id}**`k_region_id`:** The region that gave or dispensed the medicine, not the patient's home region. The declaration says it holds the "regionsnummer" but publishes no code list, so check the values in your delivery before labelling them.
- []{#var-smr-d_adm}**`d_adm`:** A datetime, not a date. For a continuous infusion some regions report the start and some the take-down time, and this changed over time; see the region tables in section 4.1.11.
- []{#var-smr-v_cpr}**`v_cpr`:** The patient's CPR number or a replacement CPR number. Replacement numbers are not unique across regions, so SDS says to read this column together with `k_region_id`. Check the name in your delivery with `colnames()` before joining to `bef`.
- []{#var-smr-v_adm_dosis}**`v_adm_dosis`:** The dose given, or the total amount dispensed. Before reporting guide 2.0 several regions also reported dose 0 for administrations that were planned but not given, and the components of a mixture may carry no dose. Read it with `v_adm_dosis_enhed`.
- []{#var-smr-c_atc}**`c_atc`:** [Codes: [ATC (Anatomical Therapeutic Chemical)](#cs-smr-atc).]{.col-codes} The ATC code valid at the time of administration, at level 5 where possible. WHO revises ATC every year, so a drug can change code during your study period: filter on the old and the new code. Some rows from Midtjylland and Syddanmark have "ÅÅ" instead of an ATC code.
- []{#var-smr-c_slettet}**`c_slettet`:** 1 for a row that was reported and later deleted in the hospital system. Deleted rows stay in the register, so drop them before counting.

<details>
<summary>All other columns (26)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`k_ord_id`](#var-smr-k_ord_id) | character | identifier | Order identifier |
| [`c_sor`](#var-smr-c_sor) | character | code | Administering unit (SOR code) |
| `c_bruger_id` | character | identifier | Prescriber identifier |
| `d_ord_start` | datetime | date | Order start |
| [`d_ord_slut`](#var-smr-d_ord_slut) | datetime | date | Order end |
| [`c_ord_type`](#var-smr-c_ord_type) | character | code | Order type |
| [`c_indikation_kode`](#var-smr-c_indikation_kode) | character | code | Indication code |
| `v_indikation` | character | value | Indication text |
| [`c_adm_vej`](#var-smr-c_adm_vej) | character | code | Route of administration |
| [`c_adm_type`](#var-smr-c_adm_type) | character | code | Given or dispensed |
| [`c_kontakt_id`](#var-smr-c_kontakt_id) | character | identifier | LPR3 contact identifier |
| [`c_forloeb_id`](#var-smr-c_forloeb_id) | character | identifier | LPR3 course identifier |
| [`k_delelement_id`](#var-smr-k_delelement_id) | character | identifier | Component identifier |
| [`v_adm_dosis_enhed`](#var-smr-v_adm_dosis_enhed) | character | code | Dose unit |
| [`c_varenummer`](#var-smr-c_varenummer) | character | code | Package number |
| [`v_drugid`](#var-smr-v_drugid) | character | code | Drug identifier |
| [`v_laegemiddelnavn`](#var-smr-v_laegemiddelnavn) | character | value | Drug name |
| [`v_laegemiddelform`](#var-smr-v_laegemiddelform) | character | value | Pharmaceutical form |
| [`v_styrke_num`](#var-smr-v_styrke_num) | numeric | value | Strength |
| `v_styrke_enhed` | character | code | Strength unit |
| [`v_pakningsstoerrelse_num`](#var-smr-v_pakningsstoerrelse_num) | numeric | value | Package size |
| `v_pakningsstoerrelse_enhed` | character | code | Package size unit |
| [`v_omkostning_srip`](#var-smr-v_omkostning_srip) | numeric | value | Package purchase price |
| `d_omkostning_srip` | datetime | date | Price date |
| [`d_aendret`](#var-smr-d_aendret) | datetime | date | Changed |
| `d_oprettet` | datetime | date | Created |

- []{#var-smr-k_ord_id}**`k_ord_id`:** One order (ordination) covers one or more administrations. New in reporting guide 2.0, so empty for a region still reporting under 1.x.
- []{#var-smr-c_sor}**`c_sor`:** The unit that gave or dispensed the medicine, from the Sundhedsvæsenets Organisationsregister (SOR). Not always the unit responsible for the contact. Missing for Hovedstaden and Sjælland and partly for Nordjylland, which did not use SOR codes until March 2022.
- []{#var-smr-d_ord_slut}**`d_ord_slut`:** Syddanmark has many orders that were never ended, so an empty end does not mean the order is still running.
- []{#var-smr-c_ord_type}**`c_ord_type`:** One of "efter skema", "engangs", "flergangsfast" or "flergangs-PN" (scheduled, single, fixed repeated, or as needed). Hovedstaden and Sjælland send "Ukendt" when the frequency was written as free text.
- []{#var-smr-c_indikation_kode}**`c_indikation_kode`:** A code from the Danish Medicines Agency's LMS files, not a diagnosis code. Empty or "Ukendt" when the indication was free text, and empty for some cancer drugs given intravenously in outpatient care in Midtjylland.
- []{#var-smr-c_adm_vej}**`c_adm_vej`:** A code from the LMS11 file, such as OR (oral) or IV (intravenous). Can be empty, and Syddanmark used long text instead of the code until May 2022.
- []{#var-smr-c_adm_type}**`c_adm_type`:** "Givet" (given to the patient) or "Udleveret" (dispensed for the patient to take home). Nordjylland reports dispensed medicine only from April 2025.
- []{#var-smr-c_kontakt_id}**`c_kontakt_id`:** The identifier of the contact the region reported to LPR3. Missing for Hovedstaden and Sjælland and partly for Nordjylland. Whether it matches the contact identifier in your own LPR delivery is not stated, so check the match rate before relying on the link.
- []{#var-smr-c_forloeb_id}**`c_forloeb_id`:** The identifier of the course element the region reported to LPR3, with the same gaps as `c_kontakt_id`.
- []{#var-smr-k_delelement_id}**`k_delelement_id`:** Each drug in a mixture has its own component. New in reporting guide 2.0.
- []{#var-smr-v_adm_dosis_enhed}**`v_adm_dosis_enhed`:** Under reporting guide 2.0 the unit must be on SDS's national list of dose units. Before that each region used its own list, and in Hovedstaden and Sjælland the unit can be a rate or a concentration (mg/kg, mg/ml) rather than an amount.
- []{#var-smr-c_varenummer}**`c_varenummer`:** Identifies a package of a medicine. Often found by an algorithm rather than scanned, and some regions record the product ordered rather than the one actually used, so do not read it as the exact product given.
- []{#var-smr-v_drugid}**`v_drugid`:** Identifies a product by strength, form and manufacturer, independent of package size. One drug identifier can have several package numbers.
- []{#var-smr-v_laegemiddelnavn}**`v_laegemiddelnavn`:** The trade name. Some regions add the strength for combination products, so the same drug can appear under more than one name.
- []{#var-smr-v_laegemiddelform}**`v_laegemiddelform`:** The declaration's heading spells it V_LAEGEMIDDELFORM and its overview table V_LAEGEMIDDEL_FORM. Check which one your delivery uses.
- []{#var-smr-v_styrke_num}**`v_styrke_num`:** -1 for combination products, so exclude negative values before any calculation with strength.
- []{#var-smr-v_pakningsstoerrelse_num}**`v_pakningsstoerrelse_num`:** Midtjylland, Syddanmark and Nordjylland (until April 2025) reported whole numbers, so a small package size can appear as 0.
- []{#var-smr-v_omkostning_srip}**`v_omkostning_srip`:** The last recorded purchase price of one package, not the cost of the dose given. Not reported by Hovedstaden and Sjælland, and -1 in Syddanmark when no price was found.
- []{#var-smr-d_aendret}**`d_aendret`:** When the row last changed, including deletion. In some regions this is when the extract noticed the change, not when it happened.

</details>

*No published source gives a data type for 29 of these 33 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `v_cpr`.

**Joins to other registers:**

- `v_cpr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `atc` | Not listed here - see [DST's classification](https://atcddd.fhi.no/atc/structure_and_principles/) |

What these code systems are:

- []{#cs-smr-atc}**`atc`, ATC (Anatomical Therapeutic Chemical):** The WHO classification of medicines. Five cumulative levels: 1 character (anatomical main group), 3 (therapeutic subgroup), 4 (pharmacological subgroup), 5 (chemical subgroup), 7 (chemical substance). Each level repeats the levels above it and adds characters, so C09AA05 contains C, C09, C09A and C09AA. As a rule, filter on the full 7-character code rather than on the level columns: `atc2` holds three characters, so a longer pattern matched against it can never match, and it returns nothing at all with no error. The level columns are well suited to grouping, and to filtering when every code you want is the same length as the column.

Where these values come from:

- **`atc`:** [WHO ATC/DDD Index](https://atcddd.fhi.no/atc/structure_and_principles/).

</details>
