<!-- Generated from schema/registers/t_psyk_sksopr.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [T_PSYK_SKSOPR in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/PSYK_SKSOPR%20-%20Landspatientregistret%20psykiatri%20-%20oplysninger%20om%20operationer.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| [`c_opr`](#var-t_psyk_sksopr-c_opr) | character | code | Procedure code |

**Worth knowing about the columns above:**

- []{#var-t_psyk_sksopr-c_opr}**`c_opr`:** [Codes: [SKS procedure codes](#cs-t_psyk_sksopr-sks).]{.col-codes}

<details>
<summary>All other columns (7)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `c_oafd` | character | code | Performing department |
| [`c_oprart`](#var-t_psyk_sksopr-c_oprart) | character | code | Procedure code type |
| `c_osgh` | character | code | Performing hospital |
| [`c_tilopr`](#var-t_psyk_sksopr-c_tilopr) | character | code | Supplementary procedure code |
| `d_odto` | date | date | Procedure date |
| `v_ominut` | numeric | value | Procedure time, minutes |
| `v_otime` | numeric | value | Procedure time, hour |

- []{#var-t_psyk_sksopr-c_oprart}**`c_oprart`:** '+' marks a supplementary code held in c_tilopr, the same add-on mechanism as lpr_diag.yaml's diagnosis add-on codes.
- []{#var-t_psyk_sksopr-c_tilopr}**`c_tilopr`:** [Codes: [SKS procedure codes](#cs-t_psyk_sksopr-sks).]{.col-codes}

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |

What these code systems are:

- []{#cs-t_psyk_sksopr-sks}**`sks`, SKS procedure codes:** Sundhedsvaesenets Klassifikations System. The procedure branch of the same classification that supplies diagnosis codes, used in LPR_SKSOPR and LPR_SKSUBE. Surgical procedures sit under K, examinations and other non-surgical procedures under the remaining letters. The codes are hierarchical, so a prefix match selects a whole branch. That also makes it easy to select more than you meant: check how many characters your intended group actually needs before filtering with starts_with().

Where these values come from:

- **`sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).

</details>
