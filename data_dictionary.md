# Data dictionary

**Source:** U.S. Bureau of Labor Statistics, Occupational Employment and Wage Statistics (OEWS),
May 2025, metropolitan area file `MSA_M2025_dl.xlsx` (https://www.bls.gov/oes/tables.htm).
Cleaned with `scripts/clean_oews.py`, converted with `scripts/build_parquet.sql`.

**File:** `data/oews_metro_2025.parquet`: 150,023 rows, 393 metro areas, 824 detailed occupations.

**Small samples:** Some metro and occupation rows rest on very few workers, so their wages can be extreme (e.g. orthopedic surgeons in Springfield, MO: median $869,540, equal to the 90th percentile). These are real BLS values, not cleaning errors. The dashboards rank or list individual metro rows by pay only where TOT_EMP is not blank and at least 50.

| Column | Stands for | Meaning |
| --- | --- | --- |
| AREA | Area code | Metro area ID (CBSA code). A label, not a number |
| AREA_TITLE | Area title | Metro name, e.g. Seattle-Tacoma-Bellevue, WA |
| PRIM_STATE | Primary state | State the metro is mainly in |
| OCC_CODE | Occupation code | BLS job ID, e.g. 15-2051. 00-0000 = all jobs; -0000 = major group |
| OCC_TITLE | Occupation title | Official BLS job name |
| MAJOR_GROUP | Major group (added) | Job family, from the first two digits of OCC_CODE |
| MY_JOB | My job (added) | Data Analyst, Data Scientist, Economist, Financial Analyst or Financial Advisor; blank otherwise | MY_JOB | My jocup| MY_JOB | My job (added) | Data Analyst, Data Scientist, Economist, Financial Analyst or Finampl| MY_JOB | My job (added) | Data Analyst, Data Scientist, Economist, Financial Analyst orta| MY_JOB | My job (added) | Data Analyst, Data Scientist, Economist, Financial A,00| MY_JOB | My job (added) | Data Analyst, Data Scientist, Economist, Financial Analyst or Financi U.| MY_JOB | My job (added) | De as | MY_JOB | My EAN, A_MEAN | Hourly / annual mean | Average wage |
| MEAN_PRSE | Mean wage % relative standard error | Reliability of the mean wage; lower is better |
| H_PCT10 ... H_PCT90 | Hourly percentiles | Hourly wage at the 10th, 25th, 50th (H_MEDIAN), 75th, 90th percentile |
| A_PCT10 ... A_PCT90 | Annual percentiles | Annual wage at the 10th, 25th, 50th (A_MEDIAN), 75th, 90th percentile |
| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed # (wage at| WAGE_TOPCOD same value: AREA_TYPE, NAICS, NAICS_TITLE, I_GROUP, OWN_CODE, PCT_TOTAL, PCT_RPT.
