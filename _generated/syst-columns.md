<!-- Generated from schema/registers/syst.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [SYST in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/SYST%20-%20Sygesikring%20%284-cifret%29.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`pnr`** | character | join key | Personal identifier |
| [`spec4`](#var-syst-spec4) | character | code | Specialty, 4-digit |
| `sumydl` | numeric | value | Sum of number of services |
| [`sumbru`](#var-syst-sumbru) | numeric | value | Sum of gross fees |

**Worth knowing about the columns above:**

- []{#var-syst-spec4}**`spec4`:** DST documents neither the structure nor a value set for this code, and it is not the same code as the 6-digit speciale in SYSI and SSSY. Do not assume the first two digits are spec2 without checking.
- []{#var-syst-sumbru}**`sumbru`:** DST documents no unit for this column. bruhon in SYSI is in øre until 2004 and in kroner from 2005, so check which unit this sum is in before comparing it with anything.

<details>
<summary>All other columns (4)</summary>

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| `kontakt` | numeric | value | Contact |
| `sikgrup` | character | code | Insurance group |
| [`barnmak`](#var-syst-barnmak) | character | code | Child marker |
| [`kommune`](#var-syst-kommune) | character | code | Municipality of residence |

- []{#var-syst-barnmak}**`barnmak`:** Until 1 January 1996, services to a child under 16 were reported under the parent's CPR-number (Sahl Andersen et al. 2011, Scand J Public Health 39(Suppl 7):34-37). See the same column in SYSI.
- []{#var-syst-kommune}**`kommune`:** [Codes: [Kommunekode (municipality code)](#cs-syst-kom).]{.col-codes} All years are before the 2007 municipal reform, so these are the old municipality codes. The same number can mean a different municipality after 2007.

</details>

*No published source gives a data type for 7 of these 8 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (1)</summary>

| Code system | Values |
| --- | --- |
| `kom` | Not listed here - see [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) |

What these code systems are:

- []{#cs-syst-kom}**`kom`, Kommunekode (municipality code):** Municipality of residence. Three-digit codes. 98 municipalities since the 2007 reform, which replaced the previous 271. Christiansø (411) is not under a municipality but administered directly by the state. These codes are valid from 1 January 2007. A study reaching further back needs the pre-reform classification, where the same number can mean a different municipality: 707 and 849 are reused, and today mean Norddjurs and Jammerbugt. The code list in this guide (on Find a variable) is the post-2007 set, the 98 municipalities plus Christiansø (411), which a `kom` column can hold although it is not a municipality. DST's classification has all 278 codes from both sides of the reform: use it for years before 2007.

Where these values come from:

- **`kom`:** [DST's municipality classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/amt-kom) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/e6e3c1d3-df3b-4e69-bc2b-c5d3f343833ccsv_da)).

</details>
