#!/usr/bin/env bash
# Builds the GitHub Pages site into docs/ and makes My Job Search the home page.
# Usage: bash scripts/build_site.sh   (from anywhere in the repo)
#
# The dashboards read the data from the raw GitHub URL in datasets/oews/storage.malloy,
# so docs/ holds only HTML and JavaScript: no Parquet file is copied in.
set -euo pipefail
cd "$(dirname "$0")/.."

malloyyo dashboard bundle --out docs --title "Where Do Jobs Pay?" --no-serve

# malloyyo's default docs/index.html lists the dashboards alphabetically (Metro Profile first).
# Replace it with a redirect so the site root opens My Job Search.
cat > docs/index.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Where Do Jobs Pay?</title>
<meta http-equiv="refresh" content="0; url=./oews.my_job_search.html">
<link rel="canonical" href="./oews.my_job_search.html">
<script>location.replace("./oews.my_job_search.html" + location.search + location.hash);</script>
</head>
<body>
<p><a href="./oews.my_job_search.html">Open My Job Search</a></p>
</body>
</html>
HTML

echo "Home page: docs/index.html -> oews.my_job_search.html"
