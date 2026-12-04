<!-- Generated from schema/registers/mfrhjmfo.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRHJMFO in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/MFRHJMFO%20-%20Hjemmef%C3%B8dsler%20fra%20det%20medicinske%20f%C3%B8dselsregister.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`FK_MFR`](#var-mfrhjmfo-fk_mfr)** | character | join key |  |

**Worth knowing about the columns above:**

- []{#var-mfrhjmfo-fk_mfr}**`FK_MFR`:** By its name, a foreign key back to mfr.yaml's own row for this birth. The exact column it matches on mfr.yaml's side (assumed here to be cpr_barn, mfr.yaml's own join_keys) is not confirmed by either variable list, since neither page documents the join.

<details>
<summary>All other columns (31)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| **`CPR_MODER`** | character | join key |  |  |
| `FOEDSELSDATO` | date | date |  |  |
| `FOEDSELSKLOKKESLAET` | character | value |  |  |
| [`KOEN_BARN`](#var-mfrhjmfo-koen_barn) | character | code |  |  |
| `LEVENDE_ELLER_DOEDFOEDT` | character | code |  |  |
| `ENKELT_ELLER_FLERFOLDSFOEDSEL` | character | code |  |  |
| [`BARNSNUMMER_FLERFOLDSFOEDSEL`](#var-mfrhjmfo-barnsnummer_flerfoldsfoedsel) | numeric | value |  | 1997 to 2008 |
| `GESTATIONSALDER_UGER` | numeric | value |  |  |
| [`GESTATIONSALDER_DAGE_EFTER_UGER`](#var-mfrhjmfo-gestationsalder_dage_efter_uger) | numeric | value |  |  |
| [`TERMINSDATO`](#var-mfrhjmfo-terminsdato) | date | date |  |  |
| `PARITET` | numeric | value |  |  |
| `NORMAL_GRAVIDITET` | character | code |  | 2002 to 2018 |
| [`RISIKOFAKTORER`](#var-mfrhjmfo-risikofaktorer) | character | value |  |  |
| [`RYGERSTATUS_MODER`](#var-mfrhjmfo-rygerstatus_moder) | character | code |  |  |
| `VAEGT_BARN` | numeric | value |  |  |
| `LAENGDE_BARN` | numeric | value |  |  |
| `HOVEDOMFANG` | numeric | value |  |  |
| `ABDOMINALOMFANG` | numeric | value |  |  |
| `PLACENTAVAEGT` | numeric | value |  |  |
| `APGARSCORE_EFTER5MINUTTER` | numeric | value |  |  |
| [`TEGN_PAA_ASPHXI`](#var-mfrhjmfo-tegn_paa_asphxi) | character | code |  |  |
| [`FOSTERPRAESENTATION`](#var-mfrhjmfo-fosterpraesentation) | character | code |  |  |
| [`MISDANNELSER`](#var-mfrhjmfo-misdannelser) | character | code |  |  |
| [`AMNITOMI_UNDER_FOEDSEL_HSP`](#var-mfrhjmfo-amnitomi_under_foedsel_hsp) | character | code | AMNITOMI_UNDER_FOEDSEL_HSP |  |
| `EPISIOTOMI` | character | code |  |  |
| [`FOEDSELSKODER`](#var-mfrhjmfo-foedselskoder) | character | code |  |  |
| [`BESOEGHOSJORDEMODER`](#var-mfrhjmfo-besoeghosjordemoder) | character | value |  |  |
| [`BESOEGHOSLAEGE`](#var-mfrhjmfo-besoeghoslaege) | character | value |  |  |
| [`BESOEGHOSSPECIALLAEGE`](#var-mfrhjmfo-besoeghosspeciallaege) | character | value |  |  |
| `INSTITUTION_INTERN` | character | code |  |  |
| [`TIMES`](#var-mfrhjmfo-times) | numeric | value |  |  |

- []{#var-mfrhjmfo-koen_barn}**`KOEN_BARN`:** Value codes not given by DST's page - not confirmed to share `koen` or `mfr_koen`'s encoding.
- []{#var-mfrhjmfo-barnsnummer_flerfoldsfoedsel}**`BARNSNUMMER_FLERFOLDSFOEDSEL`:** Not continuously available across its own 1997-2008 window: check per-year before assuming this column exists for a given year.
- []{#var-mfrhjmfo-gestationsalder_dage_efter_uger}**`GESTATIONSALDER_DAGE_EFTER_UGER`:** The remainder days beyond GESTATIONSALDER_UGER's whole weeks, by the variable name.
- []{#var-mfrhjmfo-terminsdato}**`TERMINSDATO`:** Estimated due date, by the variable name. Not available for year 2000 specifically.
- []{#var-mfrhjmfo-risikofaktorer}**`RISIKOFAKTORER`:** Not available for year 2003 specifically.
- []{#var-mfrhjmfo-rygerstatus_moder}**`RYGERSTATUS_MODER`:** The mother's smoking status for home births specifically. Not confirmed to share `tobaksforbrug`'s DUT*/RGAB* SKS coding: this register predates the 2019+ restructuring entirely and DST's page gives no value definitions to check against.
- []{#var-mfrhjmfo-tegn_paa_asphxi}**`TEGN_PAA_ASPHXI`:** Signs of asphyxia (birth asphyxia), by the variable name.
- []{#var-mfrhjmfo-fosterpraesentation}**`FOSTERPRAESENTATION`:** Fetal presentation for home births specifically. Not confirmed to share `mfr_fosterpraesentation`'s DUP*/RGAD* SKS coding: this register predates the 2019+ restructuring entirely.
- []{#var-mfrhjmfo-misdannelser}**`MISDANNELSER`:** Congenital malformations, by the variable name.
- []{#var-mfrhjmfo-amnitomi_under_foedsel_hsp}**`AMNITOMI_UNDER_FOEDSEL_HSP`:** Membrane rupture during labour (HSP), by the variable name - the same induction method mfr_nyfoedte.yaml's Igangsaettelse_HSP describes for the 2019+ era.
- []{#var-mfrhjmfo-foedselskoder}**`FOEDSELSKODER`:** Plural in name; likely holds more than one delivery-related code per row rather than a single simple value, but this is not confirmed.
- []{#var-mfrhjmfo-besoeghosjordemoder}**`BESOEGHOSJORDEMODER`:** Visit(s) to a midwife, by the variable name.
- []{#var-mfrhjmfo-besoeghoslaege}**`BESOEGHOSLAEGE`:** Visit(s) to a doctor (general practitioner), by the variable name.
- []{#var-mfrhjmfo-besoeghosspeciallaege}**`BESOEGHOSSPECIALLAEGE`:** Visit(s) to a specialist doctor, by the variable name.
- []{#var-mfrhjmfo-times}**`TIMES`:** Hours, by the variable name - possibly labour duration, not confirmed.

</details>

*No published source gives a data type for 32 of these 32 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `FK_MFR`.

**Joins to other registers:**

- `FK_MFR` joins to **MFR** (one-to-one).
- `CPR_MODER` joins to **BEF** (many-to-one).
