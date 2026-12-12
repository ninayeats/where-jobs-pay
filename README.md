# Where Do Jobs Pay?

**Live site:** https://ninayeats.github.io/where-jobs-pay/

Where Do Jobs Pay? is a set of three interactive dashboards showing what jobs pay, and how many people do them, in every U.S. metro area. It's built for job seekers deciding where to look. **My Job Search** follows the five jobs I'm applying for (Data Analyst, Data Scientist, Economist, Financial Analyst and Financial Advisor). **Occupation Explorer** compares pay, size and concentration for any occupation across metros. **Metro Profile** shows what people do and earn in one metro area. Click a job or metro in one dashboard to open it in another.

## Data source

U.S. Bureau of Labor Statistics, [Occupational Employment and Wage Statistics (OEWS)](https://www.bls.gov/oes/tables.htm), May 2025, metropolitan area file `MSA_M2025_dl.xlsx`. The cleaned data is `data/oews_metro_2025.parquet`: 393 metro areas and 824 occupations. Every column is described in [data_dictionary.md](data_dictionary.md).

## Caveats

- **May 2025 estimates.** Figures are BLS survey estimates, not counts.
- **Metro areas only.** Nonmetropolitan areas are not included, so totals are not national totals.
- **Blank means not published or top-coded, never zero.**
- **Add up one level at a time.** Each metro has a total row, job-family rows and single-occupation rows; summing across levels counts the same jobs twice.
- **"Data Analyst" means Operations Research Analysts** (BLS occupation 15-2031).
- **Pay rankings only include metro–job pairs with at least 50 workers**, because tiny samples produce extreme values.
- **Some medians exceed $600,000.** These are real BLS values, mostly for physicians and surgeons.

Full details are in the Caveats section of [data_dictionary.md](data_dictionary.md).

## Rebuilding

You need Python 3 with pandas and openpyxl, and malloyyo (npm package `@malloydata/malloyyo`) for the last two steps. Run everything from the repo root.

1. **Download** `MSA_M2025_dl.xlsx` from the [BLS OEWS tables page](https://www.bls.gov/oes/tables.htm).
2. **Clean it** into `data/raw/oews_all_jobs_by_metro.csv` (not committed):

   ```bash
   python3 scripts/clean_oews.py MSA_M2025_dl.xlsx data/raw/oews_all_jobs_by_metro
   ```

3. **Convert it to Parquet** at `data/oews_metro_2025.parquet`:

   ```bash
   malloyyo sql -f scripts/build_parquet.sql
   ```

4. **Build the site** into `docs/`:

   ```bash
   bash scripts/build_site.sh
   ```

   This runs `malloyyo dashboard bundle --out docs --title "Where Do Jobs Pay?" --no-serve`, then makes My Job Search the home page. Use the script rather than the bare command, or the home page reverts to a plain list.

The dashboards load the Parquet file from its raw GitHub URL (set in `datasets/oews/storage.malloy`), so pushing a new `data/oews_metro_2025.parquet` to `main` updates the live site's data. Re-run step 4 only when the dashboards change.

To preview the dashboards while editing them, run `malloyyo dashboard dev` and open http://localhost:4173/.
