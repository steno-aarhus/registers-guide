<!-- Generated from schema/registers/lpr_a_resultater.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_RESULTATER in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_A_RESULTATER%20-%20Landspatientregistret%20(LPR3)%20-%20Oplysninger%20om%20resultatindberetninger.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`RES_INDB`](#var-lpr_a_resultater-res_indb) | character | code | Result report type code |

**Worth knowing about the columns above:**

- []{#var-lpr_a_resultater-res_indb}**`RES_INDB`:** Which mandatory result report this row belongs to, as an SKS code from the RAA branch. RAA01 is the cancer notification, RAA02 and RAA03 the birth reports for mother and child, RAA04 abortion, RAA05 injury and RAA08 implants; the list runs to RAA13 and grows over time. In LPR3 these reports replace the mandatory add-on codes, accident fields and birth table of LPR2. Look codes up in the [SKS browser](https://medinfo.dk/sks/brows.php).

<details>
<summary>All other columns (22)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`DW_EK_FORLOEB`](#var-lpr_a_resultater-dw_ek_forloeb)** | character | join key | Course identifier |
| **`DW_EK_KONTAKT`** | character | join key | Contact identifier |
| **`DW_EK_PROCEDUREREGISTRERING`** | character | join key | Procedure registration identifier |
| `DW_EK_RESULTATINDBERETNING` | character | identifier | Result report identifier |
| [`LPRINDBERETNINGSSYSTEM`](#var-lpr_a_resultater-lprindberetningssystem) | character | code | Reporting system |
| [`RES_INDB_ANS`](#var-lpr_a_resultater-res_indb_ans) | character | code | Result reported by code |
| `RES_INDB_ANS_INST` | character | code | Responsible institution code |
| `RES_INDB_LPR_ENTITY_ID` | character | code | Result report LPR entity ID |
| `RES_INDB_STATUS` | character | code | Result report status code |
| `RES_INDB_STATUS_TEKST` | character | derived | Result report status, text |
| `RES_INDB_TEKST` | character | derived | Result report type, text |
| `RES_INDB_TIDSPUNKT` | datetime | date | Result report time |
| [`RES_TYPE`](#var-lpr_a_resultater-res_type) | character | code | Result value type code |
| `RES_TYPE_TEKST` | character | derived | Result value type, text |
| [`RES_UDFOERT_TIDSPUNKT`](#var-lpr_a_resultater-res_udfoert_tidspunkt) | datetime | date | Result performed time |
| [`RES_VAERDI_PNR`](#var-lpr_a_resultater-res_vaerdi_pnr) | character | value | Result value, personal-number type |
| `RES_VAERDI_TAL` | numeric | value | Result value, numeric type |
| `RES_VAERDI_TEKST` | character | value | Result value, text type |
| `RES_VAERDI_TIDSPUNKT` | datetime | value | Result value, datetime type |
| `TRIGGERKODE` | character | code | Trigger code |
| `TRIGGERKODE_TEKST` | character | derived | Trigger, text |
| `TRIGGERTYPE` | character | code | Trigger type code |

- []{#var-lpr_a_resultater-dw_ek_forloeb}**`DW_EK_FORLOEB`:** A result report is always tied to at least a course, per LPR3_F's guidance (section 3.7) - dw_ek_forloeb should be the most reliably populated of the three join keys here.
- []{#var-lpr_a_resultater-lprindberetningssystem}**`LPRINDBERETNINGSSYSTEM`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-lpr_a_resultater-lprindberetningssystem).]{.col-codes}
- []{#var-lpr_a_resultater-res_indb_ans}**`RES_INDB_ANS`:** Reads as the responsible (ansvarlig) reporter of the result - not confirmed by DST documentation beyond the column name.
- []{#var-lpr_a_resultater-res_type}**`RES_TYPE`:** Marks which of the four RES_VAERDI_* typed columns is actually populated for this row - not confirmed by DST documentation, inferred from the four parallel typed value columns below.
- []{#var-lpr_a_resultater-res_udfoert_tidspunkt}**`RES_UDFOERT_TIDSPUNKT`:** When the underlying clinical event happened, distinct from res_indb_tidspunkt (when the report was submitted).
- []{#var-lpr_a_resultater-res_vaerdi_pnr}**`RES_VAERDI_PNR`:** One of four typed value columns (PNR/TAL/TEKST/TIDSPUNKT) for the same underlying result - only one should be populated per row, per res_type. Not confirmed by DST documentation.

</details>

*No published source gives a data type for 20 of these 23 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `DW_EK_FORLOEB`, `DW_EK_KONTAKT`.

**Joins to other registers:**

- `DW_EK_FORLOEB` joins to **LPR_A_FORLOEB** (many-to-one).
- `DW_EK_KONTAKT` joins to **LPR_A_KONTAKT** (many-to-one).
- `DW_EK_PROCEDUREREGISTRERING` joins to **LPR_A_PROCREGISTRERING** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |

What these code systems are:

- []{#cs-lpr_a_resultater-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
