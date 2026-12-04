<!-- Generated from schema/registers/lpr_bes.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [LPR_BES in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/LPR_BES%20-%20Landspatientregistret%20-%20ambulante%20bes%C3%B8gsdatoer.html)

| Column | Type | Role | Label |
| --- | --- | --- | --- |
| **`recnum`** | character | join key | Contact identifier |
| `d_ambdto` | date | date | Date of outpatient visit |

**Join key:** `recnum`.

**Joins to other registers:**

- `recnum` joins to **LPR_ADM** (many-to-one).
