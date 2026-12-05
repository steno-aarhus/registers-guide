<!-- Generated from schema/registers/lpr_a_procregistrering.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_A_PROCREGISTRERING in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_A_PROCREGISTRERING%20-%20Landspatientregisteret%20%28LPR3%29%20-%20Oplysninger%20om%20procedureregistreringer.html)

**More in this guide:** [SKS procedures from LPR2 and LPR3 in one table](register-reference.qmd#combination-across-the-full-period).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **[`dw_ek_kontakt`](#var-lpr_a_procregistrering-dw_ek_kontakt)** | character | join key | Contact identifier |
| [`proc_kode`](#var-lpr_a_procregistrering-proc_kode) | character | code | Procedure code |
| [`proc_starttidspunkt`](#var-lpr_a_procregistrering-proc_starttidspunkt) | datetime | date | Procedure start |
| [`proc_kode_type`](#var-lpr_a_procregistrering-proc_kode_type) | character | code | Procedure code type |
| `proc_sluttidspunkt` | datetime | date | Procedure end |
| [`proc_parent_kode`](#var-lpr_a_procregistrering-proc_parent_kode) | character | code | Parent procedure code |
| [`dw_ek_forloeb`](#var-lpr_a_procregistrering-dw_ek_forloeb) | character | code | Course identifier |
| [`flag_proc_uden_kont`](#var-lpr_a_procregistrering-flag_proc_uden_kont) | character | code | Procedure without a contact |
| [`lprindberetningssystem`](#var-lpr_a_procregistrering-lprindberetningssystem) | character | code | Reporting system |

**Worth knowing about the columns above:**

- []{#var-lpr_a_procregistrering-dw_ek_kontakt}**`dw_ek_kontakt`:** The key to lpr_a_kontakt, which is where pnr lives. This table carries no person identifier of its own. Empty by design for course procedures, which are done without the patient present (conferences, statements, analyses, assessments). Those carry dw_ek_forloeb instead. Sundhedsdatastyrelsen expects relatively few of them among the surgical procedures (Vejledning til LPR3_F, section 3.4).
- []{#var-lpr_a_procregistrering-proc_kode}**`proc_kode`:** [Codes: [SKS procedure codes](#cs-lpr_a_procregistrering-sks).]{.col-codes}
- []{#var-lpr_a_procregistrering-proc_starttidspunkt}**`proc_starttidspunkt`:** A datetime, not a date. as.Date() it before comparing with an index date.
- []{#var-lpr_a_procregistrering-proc_kode_type}**`proc_kode_type`:** "P" marks a procedure, "+" an add-on code. An add-on code modifies the procedure above it and is not a procedure in its own right, so counting all rows overcounts. LPR3 also has a third type, "I" for indication: the overall aim of the treatment or the specific indication for a procedure. Reporting it is voluntary, it is not a procedure, and the data do not say which of the other procedures on the contact or course it refers to. In Sundhedsdatastyrelsen's LPR3_F model the "I" rows sit only with the non-surgical procedures. Check whether your LPR_A table has them before counting (Vejledning til LPR3_F, sections 3.4-3.5).
- []{#var-lpr_a_procregistrering-proc_parent_kode}**`proc_parent_kode`:** [Codes: [SKS procedure codes](#cs-lpr_a_procregistrering-sks).]{.col-codes} LPR3 nests procedures the same way it nests diagnoses: an add-on code points at the procedure it belongs to.
- []{#var-lpr_a_procregistrering-dw_ek_forloeb}**`dw_ek_forloeb`:** One level above the contact. Where dw_ek_kontakt is empty, this is the only route back to a person, and it reaches a whole course of treatment rather than a single contact.
- []{#var-lpr_a_procregistrering-flag_proc_uden_kont}**`flag_proc_uden_kont`:** Flags a procedure with no contact attached. Those rows cannot be joined to lpr_a_kontakt at all, so a plain inner join drops them silently.
- []{#var-lpr_a_procregistrering-lprindberetningssystem}**`lprindberetningssystem`:** [Codes: [Reporting system (LPR_A lprindberetningssystem)](#cs-lpr_a_procregistrering-lprindberetningssystem).]{.col-codes} Filter to "LPR3" when combining with LPR2, or contacts reported under both systems are counted twice. See: [Pitfall: the lpr_a tables are not pure LPR3](dst-pitfalls.qmd#lpr-a-not-pure-lpr3).

<details>
<summary>All other columns (11)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`dw_ek_procedureregistrering`](#var-lpr_a_procregistrering-dw_ek_procedureregistrering) | character | identifier | Procedure registration identifier |
| `dw_sk_sygehusophold` | character | code | Hospital stay identifier |
| [`proc_indb_tidspunkt`](#var-lpr_a_procregistrering-proc_indb_tidspunkt) | datetime | date | Reporting time |
| `proc_kode_tekst` | character | value | Procedure code, text |
| `proc_kode_type_tekst` | character | value | Procedure code type, text |
| `proc_parent_kode_tekst` | character | value | Parent procedure code, text |
| `proc_parent_kode_type` | character | code | Parent procedure code type |
| `proc_parent_kode_type_tekst` | character | value | Parent procedure code type, text |
| `proc_lpr_entity_id` | character | code | LPR entity identifier |
| `prod_enh` | character | code | Performing unit |
| `prod_inst` | character | code | Performing institution |

- []{#var-lpr_a_procregistrering-dw_ek_procedureregistrering}**`dw_ek_procedureregistrering`:** Only filled for course procedures and for contact procedures with their own payer (different from the contact's payer). It is the key to the payment table (lpr_a_betalingsoplysninger), not a general procedure id (Vejledning til LPR3_F, sections 3.4-3.6).
- []{#var-lpr_a_procregistrering-proc_indb_tidspunkt}**`proc_indb_tidspunkt`:** When the procedure was reported, not when it happened. Recent months look incomplete because reporting lags.

</details>

*DST publishes no labels for 20 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

*No published source gives a data type for 20 of these 20 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `dw_ek_kontakt`.

**Joins to other registers:**

- `dw_ek_kontakt` joins to **LPR_A_KONTAKT** (many-to-one).

<details>
<summary>Value sets for the coded columns (2)</summary>

| Code system | Values |
| --- | --- |
| `sks` | Not listed here - see [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php) |
| `lprindberetningssystem` | `LPR3`, `MiniPAS`, `LPR2`, `LPR1` |

What these code systems are:

- []{#cs-lpr_a_procregistrering-sks}**`sks`, SKS procedure codes:** Sundhedsvaesenets Klassifikations System. The procedure branch of the same classification that supplies diagnosis codes, used in LPR_SKSOPR and LPR_SKSUBE. Surgical procedures sit under K, examinations and other non-surgical procedures under the remaining letters. The codes are hierarchical, so a prefix match selects a whole branch. That also makes it easy to select more than you meant: check how many characters your intended group actually needs before filtering with starts_with().
- []{#cs-lpr_a_procregistrering-lprindberetningssystem}**`lprindberetningssystem`, Reporting system (LPR_A lprindberetningssystem):** Which historical reporting-system generation a lpr_a_kontakt, lpr_a_diagnose or lpr_a_procregistrering row was originally reported through. Do not confuse this with LPR_F vs LPR_A: that is a choice of DELIVERY FORMAT (which files you even read, kontakter/diagnoser/forloeb vs lpr_a_kontakt/lpr_a_diagnose), decided before you open a file. This column is a value INSIDE the LPR_A files, telling you which of several older reporting systems' migrated history a given row within LPR_A came from, since lpr_a_kontakt is a single consolidated table holding migrated history as well as current LPR3 reporting. See [LPR_A vs LPR_F](understand-lpr.qmd#lpr-a-format) on the Understand LPR page. Confirm the exact strings with `count(lprindberetningssystem)` before relying on "LPR2" or "LPR1" in a filter: they are well-established as concepts in this guide, but nobody has confirmed the literal value on a delivery the way it was done for "LPR3". "MiniPAS" is safe to rely on, since kont_type.yaml's coalescing logic already depends on it being exactly that string. This column is unrelated to LPR_F vs LPR_A: that choice is made before you open a file, this one lives inside the file you already chose.

Where these values come from:

- **`sks`:** [SKS browser (medinfo.dk)](https://medinfo.dk/sks/brows.php).
- **`lprindberetningssystem`:** [No DST/Sundhedsdatastyrelsen kodeark for this column exists; the value set below is reconstructed from what was seen on one project delivery and is described elsewhere in this guide (this pitfalls page, and kont_type.yaml), not from a published code list.](https://registerguide.org/dst-pitfalls.html#lpr-a-not-pure-lpr3).

</details>
