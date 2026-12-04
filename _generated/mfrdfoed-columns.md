<!-- Generated from schema/registers/mfrdfoed.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRDFOED in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`FK_MFR`](#var-mfrdfoed-fk_mfr)** | character | join key |  |
| [`LEVENDE_ELLER_DOEDFOEDT`](#var-mfrdfoed-levende_eller_doedfoedt) | character | code |  |

**Worth knowing about the columns above:**

- []{#var-mfrdfoed-fk_mfr}**`FK_MFR`:** Foreign key back to mfr.yaml, same pattern as mfrhjmfo.yaml - not confirmed to match mfr's own cpr_barn specifically.
- []{#var-mfrdfoed-levende_eller_doedfoedt}**`LEVENDE_ELLER_DOEDFOEDT`:** Present here too even though this register is specifically the stillbirth detail table - presumably always "stillbirth" for every row, but not confirmed as a constant by DST's documentation.

<details>
<summary>All other columns (17)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`CPR_MODER`** | character | join key |  |
| **[`CPR_FADER`](#var-mfrdfoed-cpr_fader)** | character | join key |  |
| `FOEDSELSDATO` | date | date |  |
| `FOEDSELSKLOKKESLAET` | character | value |  |
| [`KOEN_BARN`](#var-mfrdfoed-koen_barn) | character | code |  |
| [`BARNSNUMMER_FLERFOLDSFOEDSEL`](#var-mfrdfoed-barnsnummer_flerfoldsfoedsel) | numeric | value |  |
| `GESTATIONSALDER_UGER` | numeric | value |  |
| `GESTATIONSALDER_DAGE_EFTER_UGER` | numeric | value |  |
| [`FOSTERPRAESENTATION`](#var-mfrdfoed-fosterpraesentation) | character | code |  |
| `VAEGT_BARN` | numeric | value |  |
| `LAENGDE_BARN` | numeric | value |  |
| `HOVEDOMFANG` | numeric | value |  |
| `ABDOMINALOMFANG` | numeric | value |  |
| `PLACENTAVAEGT` | numeric | value |  |
| [`MISDANNELSER`](#var-mfrdfoed-misdannelser) | character | code |  |
| [`SYGEHUS`](#var-mfrdfoed-sygehus) | character | code |  |
| [`BEMAERKNING`](#var-mfrdfoed-bemaerkning) | character | value |  |

- []{#var-mfrdfoed-cpr_fader}**`CPR_FADER`:** The father's CPR-number - a column mfr.yaml and mfrhjmfo.yaml do not carry, specific to this stillbirth-detail table.
- []{#var-mfrdfoed-koen_barn}**`KOEN_BARN`:** Value codes not given by DST's page - not confirmed to share `koen` or `mfr_koen`'s encoding.
- []{#var-mfrdfoed-barnsnummer_flerfoldsfoedsel}**`BARNSNUMMER_FLERFOLDSFOEDSEL`:** The child's number within a multiple birth, by the variable name - matching mfrhjmfo.yaml's own BARNSNUMMER_FLERFOLDSFOEDSEL.
- []{#var-mfrdfoed-fosterpraesentation}**`FOSTERPRAESENTATION`:** Not confirmed to share mfr_fosterpraesentation.yaml's DUP*/RGAD* SKS coding - this register predates the 2019+ restructuring entirely.
- []{#var-mfrdfoed-misdannelser}**`MISDANNELSER`:** Congenital malformations, by the variable name - matching mfrhjmfo.yaml's own MISDANNELSER.
- []{#var-mfrdfoed-sygehus}**`SYGEHUS`:** A hospital identifier, unencoded by name - not confirmed whether this is a SHAK code or something else, DST's page does not say.
- []{#var-mfrdfoed-bemaerkning}**`BEMAERKNING`:** A free-text remark field, by the variable name (bemærkning = remark/comment).

</details>

*No published source gives a data type for 19 of these 19 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `FK_MFR`.

**Joins to other registers:**

- `FK_MFR` joins to **MFR** (one-to-one).
- `CPR_MODER` joins to **BEF** (many-to-one).
