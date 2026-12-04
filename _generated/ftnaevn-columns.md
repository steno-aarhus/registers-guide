<!-- Generated from schema/registers/ftnaevn.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [FTNAEVN in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/FTNAEVN%20-%20Fertilitet%20-%20N%C3%A6vner.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`PNR`** | character | join key | Personal identifier |
| [`AAR`](#var-ftnaevn-aar) | numeric | date | Register or census year |

**Worth knowing about the columns above:**

- []{#var-ftnaevn-aar}**`AAR`:** Together with PNR this is the row's key: one row per person per year.

<details>
<summary>All other columns (13)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `FOED_DAG` | date | date | Date of birth |
| [`KOEN`](#var-ftnaevn-koen) | character | code | Sex |
| [`ALDER_START`](#var-ftnaevn-alder_start) | numeric | value | Age at the start of the year |
| [`ALDER_SLUT`](#var-ftnaevn-alder_slut) | numeric | value | Age at the end of the year |
| [`ANDEL`](#var-ftnaevn-andel) | numeric | value | Share of the fertile age interval lived in the population (percent) |
| [`ANTAL_BOERN_START`](#var-ftnaevn-antal_boern_start) | numeric | value | Number of children (as mor1/far1) at the start of the year |
| [`ANTAL_BOERN_SLUT`](#var-ftnaevn-antal_boern_slut) | numeric | value | Number of children (as mor1/far1) at the end of the year |
| `ANTAL_DAGE_START` | numeric | value | Days in the population at the start-of-year age |
| `ANTAL_DAGE_SLUT` | numeric | value | Days in the population at the end-of-year age |
| [`PRIMO_ULTIMO`](#var-ftnaevn-primo_ultimo) | character | code | In the population at the start, end or both of the year |
| `CPRTJEK` | character | code | CPR check |
| `CPRTYPE` | character | code | CPR type |
| `VERSION` | character | value | Module data version |

- []{#var-ftnaevn-koen}**`KOEN`:** Not confirmed against either `koen` (DST's numeric 1/2/9) or `mfr_koen` (SDS's letter K/M/Ukendt) - see ftbarn.yaml's own KOEN column for the same unresolved question.
- []{#var-ftnaevn-alder_start}**`ALDER_START`:** Age at the start of the reference year, by the variable name.
- []{#var-ftnaevn-alder_slut}**`ALDER_SLUT`:** Age at the end of the reference year, by the variable name.
- []{#var-ftnaevn-andel}**`ANDEL`:** The proportion of the year this person spent within the fertile age range - the core denominator quantity this register exists to supply. Exact age bounds for "fertile age" are not given on DST's variable-list page.
- []{#var-ftnaevn-antal_boern_start}**`ANTAL_BOERN_START`:** Number of children at the start of the reference year, by the variable name.
- []{#var-ftnaevn-antal_boern_slut}**`ANTAL_BOERN_SLUT`:** Number of children at the end of the reference year, by the variable name.
- []{#var-ftnaevn-primo_ultimo}**`PRIMO_ULTIMO`:** "Primo" (start of period) vs "ultimo" (end of period), by the variable name - plausibly an indicator of which of the _START/_SLUT column pairs above a given row's other values line up with, but this is read from the name alone, not confirmed by any DST description text.

</details>

*No published source gives a data type for 15 of these 15 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `PNR`, `AAR`.

**Joins to other registers:**

- `PNR` joins to **BEF** (many-to-one).
