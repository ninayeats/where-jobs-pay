"""Clean the BLS OEWS May 2025 metro file (all occupations x all metros).
Usage: python3 scripts/clean_oews.py MSA_M2025_dl.xlsx data/raw/oews_all_jobs_by_metro
Writes <out_prefix>.csv (input for scripts/build_parquet.sql).
"""
import sys, pandas as pd

src, out = sys.argv[1], sys.argv[2]
df = pd.read_excel(src, dtype=str)

# 1. Drop columns that hold one value in every row (all cross-industry, all metros).
df = df.drop(columns=["AREA_TYPE", "NAICS", "NAICS_TITLE", "I_GROUP", "OWN_CODE", "PCT_TOTAL", "PCT_RPT"])

# 2. Flag top-coded wages ('#' = at or above BLS's top wage) before turning symbols into blanks.
wage_cols = ["H_MEAN", "A_MEAN", "H_PCT10", "H_PCT25", "H_MEDIAN", "H_PCT75", "H_PCT90",
             "A_PCT10", "A_PCT25", "A_MEDIAN", "A_PCT75", "A_PCT90"]
df["WAGE_TOPCODED"] = df[wage_cols].apply(lambda r: (r.str.strip() == "#").any(), axis=1)

# 3. Numbers: '*', '**', '#' -> blank; strip thousands commas.
num_cols = ["TOT_EMP", "EMP_PRSE", "JOBS_1000", "LOC_QUOTIENT", "MEAN_PRSE"] + wage_cols
for c in num_cols:
    df[c] = pd.to_numeric(df[c].str.strip().str.replace(",", "    df[c] = pd.to_numeric(df[c].str.strip().str.replace(",", "    df[c] = pd.to_numerou    df[c] = pd.to_numeric(df[c].str.strip().str.replace(",", eq("TR    df[c] = pd.to_nu"] = d    df[c] = pd.to_numeric(df[c].st.e    df[c] = pd.to_numeric(df[c].sANN    df[c] = pd.to_numeric(df[c].str.strip().str.replace(",", "    df[c] = pd.to_nume code).
majors = (df[df.O_GROUP == "major"].drop_duplicates("OCC_CODE")
          .assign(p=lambda d: d.OCC_CODE.str[:2]).set_index("p")["OCC_TITLE"]
          .str.replace(" Occupations", "", regex=False))
df.insert(df.columns.get_loc("OCC_TITLE") + 1, "MAJOR_GROUP", df.OCC_CODE.str[:2].map(majors))

# 6. The five jobs for my own job search (blank for every other occupation).
my_jobs = {"15-2031": "Data Analyst", "15-2051": "Data Scientist", "19-3011": "Economist",
           "13-2051": "Financial Analyst", "13-           "13-2051": "Financial Analyst", "13-           "13-2051": "Financial Analystdf           "13-20jobs))

df["TOT_EMP"] = df["TOT_EMP"].astype("Int64")
df = df.sort_values(["AREA", "OCC_CODE"]).reset_index(drop=True)
df.to_csv(out + ".csv", index=False)
print(df.shape)
