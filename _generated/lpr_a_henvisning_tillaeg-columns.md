<!-- Generated from schema/registers/lpr_a_henvisning_tillaeg.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_HENVISNING_TILLAEG in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`HENV_AARSAG_TILL`](#var-lpr_a_henvisning_tillaeg-henv_aarsag_till) | character | code | Referral reason addendum code |

**Worth knowing about the columns above:**

- []{#var-lpr_a_henvisning_tillaeg-henv_aarsag_till}**`HENV_AARSAG_TILL`:** An add-on code (tillaegskode) to the referral reason on a contact or course. Recording a referral reason is generally voluntary, and Sundhedsdatastyrelsen found no contact with one when it wrote its guidance in March 2022, so expect this table to be sparse or empty.

<details>
<summary>All other columns (4)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`DW_EK_FORLOEB`** | character | join key | Course identifier |
| **[`DW_EK_KONTAKT`](#var-lpr_a_henvisning_tillaeg-dw_ek_kontakt)** | character | join key | Contact identifier |
| `HENV_AARSAG_TILL_TEKST` | character | derived | Referral reason addendum, text |
| [`LPRINDBERETNINGSSYSTEM`](#var-lpr_a_henvisning_tillaeg-lprindberetningssystem) | character | code | Reporting system |

- []{#var-lpr_a_henvisning_tillaeg-dw_ek_kontakt}**`DW_EK_KONTAKT`:** A referral reason can be registered on a course OR a contact (Sundhedsdatastyrelsen's LPR3_F guidance, section 3.10): a row here may have one of dw_ek_forloeb/dw_ek_kontakt populated and the other empty, not necessarily both.
- []{#var-lpr_a_henvisning_tillaeg-lprindberetningssystem}**`LPRINDBERETNINGSSYSTEM`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-lpr_a_henvisning_tillaeg-lprindberetningssystem).]{.col-codes}

</details>

*No published source gives a data type for 5 of these 5 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `DW_EK_FORLOEB`, `DW_EK_KONTAKT`.

**Joins to other registers:**

- `DW_EK_FORLOEB` joins to **LPR_A_FORLOEB** (many-to-one).
- `DW_EK_KONTAKT` joins to **LPR_A_KONTAKT** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |

What these code systems are:

- []{#cs-lpr_a_henvisning_tillaeg-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
