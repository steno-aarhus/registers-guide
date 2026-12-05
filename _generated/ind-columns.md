<!-- Generated from schema/registers/ind.yaml by tools/build-schema-tables.R. Do not edit by hand. -->

**Source:** [IND in DST's variable list](https://www.dst.dk/extranet/ForskningVariabellister/IND%20-%20Indkomst.html)

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| **`pnr`** | character | join key | Personal identifier |  |
| [`perindkialt_13`](#var-ind-perindkialt_13) | numeric | value | Total personal income excluding imputed rent |  |
| [`loenmv_13`](#var-ind-loenmv_13) | numeric | value | Total wage income |  |
| [`erhvervsindk_13`](#var-ind-erhvervsindk_13) | numeric | value | Earned income: wages and net profit from self-employment, including certain fees |  |
| [`dispon_13`](#var-ind-dispon_13) | numeric | value | Disposable income |  |
| [`aekvivadisp_13`](#var-ind-aekvivadisp_13) | numeric | value | Equivalised disposable income | 1987 to 2025 |
| [`beskst13`](#var-ind-beskst13) | integer | code | Main source of income |  |
| [`pre_socio`](#var-ind-pre_socio) | integer | code | Socioeconomic classification (preliminary version of socio13) |  |
| [`year`](#var-ind-year) | integer | date | Register year |  |

**Worth knowing about the columns above:**

- []{#var-ind-perindkialt_13}**`perindkialt_13`:** Total personal income before tax, labour market contribution and special pension contribution, excluding the imputed rent of an own home and without deducting interest expenses. For the self-employed it can be negative. Some incomes are not in it, for example employer-administered pension contributions, pensions withdrawn early, lottery winnings and tax-free health supplements to pensioners. DST flags a data break within this variable. Its page lists the changes over time: tax-free social assistance and heating aid are included from 2002, the green cheque from 2010, repaid social assistance is deducted from 1997, and from 2016 the data are extracted in early August after the income year instead of early November. This is a variable of the 2013 revision of the income statistics, which DST planned in December 2014 to carry back to 1987 "i det omfang, datagrundlaget er tilstrækkeligt" (Quitzau, Revision af indkomststatistikken, https://www.dst.dk/Site/Dst/SingleFiles/hojkvalbilagOmr.aspx?filename=908fbc98-9acb-4a4f-b065-c1dd40f15aacRevision_af_indkomststatistikken_v1). DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987. Use 1987 as the first year. The older perindkialt, without _13, ends in 2013 and is defined differently, so a series across 2013 should use this variable throughout.
- []{#var-ind-loenmv_13}**`loenmv_13`:** Total wage income: taxable wages including fringe benefits, tax-free wages, anniversary and severance pay, share option value and board fees. It is after employer-administered pension contributions and ATP, and before labour market contribution. It includes pay during sickness and maternity leave and employer-paid sickness benefit. Fees for consultancy and lectures are in honny, not here. DST flags a data break both within this variable and across variables. Its page lists the changes over time: wage is taken from the final assessment register from 1994, fringe benefits are included from 1994, anniversary and severance pay from 1995, share options from 1999, wages paid to non-taxable people without a personal identifier from 2011, a range of foreign incomes moved from resuink_13 into wages in 2012 (13,713 people that year), and from 2013 flexible-job wage subsidy is no longer in wages. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year. The older loenmv ends in 2013.
- []{#var-ind-erhvervsindk_13}**`erhvervsindk_13`:** Earned income: wages, net profit from self-employment after capital income and interest in the business, and fees liable to labour market contribution. It is before labour market contribution and special pension contribution, and can be negative for the self-employed. DST's page spells the name ERHVERSINDK_13 in some of its formulas, but the variable list spells it erhvervsindk_13. DST flags a data break both within this variable and across variables. Its page lists the changes over time: capital income and interest expenses of a self-employed business can only enter from 1987, fringe benefits, foreign business profit and fee income are included from 1994, share options from 1999, and from 2007 sickness and maternity benefit sits under fee income instead of under profit from self-employment. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year. The older erhvervsindk and erhvervsindk_gl end in 2013.
- []{#var-ind-dispon_13}**`dispon_13`:** Disposable income per person: income after tax and interest expenses, with the imputed rent of an own home added. It is not adjusted for family size, so use aekvivadisp_13 to compare people who live in families of different size. DST states that from the 2013 revision it replaced dispon_ny. Church tax is no longer counted as tax. DST's page lists no data break, but notes that the imputed rent is missing for about 20 per cent of people in 1980-1982, falling to 4 per cent in 1986, and that from 2016 the data are extracted in early August instead of early November, which raised disposable income by 0.2 per cent. DST's register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records that the first delivery for income years 2016, 2017 and 2018 lacked dispon_13 and aekvivadisp_13, among other variables, and that they followed in a later update.
- []{#var-ind-aekvivadisp_13}**`aekvivadisp_13`:** The family's disposable income divided by an equivalence factor, so that people in families of different size can be compared. Every member of the family gets the same value. The first adult counts 1, each further person over 14 counts 0.5 and each child under 15 counts 0.3, which is the OECD modified scale. A couple with two young children has a factor of 2.1, so a family income of 420,000 gives 200,000 for each of the four. A family is DST's e-family: people at the same address with certain relations, including children living at home under 25. DST flags no data break. Its page notes that for 2014 to 2016 data on tax-free social assistance were missing or wrong in some municipalities, and that an older version of the variable can differ slightly from DST's statistics. The register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records that the first delivery for income years 2016, 2017 and 2018 lacked this variable and that it followed in a later update.
- []{#var-ind-beskst13}**`beskst13`:** [Codes: [Beskaeftigelsesstatus, 2002 onwards (AKM/Indkomst)](#cs-ind-beskst02).]{.col-codes} Code for the person's main source of income in the income year, built in a fixed order of priority (early retirement, unemployed, other outside employment, social assistance, self-employed, and so on). It uses the same codes as beskst02, and is the basis of pre_socio and of socio13 in AKM. DST names two differences from beskst02: income of the self-employed is net of capital income and interest (about 8,000 people in 2012 change from self-employed to another category), and recipients of some benefits move from "other" to social assistance recipients. DST flags a data break within this variable. For 1980 to 1986 profit from self-employment is before interest expenses, which classifies more people as self-employed. From 2008 days on holiday benefit no longer count as unemployment, and working hours replace ATP as the measure of employment. From 2016 the data are extracted 7 to 8 months after the income year instead of 10 to 11 (11 months again for 2019 and 2020). DST's page for the variable, which is documented under AKM (https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST13), gives validity from 1 January 1991, while the IND list shows it from 1980. DST's register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records a correction on 27 January 2017: "I indkomstregistret er 15 til 35 tusinde personer fejlagtigt blevet placeret som efterlønsmodtagere i de nuværende data". Most of them became self-employed and the rest pensioners and wage earners. The error concerned the 2013 definitions for 1987 to 2014, which DST re-ran. It affected beskst13 and pre_socio.
- []{#var-ind-pre_socio}**`pre_socio`:** [Codes: [Socioøkonomisk klassifikation (SOCIO13)](#cs-ind-socio13).]{.col-codes} A preliminary version of socio13 in AKM, built from beskst13 and available a couple of months before it. DST recommends socio13 once AKM exists. It equals socio13 except that wage earners are not divided by occupation level, and it is built back to 1980 while socio13 starts in 1991. The self-employed are divided by number of employees from 1994. Students and young people in education who are wage earners in beskst13 and worked fewer than 950 hours in the year are coded 310 (student). DST flags a data break within this variable. DST's correction of 27 January 2017, described under beskst13, affected this variable for 1987 to 2014 in the 2013 definitions.
- []{#var-ind-year}**`year`:** Not a DST variable. It comes from fastreg's parquet conversion, which concatenates the yearly deliveries, so it exists in the data you read but not in DST's own documentation of this register. See: [Pitfall: year is a folder name, not a date](dst-pitfalls.qmd#year-is-not-a-date).

<details>
<summary>All other columns (236)</summary>

| Column | Type | Role | Label | Years |
| --- | --- | --- | --- | --- |
| [`adagp`](#var-ind-adagp) | numeric | value | Sickness and maternity benefit paid by municipalities, excluding the self-employed |  |
| `adagpagn` | numeric | value | Sickness benefit paid by the employer | 2002 to 2025 |
| `afhform` | numeric | value | Gains and losses on disposal of assets and other unclassified capital income, excluding share income and business capital income | 1983 to 2025 |
| `aindk94` | numeric | value | Wages etc. (income liable to labour market contribution, with preliminary tax withheld before payment) | 1994 to 2025 |
| `akapskl` | numeric | value | Business capital income other than interest income, excluding foreign capital income | 2002 to 2025 |
| `akihubs` | numeric | value | Dividends from Danish shares with dividend tax withheld | 1997 to 2025 |
| `akiihubs` | numeric | value | Gains and losses on Danish shares and investment fund certificates, and dividends or distributions without dividend tax withheld | 1997 to 2025 |
| [`aktieindk`](#var-ind-aktieindk) | numeric | value | Dividends and gains or losses on shares and certain share-based investment fund certificates |  |
| `aktiudl` | numeric | value | Dividends from foreign shares and certain gains and losses on foreign shares | 1995 to 2025 |
| `aktkoeb` | numeric | value | Share option remuneration, taxable | 2002 to 2025 |
| `alder_ult_ink` | integer | value | Age at 31 December of the income year |  |
| [`amtssk`](#var-ind-amtssk) | numeric | value | County tax | 1980 to 2006 |
| `andakas` | numeric | value | Other support from unemployment insurance funds | 1994 to 2025 |
| [`andbistandyd`](#var-ind-andbistandyd) | numeric | value | Other benefits from municipalities and unemployment insurance funds | 1980 to 2013 |
| `andfrad` | numeric | value | Deductions in personal income | 2002 to 2025 |
| [`andoverforsel`](#var-ind-andoverforsel) | numeric | value | Other transfers (student grants, housing benefit and child benefit) | 1984 to 2013 |
| `ankapper` | numeric | value | Other capital income than interest income, excluding business and certain foreign capital income | 2002 to 2025 |
| `anperind` | numeric | value | Other personal income | 1997 to 2025 |
| `anudlak` | numeric | value | Gains and losses on foreign shares not covered by a tax relief rule | 1997 to 2025 |
| [`arbbidmvalm`](#var-ind-arbbidmvalm) | numeric | value | Labour market contribution and special pension contribution on earned income | 1994 to 2025 |
| [`arbfors`](#var-ind-arbfors) | numeric | value | Unemployment insurance, union fees, and early retirement and flexible benefit contributions (box 52) | 1984 to 2025 |
| `arblhu` | numeric | value | Unemployment benefit |  |
| [`arblhumv`](#var-ind-arblhumv) | numeric | value | Unemployment benefit and training allowance |  |
| `askpli` | numeric | value | Other A-income not liable to labour market contribution | 2002 to 2025 |
| `atpabes` | numeric | value | ATP contributions at rate A for an employment, employee and employer share together | 1997 to 2025 |
| `atpbbes` | numeric | value | ATP contribution at rate B for an employment | 1997 to 2025 |
| `atpcbes` | numeric | value | ATP contribution at rate C for an employment | 1997 to 2025 |
| `atpdbes` | numeric | value | ATP contribution at rate D for an employment (from 2009) | 2006 to 2025 |
| `atpebes` | numeric | value | ATP contribution at rate E for an employment (from 2010) | 2010 to 2025 |
| `atpfbes` | numeric | value | ATP contribution at rate F for an employment (from 2011) | 2011 to 2025 |
| `atpsaml` | numeric | value | Total ATP contribution for the year | 1997 to 2025 |
| `bankakt` | numeric | value | Bank deposits at 31 December | 1995 to 2025 |
| [`bankgaeld`](#var-ind-bankgaeld) | numeric | value | Debt to banks etc. at 31 December | 1987 to 2025 |
| `barnep` | numeric | value | Unemployment benefit paid during childcare leave | 1994 to 2013 |
| `bdagp` | numeric | value | Sickness and maternity benefit paid by municipalities to the self-employed |  |
| [`befordr`](#var-ind-befordr) | numeric | value | Declared commuting deduction | 1984 to 2025 |
| [`beskst`](#var-ind-beskst) | integer | code | Employment status, 1980-2001 | 1980 to 2001 |
| [`beskst02`](#var-ind-beskst02) | integer | code | Employment status, 2002-2013 | 2002 to 2013 |
| `bosboern` | numeric | value | Housing benefit and child benefit | 2002 to 2025 |
| [`brutto`](#var-ind-brutto) | numeric | value | Taxable gross income before deductions (1980-2013) | 1980 to 2013 |
| `bunska` | numeric | value | Calculated basic state tax | 1994 to 2025 |
| [`corfryns`](#var-ind-corfryns) | numeric | value | Taxable value of fringe benefits from employment | 1993 to 2025 |
| `corloen` | numeric | value | Cash wages from the tax authority's wage reporting registers | 2002 to 2025 |
| `cprtjek` | character | code | CPR check |  |
| `cprtype` | character | code | CPR type |  |
| `dagpenge_kontant_13` | numeric | value | Unemployment benefit and social assistance etc., total |  |
| `daktie` | numeric | value | Dividends and gains or losses on Danish shares and certain share-based investment fund certificates | 2002 to 2025 |
| [`delpens`](#var-ind-delpens) | numeric | value | Partial pension | 1988 to 2005 |
| [`dispon_ny`](#var-ind-dispon_ny) | numeric | value | Disposable income, before the 2013 revision | 1980 to 2013 |
| `dspsum` | numeric | value | Special pension contribution | 1998 to 2008 |
| `eftlevhj` | numeric | value | Survivor's assistance | 2000 to 2025 |
| [`eftloen`](#var-ind-eftloen) | numeric | value | Early retirement pay (including flexible benefit from 2009) |  |
| `ejd_skat_ejer_bolig` | numeric | value | Property tax (land tax) for home owners | 2010 to 2025 |
| `ejd_skat_lejer_bolig` | numeric | value | Property tax (land tax) for tenants | 2010 to 2025 |
| [`ejendomsvurdering`](#var-ind-ejendomsvurdering) | numeric | value | Cash value of property in Denmark owned at 31 December | 1994 to 2025 |
| `ejvskat` | numeric | value | Property value tax | 2000 to 2025 |
| [`erhvervsindk`](#var-ind-erhvervsindk) | numeric | value | Earned income, before the 2013 revision | 1994 to 2013 |
| [`erhvervsindk_gl`](#var-ind-erhvervsindk_gl) | numeric | value | Earned income, old definition | 1980 to 2013 |
| `etabhui` | numeric | value | Deposits to establishment account (box 57) | 1984 to 2025 |
| `fagfkdb` | numeric | value | Union fees, deductible amount | 1993 to 2025 |
| `ferie_dagpenge` | numeric | value | Unemployment benefit paid to fund members on holiday | 2009 to 2025 |
| `flexlon_tilskud` | numeric | value | Flexible wage subsidy | 2013 to 2025 |
| `flexyd` | numeric | value | Flexible benefit | 2010 to 2025 |
| `folkefortid_13` | numeric | value | Old-age and disability pension etc. |  |
| [`form`](#var-ind-form) | numeric | value | Net wealth for tax purposes at year end, excluding pension wealth | 1980 to 1997 |
| [`formrest_ny05`](#var-ind-formrest_ny05) | numeric | value | Net residual wealth at year end, excluding pension wealth | 1997 to 2025 |
| [`formueindk_brutto`](#var-ind-formueindk_brutto) | numeric | value | Interest income and realised gains or losses on securities, excluding imputed rent |  |
| [`formueindk_ny`](#var-ind-formueindk_ny) | numeric | value | Total capital income including imputed rent, before the 2013 revision | 1980 to 2013 |
| `fosfufrd` | numeric | value | Pension contributions to private instalment pension schemes, deductible part |  |
| [`fradrag`](#var-ind-fradrag) | numeric | value | Total calculated deductions from taxable income |  |
| `fradragbes` | numeric | value | Employment deduction | 2007 to 2025 |
| `frdudl` | numeric | value | Tax deductions for income from abroad eligible for relief | 2002 to 2025 |
| `friofbef` | numeric | code | Indicator for free public transport card | 1996 to 2025 |
| [`gaeld_til_off`](#var-ind-gaeld_til_off) | numeric | value | Interest-bearing arrears to the tax authority | 2013 to 2016 |
| `gevafkap` | numeric | value | Recaptured depreciation and capital income from certain gains and losses | 1996 to 2025 |
| `gron_check` | numeric | value | Green cheque, compensation for green taxes | 2010 to 2025 |
| `haedgavs` | numeric | value | Honorary gifts etc. without labour market contribution or preliminary tax | 1996 to 2025 |
| `honny` | numeric | value | Fee remuneration liable to labour market contribution | 1994 to 2025 |
| `indbeeft` | numeric | value | Payments into early retirement (early retirement contribution) | 1999 to 2025 |
| `indestpi` | numeric | value | Deposits in banks etc., market value of bonds and mortgage deeds in custody at 31 December | 1983 to 2025 |
| `indskib` | numeric | value | Net income from ship shares, including wind turbines covered by the share rules | 1986 to 2025 |
| `intgrayd` | numeric | value | Integration benefit for refugees, social assistance to foreigners | 1999 to 2025 |
| `invudl` | numeric | value | Distribution from investment funds with dividend tax withheld | 1991 to 2025 |
| `jubjub` | numeric | value | Anniversary bonus and severance pay excluding pension | 2002 to 2025 |
| `kapindkp` | numeric | value | Taxable capital income calculated by the tax authority | 1987 to 2025 |
| `kapitialt` | numeric | value | Total capital income excluding share income | 2002 to 2025 |
| `kapitpriv` | numeric | value | Total capital income excluding share income and business capital income | 2002 to 2025 |
| `kapitvirk` | numeric | value | Total business capital income | 2002 to 2025 |
| `kappens` | numeric | value | Deduction from personal income for private capital pension and capital insurance | 1987 to 2013 |
| `kapvaers` | numeric | value | Reserve fund distributions from credit associations and capital value increases of capital-type pension schemes | 1993 to 2025 |
| `khflygt` | numeric | value | Activation benefit, social assistance recipients | 1994 to 2025 |
| `kiskat` | numeric | value | Church tax for members of the national church |  |
| `kmskat` | numeric | value | Municipal tax |  |
| [`koejd`](#var-ind-koejd) | numeric | value | Cash value of property in Denmark owned at 31 December | 1983 to 2025 |
| `kom_res_forlob` | numeric | value | Municipal resource programme, resource programme benefit | 2013 to 2025 |
| `kontanthj_13` | numeric | value | Social assistance (maintenance) | 1994 to 2025 |
| [`konthj`](#var-ind-konthj) | numeric | value | Taxable social assistance (maintenance) | 1994 to 2025 |
| `kontskfri` | numeric | value | Tax-free social assistance | 2002 to 2025 |
| [`kont_gl`](#var-ind-kont_gl) | numeric | value | Social assistance 1980-1993 | 1980 to 1993 |
| [`korstoett`](#var-ind-korstoett) | numeric | value | Housing support and housing benefit | 1984 to 2025 |
| [`korydial`](#var-ind-korydial) | numeric | value | Child benefit and family allowance paid, scaled to a full calendar year | 1984 to 2025 |
| `kursakt` | numeric | value | Market value of Danish shares and investment fund certificates in custody at 31 December | 1984 to 2025 |
| `kursgevinster` | numeric | value | Capital gains | 2019 to 2025 |
| `kursusg` | numeric | value | Allowance for courses and travel in labour market training and single subjects | 1994 to 2025 |
| `ledighedsydelse` | numeric | value | Benefit paid to unemployed people assigned to flexible jobs | 2005 to 2025 |
| [`lejev_egen_bolig`](#var-ind-lejev_egen_bolig) | numeric | value | Imputed rent of own home |  |
| `lejindt` | numeric | value | Taxable net rental income from renting out a home part of the year, and summer house and room rental | 1993 to 2025 |
| `lignfrdp` | numeric | value | Assessment deductions | 1987 to 2025 |
| `loenmio` | numeric | value | Other employee expenses (box 58) | 1984 to 2025 |
| [`loenmv`](#var-ind-loenmv) | numeric | value | Total wage income, before the 2013 revision | 1980 to 2013 |
| `loenskpl` | numeric | value | Taxable wage income including fringe benefits and taxable wages from abroad | 2002 to 2025 |
| `mllska` | numeric | value | Calculated middle-bracket state tax | 1994 to 2009 |
| [`netovskud`](#var-ind-netovskud) | numeric | value | Net profit from self-employment, before capital income and expenses, before the 2013 revision | 1994 to 2013 |
| [`netovskud_13`](#var-ind-netovskud_13) | numeric | value | Net profit from self-employment (from 1987 after capital income and expenses) |  |
| [`netovskud_gl`](#var-ind-netovskud_gl) | numeric | value | Net profit from self-employment, before capital income and expenses, old definition | 1980 to 2013 |
| [`nystgr`](#var-ind-nystgr) | character | code | Occupational grouping, 1980-1995 | 1980 to 1995 |
| `oblakt` | numeric | value | Market value of bonds in custody (assets) at 31 December | 1995 to 2025 |
| `oblgaeld` | numeric | value | Market value of bond debt at 31 December | 1995 to 2025 |
| `offpens` | numeric | value | Old-age and disability pension |  |
| `offpens_efterlon_13` | numeric | value | Old-age and disability pension, heating aid, early retirement pay and flexible benefit |  |
| [`off_overforsel_13`](#var-ind-off_overforsel_13) | numeric | value | Public transfers |  |
| [`omfang`](#var-ind-omfang) | character | code | Extent of tax liability |  |
| `omfskpl` | numeric | code | Code for the extent of tax liability, 1980-2001 | 1980 to 2001 |
| [`overforsindk`](#var-ind-overforsindk) | numeric | value | Transfer income including payments from pension funds, instalment pensions etc. | 1980 to 2013 |
| [`overg`](#var-ind-overg) | numeric | value | Transitional benefit | 1994 to 2006 |
| [`ovrig_dagpenge_akas_13`](#var-ind-ovrig_dagpenge_akas_13) | numeric | value | All payments from unemployment insurance funds except early retirement, transitional benefit, unemployment benefit and similar |  |
| [`ovrig_kontanthjalp_13`](#var-ind-ovrig_kontanthjalp_13) | numeric | value | Activation, unemployment and rehabilitation benefits etc. | 1983 to 2025 |
| `ovrig_overforsel_13` | numeric | value | Other transfers (student grants, housing benefit, green cheque and child benefit) | 1983 to 2025 |
| `ovskejd` | numeric | value | Imputed rent of own home (calculated by the tax authority) | 1980 to 1999 |
| [`ovskejd02_ny`](#var-ind-ovskejd02_ny) | numeric | value | Imputed rent of own home, 1984-2006 | 1984 to 2006 |
| [`ovskejd07`](#var-ind-ovskejd07) | numeric | value | Imputed rent of own home, 2007-2013 | 2007 to 2013 |
| `pantakt` | numeric | value | Market value of mortgage deeds in custody (assets) at 31 December | 1995 to 2025 |
| [`pantgaeld`](#var-ind-pantgaeld) | numeric | value | Mortgage deed debt at 31 December | 1987 to 2025 |
| `pasboern` | numeric | value | Benefits from municipalities other than social assistance, activation, rehabilitation, introduction benefit and survivor's assistance | 1994 to 2004 |
| `penbpa` | numeric | value | Pension payments liable to labour market contribution | 1994 to 2025 |
| `penbpb` | numeric | value | Pension payments from former employers, not liable to labour market contribution | 1994 to 2025 |
| `pensblb2` | numeric | value | Pension paid by an insurance company or bank | 1990 to 2025 |
| `pensblb7` | numeric | value | Pension from a pension fund | 1991 to 2025 |
| [`perindkialt`](#var-ind-perindkialt) | numeric | value | Total personal income excluding imputed rent, before deduction of interest expenses, before the 2013 revision | 1980 to 2013 |
| `perindkp` | numeric | value | Taxable personal income calculated by the tax authority | 1987 to 2025 |
| [`peroevrigformue`](#var-ind-peroevrigformue) | numeric | value | Share income, profit or loss from ship shares, summer house rental income etc., before the 2013 revision | 1980 to 2013 |
| `peroevrigformue_13` | numeric | value | Share income, profit or loss from ship shares, summer house rental income etc., 2013 definition |  |
| [`persamlinknetrent_ny`](#var-ind-persamlinknetrent_ny) | numeric | value | Total income including imputed rent less deductible interest expenses, before the 2013 revision | 1980 to 2013 |
| [`personindk`](#var-ind-personindk) | numeric | value | Total personal income without capital income, before deduction of labour market contribution and special pension contribution |  |
| `pfrdkm` | numeric | value | Personal allowance for municipality, county or health contribution, and church tax | 1983 to 2025 |
| `pfrdst` | numeric | value | Personal allowance for state tax |  |
| `privat_pension_13` | numeric | value | Private pensions paid out | 1991 to 2025 |
| `qaktie` | numeric | value | Value of share option remuneration | 2002 to 2025 |
| [`qaktivf`](#var-ind-qaktivf) | numeric | value | Total assets at year end excluding pension wealth | 1980 to 2005 |
| [`qaktivf_ny05`](#var-ind-qaktivf_ny05) | numeric | value | Assets at year end excluding pension wealth | 1995 to 2025 |
| `qaktska` | numeric | value | Tax on share income reported to the tax authority | 1994 to 2025 |
| `qanden` | numeric | value | Fees that are taxable but carry no labour market contribution or preliminary tax | 2002 to 2025 |
| [`qandpens`](#var-ind-qandpens) | numeric | value | Payments from labour market pensions (excluding civil servant pensions) and private pensions | 1991 to 2025 |
| `qarblos` | numeric | value | Payments from unemployment insurance funds of unemployment benefit and similar | 2002 to 2025 |
| `qbistyd` | numeric | value | Social assistance, activation, rehabilitation, integration and unemployment benefits | 1994 to 2025 |
| `qbistyd2` | numeric | value | Taxable social assistance, activation and rehabilitation benefits | 1994 to 2025 |
| `qeftlon` | numeric | value | Early retirement pay, transitional benefit and (from 2008) flexible benefit |  |
| `qhvirksk` | numeric | value | Preliminary tax on amounts withdrawn from business schemes | 1988 to 2025 |
| [`qivark`](#var-ind-qivark) | numeric | value | Benefit paid by unemployment insurance funds to entrepreneurs | 1988 to 2001 |
| [`qmidyd`](#var-ind-qmidyd) | numeric | value | Temporary transfer income (social assistance, benefits including leave benefits) | 1980 to 2013 |
| `qorlov` | numeric | value | Benefit during childcare leave and sabbatical | 2002 to 2003 |
| [`qorlov2`](#var-ind-qorlov2) | numeric | value | Benefit paid by unemployment insurance funds during leave for childcare, education and sabbatical | 1994 to 2013 |
| [`qpassiv`](#var-ind-qpassiv) | numeric | value | Liabilities at year end for tax purposes | 1980 to 1996 |
| [`qpassivn`](#var-ind-qpassivn) | numeric | value | Liabilities at year end | 1995 to 2025 |
| [`qpensialt`](#var-ind-qpensialt) | numeric | value | All pension income | 1980 to 2013 |
| [`qpensny`](#var-ind-qpensny) | numeric | value | Old-age and disability pension, partial pension and tax-free supplements to disability pensioners | 1980 to 2013 |
| [`qpenspri`](#var-ind-qpenspri) | numeric | value | Payments from labour market pensions (excluding civil servant pensions) and private pensions from Denmark | 1991 to 2025 |
| `qrentind` | numeric | value | Total taxable interest income from Denmark except interest income in self-employment |  |
| [`qrentud2`](#var-ind-qrentud2) | numeric | value | Total deductible interest expenses including business interest | 1980 to 2013 |
| `qsar` | numeric | value | A range of one-off incomes and profit on sale of property under certain conditions | 1980 to 1995 |
| `qskatfri` | numeric | value | Tax-free wages from police and judiciary in Greenland, DANIDA and others | 1994 to 2025 |
| [`qsplindk`](#var-ind-qsplindk) | numeric | value | Taxable income |  |
| [`qtilpens`](#var-ind-qtilpens) | numeric | value | Pensions paid by ATP (ATP, special and temporary pension) |  |
| [`qtjpens`](#var-ind-qtjpens) | numeric | value | Civil servant pension including pension to surviving spouses and children | 1991 to 2025 |
| `quddydl` | numeric | value | Training allowance to unemployed people | 1988 to 2025 |
| `qudink` | numeric | value | Personal income from abroad other than wages | 2002 to 2025 |
| `rentbank` | numeric | value | Interest income from bonds, mortgage deeds in custody and bank deposits in Denmark |  |
| [`renteindk`](#var-ind-renteindk) | numeric | value | Total taxable interest income from Denmark | 1980 to 2013 |
| `rentpbed` | numeric | value | Interest income from mortgage deeds not in custody | 1993 to 2009 |
| [`rentudgpr`](#var-ind-rentudgpr) | numeric | value | Deductible interest expenses, excluding interest expenses abroad and in self-employment |  |
| `rentudio` | numeric | value | Other interest expenses | 1984 to 2025 |
| `rentupri` | numeric | value | Interest expense on mortgage debt | 1984 to 2025 |
| `rentvirk` | numeric | value | Interest income related to business, including net interest income from abroad | 2002 to 2025 |
| [`resuink`](#var-ind-resuink) | numeric | value | Residual income including child maintenance, before the 2013 revision | 1994 to 2013 |
| `resuink_13` | numeric | value | Residual income including child maintenance |  |
| [`resuink_gl`](#var-ind-resuink_gl) | numeric | value | Residual income including fee remuneration and child maintenance, old definition | 1980 to 2013 |
| `reval` | numeric | value | Rehabilitation benefit | 1994 to 2025 |
| `rntiovir` | numeric | value | Interest income from Denmark in business | 1987 to 2025 |
| `rntudiov` | numeric | value | Interest expenses in business | 1987 to 2025 |
| `rntudstu` | numeric | value | Interest expense on student loans | 1988 to 2025 |
| [`rnt_udg_off_gaeld`](#var-ind-rnt_udg_off_gaeld) | numeric | value | Interest expense on debt to the public sector | 2013 to 2019 |
| `rudgbank` | numeric | value | Interest expense to banks including mortgage deeds in custody | 1987 to 2025 |
| [`samlink_ny`](#var-ind-samlink_ny) | numeric | value | Total income including imputed rent before deduction of interest expenses, before the 2013 revision | 1980 to 2013 |
| [`samskat`](#var-ind-samskat) | numeric | code | Code for whether a person is jointly taxed with another person |  |
| `sfrifond` | numeric | value | Tax-free distributions from foundations and associations | 1995 to 2025 |
| [`skatfriyd`](#var-ind-skatfriyd) | numeric | value | Tax-free income |  |
| [`skatmvialt_13`](#var-ind-skatmvialt_13) | numeric | value | Tax, labour market contribution and special pension in total, excluding church tax |  |
| [`skatmvialt_ny`](#var-ind-skatmvialt_ny) | numeric | value | Tax, labour market contribution and special pension in total, before the 2013 revision | 1980 to 2013 |
| [`skattot_13`](#var-ind-skattot_13) | numeric | value | Total personal final tax including foreign tax paid, excluding church tax |  |
| [`skattot_ny`](#var-ind-skattot_ny) | numeric | value | Total personal final tax including foreign tax paid, before the 2013 revision | 1980 to 2013 |
| `skpldgan` | numeric | value | Number of taxable days in the year | 1980 to 2001 |
| `sluskat` | numeric | value | Total final tax |  |
| `slutbid` | numeric | value | Total labour market contribution | 1994 to 2025 |
| `slut_lignet` | numeric | code | Indicator for final assessment | 2014 to 2025 |
| `soemand` | numeric | value | Wage income from employment as a seaman | 1994 to 2025 |
| `st12pct` | numeric | value | 12 per cent state tax | 1987 to 1993 |
| `st22pct` | numeric | value | 22 per cent state tax | 1987 to 1993 |
| `st6pct` | numeric | value | 6 per cent state tax | 1987 to 1993 |
| [`stip`](#var-ind-stip) | numeric | value | Student grants from the State Educational Grant and Loan Scheme (SU) | 1983 to 2025 |
| `stskat` | numeric | value | State tax |  |
| [`sundhedsbidrag`](#var-ind-sundhedsbidrag) | numeric | value | Health contribution | 2007 to 2018 |
| `syg_barsel_13` | numeric | value | Sickness benefit paid by municipalities |  |
| `tbkont` | numeric | value | Repaid social assistance and other deductions | 2002 to 2025 |
| `tbkonthj` | numeric | value | Repaid social assistance | 1997 to 2025 |
| [`tilbtot`](#var-ind-tilbtot) | numeric | value | Tax-free supplement to old-age and disability pensioners | 1984 to 2025 |
| `topska` | numeric | value | Calculated top-bracket state tax | 1994 to 2025 |
| `udbytter` | numeric | value | Dividends | 2019 to 2025 |
| `uddan` | numeric | value | Unemployment benefit paid during leave for education | 1994 to 2003 |
| `udd_yd` | numeric | value | Education benefit, unemployment benefit and labour market benefit for unemployed people who exhaust their benefit entitlement | 2013 to 2025 |
| `udkainvr` | numeric | value | Net interest in foreign business | 1987 to 2025 |
| `udlakt` | numeric | value | Foreign assets | 2002 to 2025 |
| `udlfakf` | numeric | value | Foreign capital income covered by a tax relief rule | 1986 to 2025 |
| `udlin2ka` | numeric | value | Foreign capital income exempt under a double taxation agreement (old exemption) | 1987 to 2025 |
| `udloen` | numeric | value | Wages for work abroad, the part identifiable separately from other foreign personal income | 2002 to 2025 |
| `udlpens` | numeric | value | Pensions from abroad | 1998 to 2025 |
| `udlskat` | numeric | value | Foreign tax paid on income abroad | 2002 to 2025 |
| `udprigael` | numeric | value | Debt to mortgage credit institutions, banks etc. abroad | 1997 to 2025 |
| `ulaktie` | numeric | value | Dividends from foreign shares and gains and losses on foreign shares etc. | 2002 to 2025 |
| [`underhol`](#var-ind-underhol) | numeric | value | Maintenance paid (deduction from taxable income) |  |
| `unhindk` | numeric | value | Maintenance and child maintenance received | 1997 to 2025 |
| `varmehjalp` | numeric | value | Heating aid for old-age pensioners | 2002 to 2025 |
| `version` | numeric | code | Module data version | 2004 to 2025 |
| [`virkkod`](#var-ind-virkkod) | numeric | code | Code for whether tax is calculated within or outside the business scheme | 1987 to 2025 |
| [`virkordind`](#var-ind-virkordind) | numeric | value | Net amount paid into the business schemes (special scheme for the self-employed and artists) | 1987 to 2025 |
| `virksk` | numeric | value | Preliminary tax on amounts transferred to the business scheme, the cyclical equalisation scheme and the artists' scheme | 1987 to 2025 |
| `virksomheds_praktik` | numeric | value | Unemployment benefit to people in work placements | 2009 to 2025 |

- []{#var-ind-adagp}**`adagp`:** The variable list gives no years for this variable.
- []{#var-ind-aktieindk}**`aktieindk`:** DST flags a data break within this variable.
- []{#var-ind-amtssk}**`amtssk`:** DST flags a data break within this variable.
- []{#var-ind-andbistandyd}**`andbistandyd`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-andoverforsel}**`andoverforsel`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-arbbidmvalm}**`arbbidmvalm`:** DST flags a data break within this variable.
- []{#var-ind-arbfors}**`arbfors`:** DST flags a data break within this variable.
- []{#var-ind-arblhumv}**`arblhumv`:** DST flags a data break within this variable.
- []{#var-ind-bankgaeld}**`bankgaeld`:** The variable list shows no data for 1994.
- []{#var-ind-befordr}**`befordr`:** DST flags a data break within this variable.
- []{#var-ind-beskst}**`beskst`:** [Codes: [Beskaeftigelsesstatus, 1976-2001 (AKM/Indkomst)](#cs-ind-beskst).]{.col-codes}
- []{#var-ind-beskst02}**`beskst02`:** [Codes: [Beskaeftigelsesstatus, 2002 onwards (AKM/Indkomst)](#cs-ind-beskst02).]{.col-codes}
- []{#var-ind-brutto}**`brutto`:** DST flags a data break within this variable.
- []{#var-ind-corfryns}**`corfryns`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-delpens}**`delpens`:** DST flags a data break across variables. DST's variable list shows 1988 to 2005, but its documentation page gives validity from 1 January 1988 to 31 December 2006.
- []{#var-ind-dispon_ny}**`dispon_ny`:** DST flags a data break within this variable. DST's page says the variable is replaced by dispon_13.
- []{#var-ind-eftloen}**`eftloen`:** DST flags a data break within this variable.
- []{#var-ind-ejendomsvurdering}**`ejendomsvurdering`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-erhvervsindk}**`erhvervsindk`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by erhvervsindk_13.
- []{#var-ind-erhvervsindk_gl}**`erhvervsindk_gl`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by erhvervsindk_13.
- []{#var-ind-form}**`form`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-formrest_ny05}**`formrest_ny05`:** DST flags a data break across variables.
- []{#var-ind-formueindk_brutto}**`formueindk_brutto`:** DST flags a data break within this variable. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- []{#var-ind-formueindk_ny}**`formueindk_ny`:** DST flags a data break within this variable. DST's page says the variable is replaced by formueindk_brutto.
- []{#var-ind-fradrag}**`fradrag`:** DST flags a data break within this variable.
- []{#var-ind-gaeld_til_off}**`gaeld_til_off`:** DST's register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records on 23 August 2022 that IND was re-run for 2017 to 2020 because this variable had not been reset in those years and so carries no content. DST presumes the cause is the tax authority phasing out its EFI system. The variable list shows it for 2013 to 2016 only.
- []{#var-ind-koejd}**`koejd`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-konthj}**`konthj`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-kont_gl}**`kont_gl`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-korstoett}**`korstoett`:** DST flags a data break within this variable.
- []{#var-ind-korydial}**`korydial`:** DST flags a data break within this variable.
- []{#var-ind-lejev_egen_bolig}**`lejev_egen_bolig`:** DST flags a data break within this variable. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- []{#var-ind-loenmv}**`loenmv`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by loenmv_13.
- []{#var-ind-netovskud}**`netovskud`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by netovskud_13. DST's variable list shows 1994 to 2013, but its documentation page gives validity from 1 January 1995 to 31 December 2013.
- []{#var-ind-netovskud_13}**`netovskud_13`:** DST flags a data break both within this variable and across variables. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- []{#var-ind-netovskud_gl}**`netovskud_gl`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by netovskud_13.
- []{#var-ind-nystgr}**`nystgr`:** [Codes: [Stillingsgruppering, 1980-1995 (AKM)](#cs-ind-nystgr).]{.col-codes}
- []{#var-ind-off_overforsel_13}**`off_overforsel_13`:** DST flags a data break both within this variable and across variables. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- []{#var-ind-omfang}**`omfang`:** [Codes: [Omfang af skattepligt (AKM/Indkomst)](#cs-ind-omfang).]{.col-codes} Code for the extent of tax liability. Code 1 is the group DST publishes on: at least 15 at the end of the year, fully taxable all year and resident in Denmark at the start and end of the year. DST flags a data break within this variable: before 2010 the set of values depends on who was in the tax authority's final assessment register that year. Code 5 (dead and not assessed) exists from 2002, and before that those people have code 2. DST's list shows the variable from 1980 and its page says the variable exists from 1980, but the page's validity field gives 1 January 1993.
- []{#var-ind-overforsindk}**`overforsindk`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by off_overforsel_13.
- []{#var-ind-overg}**`overg`:** DST flags a data break across variables.
- []{#var-ind-ovrig_dagpenge_akas_13}**`ovrig_dagpenge_akas_13`:** DST's variable list shows 1980 to 2025, but its documentation page gives validity from 1 January 1983.
- []{#var-ind-ovrig_kontanthjalp_13}**`ovrig_kontanthjalp_13`:** The variable list shows no data for 1991, 1992, 1993.
- []{#var-ind-ovskejd02_ny}**`ovskejd02_ny`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by ovskejd07. DST's variable list shows 1984 to 2006, but its documentation page gives validity from 1 January 1984 to 31 December 2007.
- []{#var-ind-ovskejd07}**`ovskejd07`:** DST flags a data break across variables. DST's page says the variable is replaced by lejev_egen_bolig.
- []{#var-ind-pantgaeld}**`pantgaeld`:** The variable list shows no data for 1994.
- []{#var-ind-perindkialt}**`perindkialt`:** DST flags a data break within this variable. DST's page says the variable is replaced by perindkialt_13.
- []{#var-ind-peroevrigformue}**`peroevrigformue`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-persamlinknetrent_ny}**`persamlinknetrent_ny`:** DST flags a data break within this variable.
- []{#var-ind-personindk}**`personindk`:** Total personal income without capital income, before labour market contribution and special pension contribution. DST flags a data break both within this variable and across variables. The page's validity field says the variable ended on 31 December 2013, but its text gives a formula for 2014 onwards and the variable list shows it to 2025.
- []{#var-ind-qaktivf}**`qaktivf`:** DST flags a data break both within this variable and across variables. DST's variable list shows 1980 to 2005, but its documentation page gives validity from 1 January 1980 to 31 December 2006.
- []{#var-ind-qaktivf_ny05}**`qaktivf_ny05`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-qandpens}**`qandpens`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-qivark}**`qivark`:** DST flags a data break within this variable.
- []{#var-ind-qmidyd}**`qmidyd`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by dagpenge_kontant_13.
- []{#var-ind-qorlov2}**`qorlov2`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-qpassiv}**`qpassiv`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-qpassivn}**`qpassivn`:** DST flags a data break across variables.
- []{#var-ind-qpensialt}**`qpensialt`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-qpensny}**`qpensny`:** DST flags a data break within this variable.
- []{#var-ind-qpenspri}**`qpenspri`:** DST flags a data break across variables.
- []{#var-ind-qrentud2}**`qrentud2`:** DST's page says this variable is replaced by rentudgpr.
- []{#var-ind-qsplindk}**`qsplindk`:** DST flags a data break within this variable.
- []{#var-ind-qtilpens}**`qtilpens`:** DST flags a data break within this variable.
- []{#var-ind-qtjpens}**`qtjpens`:** DST flags a data break across variables.
- []{#var-ind-renteindk}**`renteindk`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-rentudgpr}**`rentudgpr`:** A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- []{#var-ind-resuink}**`resuink`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by resuink_13.
- []{#var-ind-resuink_gl}**`resuink_gl`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by resuink_13.
- []{#var-ind-rnt_udg_off_gaeld}**`rnt_udg_off_gaeld`:** Deductible interest on arrears to the public sector. DST's page says the variable exists from 2014 to 2020, the variable list shows 2013 to 2019, and the register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) says on 1 December 2022 that it has been out of use since 2020 and was removed from the 2020 and 2021 versions of IND.
- []{#var-ind-samlink_ny}**`samlink_ny`:** DST flags a data break within this variable.
- []{#var-ind-samskat}**`samskat`:** The variable list shows no data for 2003.
- []{#var-ind-skatfriyd}**`skatfriyd`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-skatmvialt_13}**`skatmvialt_13`:** DST flags a data break within this variable. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- []{#var-ind-skatmvialt_ny}**`skatmvialt_ny`:** DST flags a data break within this variable. DST's page says the variable is replaced by skatmvialt_13.
- []{#var-ind-skattot_13}**`skattot_13`:** DST flags a data break within this variable. A variable of the 2013 revision. DST's variable list shows it from 1980, but its documentation page gives validity from 1 January 1987, as for perindkialt_13. Use 1987 as the first year.
- []{#var-ind-skattot_ny}**`skattot_ny`:** DST flags a data break both within this variable and across variables. DST's page says the variable is replaced by skattot_13.
- []{#var-ind-stip}**`stip`:** DST flags a data break both within this variable and across variables.
- []{#var-ind-sundhedsbidrag}**`sundhedsbidrag`:** The health contribution was introduced with the 2007 municipal reform at 8 per cent of taxable income. From 2012 it fell by one percentage point a year, was 1 per cent in 2018 and no longer exists from 2019. DST's register history (https://www.dst.dk/extranet/ForskningVariabellister/Registerhistorik/IND.html) records on 23 August 2022 that the variable for 2019 was deleted because it had no content.
- []{#var-ind-tilbtot}**`tilbtot`:** DST flags a data break within this variable.
- []{#var-ind-underhol}**`underhol`:** DST flags a data break within this variable.
- []{#var-ind-virkkod}**`virkkod`:** The variable list shows no data for 1994.
- []{#var-ind-virkordind}**`virkordind`:** DST flags a data break within this variable.

</details>

*DST publishes no labels for 2 of these columns. Where the Label column is filled in anyway, it is this guide's reading of the column name, not an official description.*

*No published source gives a data type for 244 of these 245 columns, so the Type column is our own assumption. Check with `sapply(class)` on a row of your own data before relying on it, especially for code columns, which lose their leading zeros if they arrive as numbers.*

**Join key:** `pnr`.

**Joins to other registers:**

- `pnr` joins to **BEF** (many-to-one).

<details>
<summary>Value sets for the coded columns (5)</summary>

| Code system | Values |
| --- | --- |
| `beskst02` | `01` Selvstændig, `02` Medarbejdende ægtefælle, `03` Lønmodtager og ejer af virksomhed, `04` Lønmodtager, `05` Lønmodtager med understøttelse, `06` Pensionist og ejer af virksomhed, `07` Pensionist, `08` Øvrige, `09` Efterlønsmodtager, `10` Arbejdsløs mindst halvdelen af året (nettoledighed), `11` Modtager af dagpenge (aktivering og lign., sygdom, barsel og orlov), `12` Kontanthjælpsmodtager, `99` Ikke i AKM |
| `socio13` | `11` Selvstændige, `110` Selvstændige, `111` Selvstændige erhvervsdrivende med 10 eller flere ansatte, `112` Selvstændige erhvervsdrivende med 5-9 ansatte, `113` Selvstændige erhvervsdrivende med 1-4 ansatte, `114` Selvstændige erhvervsdrivende uden ansatte, `12` Medarbejdende ægtefælle, `120` Medarbejdende ægtefælle, `13` Lønmodtagere, `131` Lønmodtagere med ledelsesarbejde, `132` Lønmodtager i arbejde der forudsætter færdigheder på højeste niveau, `133` Lønmodtager i arbejde der forudsætter færdigheder på mellemniveau, `134` Lønmodtager i arbejde der forudsætter færdigheder på grundniveau, `135` Andre lønmodtagere, `139` Lønmodtager uden nærmere angivelse, `21` Arbejdsløs mindst halvdelen af året, `210` Arbejdsløse mindst halvdelen af året, `22` Sygedagpenge, orlov mv., `220` Modtager af sygedagpenge, uddannelsesgodtgørelse, orlovsydelser mv., `31` Uddannelsessøgende, `310` Under uddannelse, inkl. skoleelever på min. 15 år, `32` Pensionist/efterløn, `321` Førtidspensionister, `322` Folkepensionister, `323` Efterlønsmodtagere mv., `33` Kontanthjælp, `330` Kontanthjælpsmodtagere, `41` Andre, `410` Andre, `42` Børn, `420` Børn under 15 år, ultimo året |
| `beskst` | `01` Selvstændig, `02` Medarbejd., `03` Lønmodt. m. virksom., `04` Lønmodtager, `05` Lønmodtager med understøt., `06` Pensionist m. virksom., `07` Pensionist, `08` Øvrige, `99` Ikke i AKM |
| `nystgr` | Not listed here - see [DST high-quality variable documentation: NYSTGR](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/NYSTGR) |
| `omfang` | `0` Børn under 15 år og uden indkomst og formue (1998-2001), `1` Fuldt skattepligtig og har bopæl både primo og ultimo året, `2` Har ikke boet i Danmark hele året, eller er død i løbet af året, `3` Findes i oplysningsseddelregisteret men ikke i slutligningsregisteret (fra 2002), `4` Personer under 15 år uden indkomst, samt personer der ikke er skattepligtige, `5` Er død (bobehandlingskode) og ingen indkomst i slutligningsregisteret, `6` Indkomst usandsynlig for mindst en person i familien, kan ikke rettes konsistent |

What these code systems are:

- []{#cs-ind-beskst02}**`beskst02`, Beskaeftigelsesstatus, 2002 onwards (AKM/Indkomst):** A person's main labour-market position during the year. Longer and finer than the 1976-2001 predecessor (beskst): it splits out efterløn, dagpenge and kontanthjælp recipients as their own categories instead of folding them into broader ones. Shared by beskst02 and beskst13, which use the same codes. Not comparable with beskst (see beskst's own reader_note): DST states this directly, not just a difference of degree. Comparable with beskst13 with named exceptions: self-employment income is measured net of capital income in beskst13 rather than gross, and beskst13's amount thresholds are price-adjusted where beskst02's are not. A study spanning both should read DST's own change note before treating them as one continuous series.
- []{#cs-ind-socio13}**`socio13`, Socioøkonomisk klassifikation (SOCIO13):** Socioeconomic position: what a person mainly lived on during the year. The codes are hierarchical, so the first digit is the broad group and the third the detail. Two codes are easy to misread. `410` is **Andre** (other), not unemployed: the unemployed are `210`. And `420` is **children under 15**, a known category rather than a missing value, so it appearing in an adult cohort means the index date is wrong rather than the data being incomplete.
- []{#cs-ind-beskst}**`beskst`, Beskaeftigelsesstatus, 1976-2001 (AKM/Indkomst):** A person's main labour-market position during the year: self-employed, an employee, a pensioner, or one of a few other categories. The predecessor to beskst02, with a shorter, coarser code list. Not comparable with beskst02, in DST's own words, not just a difference of degree: people with an unemployment share over 50 percent, and people on efterløn (early retirement pay), get their own codes under beskst02 that this code list does not have, and the rules for who counts as self-employed also changed. See beskst02's reader_note.
- []{#cs-ind-nystgr}**`nystgr`, Stillingsgruppering, 1980-1995 (AKM):** A four-digit occupation/position grouping used before DISCO. The first digit marks the broad labour-market position (self-employed, employee, out of the labour force and so on), the rest the specific occupation within it. Retired in 1995 and replaced by DISCO. A code's meaning can shift within the window a study covers: DST's own page notes that code 5100 changed meaning in 1992 (the group it now names used code 5500 before that year), so a series spanning 1992 needs the year-by-year note on the source page, not just the current label.
- []{#cs-ind-omfang}**`omfang`, Omfang af skattepligt (AKM/Indkomst):** How fully a person's tax and income data cover the year: fully liable both 1 January and 31 December, moved during the year, died during the year, a child with no income, or one of a few edge cases the tax and settlement registers cannot reconcile. Not a demographic fact about the person, an administrative fact about how complete their income record is. Code 2 changed meaning at the 2002 boundary: before 2002 (and again 2002-2009) it also absorbed children under 15 with no income or wealth, a group that codes 0 and 4 cover separately in other years. Code 5 (died, not settled) only exists from 2002; before that, a death with no settled income was coded 2 instead. DST does not publish exact boundary dates for this drift the way it does for codes 0 and 3 (see above), so treat "2002" as DST's own rounding, not a verified cutover date. DST's own publications and statistikbanktabeller are restricted to omfang=1: an analysis that does not filter on it silently includes partial-year residents, the newly dead, and unsettled records alongside ordinary full-year taxpayers.

Where these values come from:

- **`beskst02`:** [DST high-quality variable documentation: BESKST02](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST02).
- **`socio13`:** [DST's SOCIO classification](https://www.dst.dk/da/Statistik/dokumentation/nomenklaturer/socio) ([the code list as CSV](https://www.dst.dk/klassifikationsbilag/007fb11c-4b35-4c7a-ad2d-f0a2cb0155c0csv_da)).
- **`beskst`:** [DST high-quality variable documentation: BESKST](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/BESKST).
- **`nystgr`:** [DST high-quality variable documentation: NYSTGR](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/Personers-tilknytning-til-arbejdsmarkedet-set-over-hele-aaret--AKM-/NYSTGR).
- **`omfang`:** [DST high-quality variable documentation: OMFANG](https://www.dst.dk/da/TilSalg/data-til-forskning/generelt-om-data/dokumentation-af-data/hoejkvalitetsvariable/personindkomster/omfang).

</details>

**How it is computed:**

**`perindkialt_13`**

```
PERINDKIALT_13 = ERHVERVSINDK_13 + OFF_OVERFORSEL_13 + PRIVAT_PENSION_13 + FORMUEINDK_BRUTTO + RESUINK_13
```
**`loenmv_13`**

```
LOENMV_13 = LOENSKPL + QSKATFRI (1994-) + JUBJUB (1995-) + QAKTIE (1999-) + ADAGPAGN (2002-2013) + ADAGPAG (1994-2001)
```
- `ERHVERVSINDK_13 = LOENMV_13 + HONNY + NETOVSKUD_13`
**`dispon_13`**

```
DISPON_13 = PERINDKIALT_13 + LEJEV_EGEN_BOLIG - RENTUDGPR - SKATMVIALT_13 - UNDERHOL
```
**`aekvivadisp_13`**

```
AEKVIVADISP_13 = family disposable income / (1 + 0.5 * (number of people over 14 in the family - 1) + 0.3 * number of people under 15)
```
