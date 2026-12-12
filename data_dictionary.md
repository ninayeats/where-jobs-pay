# Data dictionary

**Source:** U.S. Bureau of Labor Statistics, Occupational Employment and Wage Statistics (OEWS),
May 2025, metropolitan area file `MSA_M2025_dl.xlsx` (https://www.bls.gov/oes/tables.htm).
Cleaned with `scripts/clean_oews.py`, converted with `scripts/build_parquet.sql`.

**File:** `data/oews_metro_2025.parquet`: 150,023 rows, 393 metro areas, 824 detailed occupations.

Cleaning dropped seven columns that hold the same value in every row: AREA_TYPE, NAICS, NAICS_TITLE,
I_GROUP, OWN_CODE, PCT_TOTAL and PCT_RPT. Columns marked "(added)" are not in the BLS file.

## Columns

| Column | Stands for | Meaning |
| --- | --- | --- |
| AREA | Area code | Metro area ID (CBSA code). A label, not a number. |
| AREA_TITLE | Area title | Metro name, e.g. Seattle-Tacoma-Bellevue, WA. |
| PRIM_STATE | Primary state | Two-letter state the metro is mainly in. |
| OCC_CODE | Occupation code | BLS job ID, e.g. 15-2051. 00-0000 = all jobs; codes ending in -0000 = a major group. |
| OCC_TITLE | Occupation title | Official BLS job name. |
| MAJOR_GROUP | Major group (added) | Job family (one of 22), from the first two digits of OCC_CODE. |
| MY_JOB | My job (added) | Data Analyst, Data Scientist, Economist, Financial Analyst or Financial Advisor; blank for every other occupation. |
| O_GROUP | Occupation group | Row level: `total` (all jobs in the metro), `major` (a job family) or `detailed` (a single occupation). |
| TOT_EMP | Total employment | Number of people employed in this occupation in this metro. |
| EMP_PRSE | Employment % relative standard error | Reliability of the employment estimate; lower is better. |
| JOBS_1000 | Jobs per 1,000 | Jobs in this occupation per 1,000 jobs in the metro. |
| LOC_QUOTIENT | Location quotient | How concentrated the job is compared with the U.S.: 1.0 = national average, 2.0 = twice as common. |
| H_MEAN | Hourly mean | Average hourly wage. |
| A_MEAN | Annual mean | Average annual wage. Pulled up by high earners, so usually above the median. |
| MEAN_PRSE | Mean wage % relative standard error | Reliability of the mean wage; lower is better. Above 10 means treat with caution. |
| H_PCT10 | Hourly 10th percentile | Hourly wage at the 10th percentile (entry-level end). |
| H_PCT25 | Hourly 25th percentile | Hourly wage at the 25th percentile. |
| H_MEDIAN | Hourly median | Hourly wage at the 50th percentile: half earn more, half less. |
| H_PCT75 | Hourly 75th percentile | Hourly wage at the 75th percentile. |
| H_PCT90 | Hourly 90th percentile | Hourly wage at the 90th percentile (senior end). |
| A_PCT10 | Annual 10th percentile | Annual wage at the 10th percentile (entry-level end). |
| A_PCT25 | Annual 25th percentile | Annual wage at the 25th percentile. |
| A_MEDIAN | Annual median | Annual wage at the 50th percentile: half earn more, half less. |
| A_PCT75 | Annual 75th percentile | Annual wage at the 75th percentile. |
| A_PCT90 | Annual 90th percentile | Annual wage at the 90th percentile (senior end). |
| WAGE_TOPCODED | Wage top-coded (added) | TRUE where BLS showed `#` for any wage (at or above its top wage). Those wages are blank. |
| ANNUAL_ONLY | Annual only | TRUE where BLS publishes only annual wages (e.g. teachers); hourly wages are blank. |
| HOURLY_ONLY | Hourly only | TRUE where BLS publishes only hourly wages (e.g. actors); annual wages are blank. |

## Caveats

- **May 2025 estimates.** All figures are BLS survey estimates for May 2025, not counts.
- **Metro areas only.** Nonmetropolitan areas are not included, so totals are not national totals.
- **Blank = not published or top-coded, never zero.** BLS symbols `*` and `**` (not available) and `#` (top-coded) were turned into blanks. Treat a blank as unknown.
- **Add up one O_GROUP level at a time.** A metro's `total` row already contains its `major` rows, which contain the `detailed` rows. Summing across levels counts the same jobs more than once.
- **"Data Analyst" = Operations Research Analysts.** In MY_JOB, "Data Analyst" is BLS occupation 15-2031, Operations Research Analysts.
- **Pay rankings only include metro–job pairs with at least 50 workers.** Dashboard tiles that rank or list individual metro rows by pay leave out rows where TOT_EMP is blank or below 50, because tiny samples produce extreme values.
- **Some medians exceed $600,000, and they are real BLS values.** These are mostly physicians and surgeons (e.g. Milwaukee-Waukesha, WI surgeons, median $762,360), plus one airline-pilot and one firefighting-supervisor row. The 50-worker rule does not remove them.
