<!-- Generated from schema/registers/ by tools/build-schema-tables.R. Do not edit by hand. -->

| Register | Read as | Join key | Period | Often used |
| --- | --- | --- | --- | --- |
| [AKM](register-reference.qmd#akm) | `"akm"` | `pnr` | 1976 to 2024 | `socio13`, `socio02`, `socio` |
| [BEF](register-reference.qmd#bef) | `"bef"` | `pnr` | 1985-12 to 2026-09 | `koen`, `foed_dag`, `familie_id` |
| [CANCER](register-reference.qmd#cancer) | `"cancer"` | `k_cprnr` | 1943 to 2024 | `c_icd10`, `c_morfo03`, `c_topo3` |
| [DOD](register-reference.qmd#dod) | `"dod"` | `pnr` | 1970 to 2025 | `doddato` |
| [DODSAARS](register-reference.qmd#dodsaars) | `"dodsaars"` | `pnr` | 1970 to 2001 | `d_dodsdto`, `c_dodsmaade`, `c_dod1` |
| [DODSAARSAGER](register-reference.qmd#dodsaarsager) | `"dodsaarsager"` | `pnr` | 2022 to 2024 | `doedsdato`, `doedsaarsag_tilgrundliggende`, `doedsaarsag_kode_1` |
| [DODSAASG](register-reference.qmd#dodsaasg) | `"dodsaasg"` | `pnr` | 2002 to 2022 | `d_dodsdato`, `c_dodtilgrundl_acme`, `c_dod_1a` |
| [DRG_KONTAKTER](register-reference.qmd#drg-lpr3) | `"drg_kontakter"` | `id`, `drgsghforlob_id`, `pnr` | 2021 to 2025 | `aktivitetsaar`, `dia01`, `drg` |
| [DRG_SGHFORLOB](register-reference.qmd#drg-lpr3) | `"drg_sghforlob"` | `id`, `pnr` | 2021 to 2025 | `adiag_drgsghf`, `aktivitetsaar`, `drg_drgsghf` |
| [FAIK](register-reference.qmd#faik) | `"faik"` | `familie_id` | 1987 to 2025 | `famaekvivadisp_13`, `year`, `famdisponibel_13` |
| [FTBARN](register-reference.qmd#ftbarn) | `"ftbarn"` | `PNR` | 1973 to 2025 | `FOED_DAG`, `LEVENDE_ELLER_DOEDFOEDT` |
| [FTFORAEL](register-reference.qmd#ftbarn) | `"ftforael"` | `PNR` | 1973 to 2025 | `FORAELDER_PNR`, `MOR_FAR` |
| [FTNAEVN](register-reference.qmd#ftbarn) | `"ftnaevn"` | `PNR`, `AAR` | 1973 to 2025 |  |
| [IND](register-reference.qmd#ind) | `"ind"` | `pnr` | 1980 to 2025 | `perindkialt_13`, `loenmv_13`, `erhvervsindk_13` |
| [LAB_DM_FORSKER](register-reference.qmd#lab-forsker) | `"lab_dm_forsker"` | `patient_cpr` | 2008 to 2025 | `samplingdate`, `analysiscode`, `value` |
| [LMDB](register-reference.qmd#lmdb) | `"lmdb"` | `pnr` | 1995-12 to 2025-12 | `eksd`, `atc`, `atc1` |
| [LPR_A_DIAGNOSE](register-reference.qmd#lpr-a-diagnose) | `"lpr_a_diagnose"` | `dw_ek_kontakt` | 2019 to 2025 | `diag_kode`, `diag_kode_type`, `senere_afkraeftet` |
| [LPR_A_KONTAKT](register-reference.qmd#lpr-a-kontakt) | `"lpr_a_kontakt"` | `dw_ek_kontakt` | 2017 to 2025 | `dw_ek_forloeb`, `pnr`, `kont_starttidspunkt` |
| [LPR_A_PROCREGISTRERING](register-reference.qmd#lpr3-procedures) | `"lpr_a_procregistrering"` | `dw_ek_kontakt` | 2019 to 2025 | `proc_kode`, `proc_starttidspunkt`, `proc_kode_type` |
| [LPR_ADM](register-reference.qmd#lpr-adm) | `"lpr_adm"` | `recnum` | 1977 to 2019-03 | `pnr`, `d_inddto`, `d_uddto` |
| [LPR_DIAG](register-reference.qmd#lpr-diag) | `"lpr_diag"` | `recnum` | 1977 to 2019-03 | `c_diag`, `c_diagtype`, `c_tildiag` |
| [LPR_SKSOPR](register-reference.qmd#lpr-sksopr) | `"lpr_sksopr"` | `recnum` | 1996 to 2019 | `c_opr`, `c_oprart`, `c_osgh` |
| [LPR_SKSUBE](register-reference.qmd#lpr-sksube) | `"lpr_sksube"` | `recnum` | 1999 to 2019 | `c_opr`, `d_odto`, `year` |
| [MFR](register-reference.qmd#mfr) | `"mfr"` | `cpr_barn` | 1997 to 2018 | `alder_moder`, `bmi_moder`, `cpr_moder` |
| [MFR_NYFOEDTE](register-reference.qmd#mfr-nyfoedte) | `"mfr_nyfoedte"` | `CPRnummer_Barn` | 2019 to 2026 | `DW_EK_Nyfoedt`, `LevendefoedtDoedfoedt`, `FoedselsDato_Barn` |
| [SMR](hospital-medication.qmd#what-smr-holds) | `"smr"` | `v_cpr` | 2018-05 to 2026-06 | `k_adm_id`, `k_region_id`, `d_adm` |
| [SSSY](register-reference.qmd#sysi-sssy) | `"sssy"` | `pnr` | 2005 to 2025 | `ydernr`, `speciale`, `ydlant` |
| [SYSI](register-reference.qmd#sysi-sssy) | `"sysi"` | `pnr` | 1990 to 2005 | `ydernr`, `speciale`, `ydlant` |
| [T_PSYK_ADM](register-reference.qmd#t-psyk-adm) | `"t_psyk_adm"` | `recnum` | 1995 to 2019 | `pnr`, `c_pattype`, `c_adiag` |
| [T_PSYK_DIAG](register-reference.qmd#t-psyk-diag) | `"t_psyk_diag"` | `recnum` | 1995 to 2019 | `c_diag`, `c_diagtype`, `c_tildiag` |
| [UAF_ADM](register-reference.qmd#uaf) | `"uaf_adm"` | `recnum` | 1996 to 2019 | `pnr`, `d_inddto`, `d_uddto` |
| [UAF_DIAG](register-reference.qmd#uaf) | `"uaf_diag"` | `recnum` | 1996 to 2019 | `c_diag`, `c_diagtype`, `year` |
| [UDDA](register-reference.qmd#udda) | `"udda"` | `pnr` | 1980-12 to 2025-09 | `hfaudd`, `udd`, `hf_vfra` |
| [UDDF](register-reference.qmd#uddf) | `"uddf"` | `pnr` | 1974-01 to 2025-09 | `hfaudd`, `hf_vfra`, `hf_vtil` |
| [VNDS](register-reference.qmd#vnds) | `"vnds"` | `pnr` | 1973 to 2024 | `indud_kode`, `haend_dato`, `indud_land` |
| [VNDS_HIST](register-reference.qmd#vnds-hist) | `"vnds_hist"` | `pnr` | 1973 to 2004 | `indud_kode`, `haend_dato`, `indud_land` |
| [VNDS_IND](register-reference.qmd#vnds-ind) | `"vnds_ind"` | `pnr` | 2005 to 2025 | `haend_dato`, `indv_land`, `indvmd` |
| [VNDS_UD](register-reference.qmd#vnds-ud) | `"vnds_ud"` | `pnr` | 2005 to 2025 | `haend_dato`, `udv_land`, `udvmd` |

*60 further satellite/detail registers exist and are fully documented, but are not listed here to keep this table to what most projects actually need first. Look them up by name or by column on [Find a variable](find-a-variable.qmd) instead.*
