<!-- Generated from schema/registers/t_psyk_ulyk.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [T_PSYK_ULYK in DST's variable list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| [`c_ulyk`](#var-t_psyk_ulyk-c_ulyk) | character | code | Accident/injury code |

**Worth knowing about the columns above:**

- []{#var-t_psyk_ulyk-c_ulyk}**`c_ulyk`:** One accident code per row, covering all the accident information on the contact: what kind of accident it was and its circumstances, such as place, injury mechanism and mode of transport. Before 2000 the same information sat in separate columns on the contact table. DST does not name the classification; the categories match SKS's classification of external causes of injury, the EU codes (EUA activity, EUB injury mechanism, EUG place of injury and so on; see the [SKS browser](https://medinfo.dk/sks/brows.php)). A code can change meaning over time, so DST looks up the version valid on the contact's discharge date.

<details>
<summary>All other columns (2)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| [`c_art`](#var-t_psyk_ulyk-c_art) | character | code | Supplementary code indicator |
| `c_tilulyk` | character | code | Supplementary accident code |

- []{#var-t_psyk_ulyk-c_art}**`c_art`:** Same add-on mechanism as lpr_ulyk.yaml's c_art: flags that c_tilulyk holds a supplementary code.

</details>

*No published source gives a data type for 4 of these 4 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **T_PSYK_ADM** (many-to-one).
