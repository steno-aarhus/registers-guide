<!-- Generated from schema/registers/mfrblodm.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [MFRBLODM in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`FK_MFR`](#var-mfrblodm-fk_mfr)** | character | join key |  |

**Worth knowing about the columns above:**

- []{#var-mfrblodm-fk_mfr}**`FK_MFR`:** Foreign key back to mfr.yaml, same pattern as mfrhjmfo.yaml - not confirmed to match mfr's own cpr_barn specifically.

<details>
<summary>All other columns (3)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| `KODETYPE` | character | code |  |  |
| [`SKSKODE`](#var-mfrblodm-skskode) | character | code |  |  |
| [`BLODMAENGDE`](#var-mfrblodm-blodmaengde) | numeric | value |  | 2009 to 2018 |

- []{#var-mfrblodm-skskode}**`SKSKODE`:** No `code_system` attached: an open SKS code space restricted to postpartum-bleeding-related codes by this register's own scope, not documented as a specific list anywhere DST publishes.
- []{#var-mfrblodm-blodmaengde}**`BLODMAENGDE`:** Only from 2009, while the rest of the register runs from 1997. The measured blood-loss quantity, by the variable name ("blodmængde" = blood amount). Unit (ml presumably) is not documented by DST anywhere this schema found.

</details>

*No published source gives a data type for 4 of these 4 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `FK_MFR`.

**Joins to other registers:**

- `FK_MFR` joins to **MFR** (many-to-one).
