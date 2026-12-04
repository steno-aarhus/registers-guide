<!-- Generated from schema/registers/mfrakmpl.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRAKMPL in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`FK_MFR`](#var-mfrakmpl-fk_mfr)** | character | join key |  |

**Worth knowing about the columns above:**

- []{#var-mfrakmpl-fk_mfr}**`FK_MFR`:** By its name, a foreign key back to mfr.yaml, the same pattern as mfrhjmfo.yaml's own FK_MFR - not confirmed to match the same column on mfr's side (assumed cpr_barn).

<details>
<summary>All other columns (2)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`KODETYPE`](#var-mfrakmpl-kodetype) | character | code |  |
| [`SKSKODE`](#var-mfrakmpl-skskode) | character | code |  |

- []{#var-mfrakmpl-kodetype}**`KODETYPE`:** Type of the SKSKODE value on this row (e.g. diagnosis vs procedure), by the variable name. No values documented anywhere DST publishes.
- []{#var-mfrakmpl-skskode}**`SKSKODE`:** No `code_system` attached: an open SKS code space restricted (by the register's own name and its correspondence to mfr.yaml's markoer_andre_foedselskomplikati) to codes relevant to other birth complications not covered by the more specific sub-cuts, but the exact restriction is not documented by DST - same reasoning as mfr_nyfoedte.yaml's Kejsersnit column.

</details>

*No published source gives a data type for 3 of these 3 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `FK_MFR`.

**Joins to other registers:**

- `FK_MFR` joins to **MFR** (many-to-one).
