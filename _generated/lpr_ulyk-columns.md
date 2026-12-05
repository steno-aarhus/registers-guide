<!-- Generated from schema/registers/lpr_ulyk.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_ULYK in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/Datasaetlister/LPR_ULYK%20-%20Landspatientregistret%20-%20ulykkeskoder.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| [`c_ulyk`](#var-lpr_ulyk-c_ulyk) | character | code | Accident/injury code |

**Worth knowing about the columns above:**

- []{#var-lpr_ulyk-c_ulyk}**`c_ulyk`:** One accident code per row, covering all the accident information on the contact: what kind of accident it was and its circumstances, such as place, injury mechanism and mode of transport. Before 2000 the same information sat in separate columns on the contact table. DST does not name the classification; the categories match SKS's classification of external causes of injury, the EU codes (EUA activity, EUB injury mechanism, EUG place of injury and so on; see the [SKS browser](https://medinfo.dk/sks/brows.php)). A code can change meaning over time, so DST looks up the version valid on the contact's discharge date.

<details>
<summary>All other columns (2)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`c_art`](#var-lpr_ulyk-c_art) | character | code | Supplementary code indicator |
| `c_tilulyk` | character | code | Supplementary accident code |

- []{#var-lpr_ulyk-c_art}**`c_art`:** Same add-on mechanism as lpr_diag.yaml's diagnosis add-on codes and lpr_afl.yaml's c_oprart: flags that c_tilulyk holds a supplementary code rather than c_ulyk being a standalone accident code.

</details>

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).
