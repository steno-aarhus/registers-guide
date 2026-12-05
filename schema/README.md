# Register schema

A machine-readable description of the Danish registers as they are documented by
Statistics Denmark (DST): register and column names, types, join keys, code
systems, coverage periods.

## What this is, and is not

**It is** structure: what the registers *are*.

**It is not** behaviour: no distributions, base rates, correlations, effect
sizes or confounding. That belongs in a separate scenario layer built on top.
Every register and column has a stable `id` so such a layer can reference them
without this schema changing.

**It contains no data.** Metadata only: zero rows, zero people. Enumerated code
sets (sex, marital status, region) are structural facts and belong here; real
observations do not.

## Layout

```
registers/<id>.yaml      # id matches fastreg's read_register() name
families/<id>.yaml       # facts shared by several datasets, e.g. the LPR2/LPR3 boundary
code-systems/<id>.yaml   # koen, civst, reg, and later icd10, atc ...
R/load_schema.R          # loader and query helpers
REVIEW.md                # local only, gitignored: everything still unresolved
```

## Using it

```r
source("schema/R/load_schema.R")

get_register("bef")        # one register, family fields merged in
get_columns("bef")         # its columns as a data frame
get_code_system("koen")    # a code system
unresolved()               # every fact that is inferred or unsourced
```

## Provenance, not a confirmed flag

Every fact records where it came from:

```yaml
provenance:
  source_url: ...
  source_type: dst_variable_list | dst_documentation | sds_documentation | esundhed_kodeark | nomenclature | unverified | unknown
  verified_on: 2026-08-31
  verified_against: "DST variable list BEF"
  guide_page: register-reference.qmd
  credit: null
```

`esundhed_kodeark` is the strongest of these. Sundhedsdatastyrelsen publishes a
code sheet per health register, and unlike a DST variable list it gives the
value set AND a validity window for every code. That is where the fact that LPR2
code `c_kontaars` 4 meant self-inflicted injury until 1993 and suicide from 1994
comes from. It is deliberately not `dst_documentation`: these sheets are not
DST's.

`sds_documentation` is any other document from Sundhedsdatastyrelsen: the
register documentation on esundhed.dk and the pdfs on sundhedsdatastyrelsen.dk
(MFR, the cancer register, the DRG-grouped LPR3 data and others).
`dst_documentation` is kept for DST's own pages. The validator rejects
`dst_documentation` with a source URL on one of Sundhedsdatastyrelsen's hosts.

A boolean `confirmed` would blur two very different things: documented by DST,
and asserted with no published source behind it. For anyone generating synthetic
data from this, that difference decides how much weight the value carries.

**DST wins.** Where DST's documentation and the guide disagree, DST's version is
used and the guide's is recorded in a note.

### What `unverified` means

`unverified` means exactly that: no published source states this, so it is a
working assumption and should be read as one. Types are the usual case, because
DST publishes none (see below), and so is any name or label that DST's own pages
do not spell out.

Nothing in this schema is derived from data held on the DST server. Facts come
from DST's and Sundhedsdatastyrelsen's published documentation, and where those
are silent the field says `unverified` rather than being filled in from
somewhere else. Anything about your own delivery is yours to check inside your
project, with the results-export procedure for anything that leaves.


## What `coverage` means

`coverage` is **what DST documents that it holds**, dated by
`provenance.verified_on`. It is not what your project was delivered: that is a
subset chosen when the data was ordered, and no single answer is true for
everyone. Check your own extract before relying on the range.

Two DST sources give it, and they agree: the per-register variable list linked
from each register's `source_url`, and [DST's order
list](https://www.dst.dk/extranet/forskningvariabellister/Bestillingsliste.xlsx),
a spreadsheet of every variable in every DST register with its period. The order
list is the faster one to work from - 30,921 rows covering 532 registers - and
it is what the column-level `coverage` values were filled from. Health registers
are documented separately by Sundhedsdatastyrelsen on
[esundhed.dk](https://www.esundhed.dk/Dokumentation), which is the only source
found so far that publishes **data types**.

## When the schema deviates from DST's register overview on purpose

`just check-dst-overview` compares coverage, reference type and open/closed
with [DST's register
overview](https://www.dst.dk/extranet/forskningvariabellister/Oversigt%20over%20registre.html),
and DST wins. Occasionally two DST sources disagree, and the schema follows the
other one. Record that per field, with the reason, so the check lists it as
accepted instead of failing on it every week:

```yaml
dst_overview_deviation:
  coverage.from: >-
    DST's register overview gives 1999, but DST's order list gives 2003 for
    every variable in this register (checked 2026-10-01).
```

The field names are `coverage.from`, `coverage.to`, `reference_timing`,
`deprecated` and `name`. Use it only when another DST source backs the value;
a value nobody can source is not a deviation, it is an error.

## Notes are for readers, not for maintainers

There is one note field, `reader_note`, and it renders onto the guide page. It is
for a caveat a researcher needs while reading the table: which period a code set
is valid for, or that a column is not actually a DST variable.

A code system's `description` renders too, in the value-set block under each
register and on Find a variable: it says what the classification is, and a coded
column's note links to it. Write it for a reader, and do not point at YAML
fields ("see the periods block") in it.

There is deliberately **no** field for maintenance commentary - where a value came
from, what the guide used to say, why something was decided. That belongs in
`provenance`, which is structured and queryable, or in git history. Free-text
notes about provenance drift out of date and end up contradicting the structured
fields beside them.

## Everything is written in English

The sources are Danish. The schema is not: labels, notes and derivations are
written in English so the whole thing reads as one document.

What makes that safe is `provenance.source_url` on every fact. A reader who
wants DST's own wording follows the link and finds it, so nothing is lost by
rendering it in English here.

Danish is kept in exactly two places, where it is the fact rather than a
description of one:

- `label.da` - the register's own Danish label, beside our `label.en`. It is
  DST's label where DST gives one. For many health registers DST's variable
  list says "Ingen label", and the Danish name is in Sundhedsdatastyrelsen's
  documentation instead. Then `label.da_source` holds the URL it was copied
  from, because the column's `provenance.source_url` points at DST's list,
  which does not have it. A Danish label is copied, never translated from our
  English one: with no source it stays `null`.
- Code values and their Danish labels in `code-systems/`, because "Ugift" is
  what the format table says and translating it would make the lookup wrong.

## A column name can change on the way to you

`name` is the column as DST documents it. What you read may differ: LMDB is
documented as `PNR12` but arrives as `pnr`. Treat a name here as a starting
point and confirm with `colnames()`.

## What one row is, and how registers join

Four fields carry most of the weight for anything reading this schema
mechanically. They are what a consumer needs before it can place a row at all.

**`one_row_per`** is what one row IS, which is a different fact from how often
the register is refreshed. BEF is refreshed quarterly and holds one row per
person per reference date; LMDB is refreshed annually and holds one row per
dispensed prescription. Allowed values are `person`, `person_reference_date`,
`event_from_person`, `expand_from_parent`, `household_year` and `unknown`.
`unknown` is a legitimate answer and better than a guess.

**`relationships`** name the register a key joins to, the key, and the
cardinality. Where the two sides use different column names, `to_key` gives the
other one: `cancer` joins on `k_cprnr` and `lab_dm_forsker` on `patient_cpr`,
both to BEF's `pnr`.

**`code_system`** on a column names the code set it holds. A column can hold
different code sets at different times, and `previous_code_system` records that:

```yaml
code_system: icd10_sks
previous_code_system: {id: icd8, until: 1993}
```

LPR2 runs from 1977 and Denmark changed to ICD-10 in 1994, so its diagnosis
columns hold ICD-8 for the first seventeen years. Without this the schema would
describe only what a column holds today, and a consumer reading the early years
would get codes that match nothing.

**`values_from`** says where a consumer gets the real codes for a system that is
not enumerated here. `kind` is `csv`, `fixed_width`, `package` or `none`, and `none` is a
real answer: it tells a generator to stop rather than to invent. Where the values
come from a package, `dataset` and `filter` narrow it to the right branch. A
`fixed_width` file (Sundhedsdatastyrelsen's ICD-8 list) gives each field as
1-based, inclusive `start` and `end` positions: `code` always, and `label`,
`valid_from` and `valid_to` where the file has them. With validity dates, a
consumer draws only the codes valid on the date it is generating.

## Code sets

**The value domain is what the format table publishes, not what a delivery
contains.** The format tables hold codes a given delivery may never contain:
`civst` has `9` (Uoplyst) and `reg` has `0`. A generator built from a shortened
list produces data that is too clean, and code never meets an "Uoplyst" until it
meets real data.

**Codes are version-dependent, and versions of the same thing look alike.**
`AMT_V1_KT` holds the 16 pre-2007 counties (11-14, 21-24, 31-37, 88). The
regions are 0 and 81-85, created by the 2007 reform. Mapping one onto the other
puts a county name on every region code. The same applies to `kom`: v4 is valid
from 2007, and before that the same number can mean a different municipality.
DST's municipality CSV lists both eras with no validity column, which is
recorded as `mixes_eras`.

**Small sets are enumerated, large ones are linked.** `reg` (6 codes) is listed
inline. `kom` is `enumerated: false` with a link to DST's classification and its
CSV download: transcribing 98 codes by hand is 98 chances at an error nobody
would notice. Where they are needed inline they come from the CSV, not from
prose.

**A code system is named for the form it holds, not for the classification
behind it.** `icd10` is the plain WHO code (`E119`), which the cause-of-death
registers and the cancer register hold. `icd10_sks` is the Danish form with a D
in front (`DE119`), which is what LPR holds. The D belongs to LPR and is not a
property of Danish ICD-10.

## A delivery is narrower than the register

DST's variable list describes the register; a project receives only the
variables it ordered. This schema documents what DST publishes, and a column
missing from one delivery is not deleted from it.

**Column names can come from the data processing.** DST gives both psychiatric
tables `RECNUM` and `PNR`; one delivery hands them over as `k_recnum`,
`v_recnum` and `v_cpr`, so one key ends up with three names. DST's names are
canonical here, with the delivery-specific name in a `reader_note`.

**The guide is not an independent source.** Every word of it was written from
one delivery, so when the guide and that delivery agree, that is one source and
not two. Corroboration means DST's own documentation, or a second delivery.

## Types

**DST publishes no data types.** A `type` on a DST register is therefore a
reading of the column name unless `provenance.type_source` says otherwise.

Two sources do exist. Sundhedsdatastyrelsen publishes `Format` and `Laengde` per
variable on [esundhed.dk](https://www.esundhed.dk/Dokumentation), covering LPR2,
LMDB, the death registers and the cancer register. And on the server, a SAS
format whose name starts with `$` is a character format, so the format catalogue
implies the type. It matters most for code columns stored as numbers, which lose
their leading zeros.

**A type read off data is evidence about one delivery, not about the register.**
`class()` can only be run on the columns a project ordered, so a register
documented at 40 columns may only ever get types for the 12 it received. The
rest stay inferred. The type also comes from whoever converted the SAS files to
parquet, so another project could get a different one for the same column.
`type_source` names the delivery and the date for that reason.

**Reading a type does not require taking data out.** `head(0)` returns the
column structure with zero rows, and the classes are still correct because a
table carries its types independently of its contents. `glimpse()` and `head(1)`
print real values from real records.

**An unresolved label stays `null`.** It is not guessed. A wrong guess is
invisible until someone reports a result by region.

## Validation

```r
source("schema/R/load_schema.R")
source("schema/R/validate_schema.R")
validate_schema()
```

Returns a data frame of problems with a `severity`:

- **error** - the schema is wrong. A type outside the allowed set, a duplicate
  id, a `code_system` with no file, a join key that is not one of the register's
  own columns.
- **warning** - the schema is incomplete. A relationship pointing at a register
  that has not been written yet is normal while the schema is being built out,
  and it stays visible until that file exists.

The validator lives here rather than in the consuming project, so it travels
with the schema.

## Portability

The loader depends on **base R and the `yaml` package only**. It never reads
anything from the guide; the guide reads the schema, not the other way round.
This directory can therefore be moved to its own repository unchanged.

## One field that is editorial, not factual

`key: true` on a column decides what the generated table shows. It is a
judgement call, not a fact about the register, and it lives in the schema so the
decision is reviewable in a diff rather than hidden in the generator.

It marks the handful of columns a researcher actually reaches for; everything
else folds into a `<details>` block, with its `reader_note` going along. Rule of
thumb: every column used in a code example in the guide must be marked, and a
register wants roughly four to ten.

A deprecated register still gets a normal open table. Being superseded is not
the same as being unusable: LPR2, `vnds_hist`, `sysi` and the older death
registers are each the only source for their own years, and `vnds` is still the
only migration register many projects have, because the three replacements are
so new.

## Another editorial field: what belongs on the overview page

`hide_from_overview: true` on a register keeps it out of
`register-overview.md` (the table on the "Registers and variables" page) without
removing it from the schema. Every column of a hidden register is still built
into `assets/variables.json`, so it is fully searchable on "Find a variable"
and still gets its own `<register>-columns.md` page - hiding is about the
front door, not about the content.

Set it on a register that is a satellite of a table already on the overview
page: something a reader only goes looking for once they already know, from a
join key or a column name, that it exists (`lpr_a_forloebsmarkoer`, the twenty
`mfr_markers` sub-cuts, every LPR2/PSYK table beyond `*_adm`/`*_diag`/
`*_sksopr`/`*_sksube`). Do not set it on a register that is itself a primary
source for its own population or era, even a thin one - `ftbarn`/`ftforael`/
`ftnaevn` are the only source for 1973-1996 births and stay on the overview
page despite being sparsely documented, but `mfrhjmfo` (a satellite of `mfr`
for its home-birth subset) does not need to compete for space with `mfr`
itself.

The test: would a reader scanning "what registers exist" need to see this one
to know it exists, or would they only ever arrive at it already knowing its
name? The overview page answers the first question; "Find a variable"
(`assets/variables.json`) answers the second, for every register regardless
of this flag.

## Where the guide explains a register: `guide_section`

`guide_section` on a register is the page and anchor of the guide's own section
on it, for example `register-reference.qmd#bef`. The register's name links
there, both in the overview table and on the cards on "Find a variable". The
register's `source_url` is still shown, as the **Source** line above its column
table and as a link on the card, but it is no longer the first place a click
goes: the guide's section has the columns and their caveats, which DST's page
does not.

Several registers can share a section (`sysi`, `sssy`, `ssko` and `syst` all
point to `#sysi-sssy`), and the section does not have to be on the register
page: SMR points to `hospital-medication.qmd#what-smr-holds`. Leave it out for
a register the guide has no section on; its name then links to `source_url` as
before. `just check-guide links` fails if the page or the anchor does not
exist, so give the heading an explicit `{#id}` rather than relying on the one
Quarto derives from the heading text.

## What else the guide says about it: `see_also`

`see_also` on a register or a column is a short list of the guide's sections
that explain it, each with the text the link shows:

```yaml
see_also:
  - link: dst-pitfalls.qmd#year-is-not-a-date
    text: "Pitfall: year is a folder name, not a date"
```

On a register it becomes a "More in this guide" line above its column table.
On a column it is added to the column's note under the table, which also gets
an anchor (`#var-bef-year`) and makes the column name in the table a link. Both
also show on the cards on "Find a variable".

The links are chosen by hand, and only to a section that actually treats the
register or column: one that merely mentions the name in passing is noise.
`provenance.guide_page` is a different thing, where a fact was taken from, and
is not shown to readers. `just check-guide links` checks every `link:`.

## What a register is for, in one line: `holds`

`holds` on a register is one short line in plain words on what a study finds
there, for example `holds: "Date of death"` on `dod`. It is the **Holds** column
of the overview table and of the list of all registers on Find a variable,
where a typed word also matches it. It is there for the reader who knows what
they are looking for but not what the register is called. `description` cannot
do that job: it says how the rows are shaped, not what they are for. Every
register needs one, including those with `hide_from_overview: true`, and the
build stops if it is missing.

## Which columns the overview shows: `often_used`

The **Often used** column on the overview page shows a register's first three
key columns (`key: true`, join keys left out), in the order of the YAML. Where
that order puts the wrong columns first, `often_used` on the register names the
ones to show instead, for example `often_used: [gestationsalder_dage, paritet,
vaegt_barn]` on `mfr`. The names are the columns' `name`, as delivered, and the
build stops if one of them is not a column of the register.
