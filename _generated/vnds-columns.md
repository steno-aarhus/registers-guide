<!-- Generated from schema/registers/vnds.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [VNDS in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/VNDS%20-%20Historiske%20vandringer.html)

**More in this guide:** [Build your study population: use BEF and VNDS together](build-study-population.qmd#use-bef-and-vnds-together); [Death and emigration: the first emigration after index](death-and-emigration.qmd#emigration); [Immigrants and descendants: migration type and arrival](immigrants-and-descendants.qmd#migration).

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`pnr`** | character | join key | Personal identifier |
| [`indud_kode`](#var-vnds-indud_kode) | character | code | Immigration or emigration |
| [`haend_dato`](#var-vnds-haend_dato) | date | date | Date of the migration event |
| [`indud_land`](#var-vnds-indud_land) | character | code | Country migrated from or to |

**Worth knowing about the columns above:**

- []{#var-vnds-indud_kode}**`indud_kode`:** [Codes: [Indud_kode (migration direction)](#cs-vnds-indud_kode).]{.col-codes} See: [Build your study population: use BEF and VNDS together](build-study-population.qmd#use-bef-and-vnds-together); [Death and emigration: the first emigration after index](death-and-emigration.qmd#emigration).
- []{#var-vnds-haend_dato}**`haend_dato`:** See: [Death and emigration: the first emigration after index](death-and-emigration.qmd#emigration).
- []{#var-vnds-indud_land}**`indud_land`:** Not listed in the guide's own table. DST publishes no value set for this column, only its label. The tables from 2005, `vnds_ind` and `vnds_ud`, hold the same information as DST's four-digit CPR country codes ([Lande i personstatistik](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/lande-psd)): check on your own delivery that this column uses them too.

<details>
<summary>All other columns (2)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `cprtjek` | character | value | CPR check |
| `cprtype` | character | value | CPR type |

</details>

*No published source gives a data type for 6 of these 6 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `indud_kode` | `I` Indvandring, `U` Udvandring |

What these code systems are:

- []{#cs-vnds-indud_kode}**`indud_kode`, Indud_kode (migration direction):** Whether a migration event is an immigration or an emigration. Use `U` for censoring at emigration. People who never emigrated have no `U` event at all, so they are simply absent rather than carrying a missing date. Two caveats from the guide: CPR only has complete immigration and emigration data from 1971, so someone who immigrated before that has no event and looks resident since birth; and a move to Greenland is a status of its own in CPR rather than an emigration. Confirm the values on your own delivery.

Where these values come from:

- **`indud_kode`:** [DST's variable list for VNDS](https://www.dst.dk/extranet/ForskningVariabellister/VNDS%20-%20Historiske%20vandringer.html).

</details>
