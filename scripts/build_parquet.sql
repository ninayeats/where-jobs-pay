-- Builds data/oews_metro_2025.parquet from the cleaned BLS OEWS May 2025 metro file.
-- Input: data/raw/oews_all_jobs_by_metro.csv (output of scripts/clean_oews.py; not committed).
COPY (
  SELECT *
  FROM read_csv('data/raw/oews_all_jobs_by_metro.csv',
                header = true,
                types = {'AREA': 'VARCHAR', 'OCC_CODE': 'VARCHAR'})
  ORDER BY AREA, OCC_CODE
) TO 'data/oews_metro_2025.parquet' (FORMAT parquet, COMPRESSION zstd);
