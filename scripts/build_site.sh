#!/usr/bin/env bash
# Builds the GitHub Pages site into docs/ and makes My Job Search the home page.
# Usage: bash scripts/build_site.sh   (from anywhere in the repo)
#
# The dashboards read the data from the raw GitHub URL in datasets/oews/storage.malloy,
# so docs/ holds only HTML and JavaScript: no Parquet file is copied in.
set -euo pipefail
cd "$(dirname "$0")/.."

malloyyo dashboard bundle --out docs --title "Where Do Jobs Pay?" --no-serve

# malloyyo orders the menu by dashboard filename, so the files are numbered (1_, 2_, 3_) to put
# My Job Search first. Its default docs/index.html is still a plain list; replace it with a
# redirect so the site root opens My Job Search.
cat > docs/index.html <<'HTML'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Where Do Jobs Pay?</title>
<meta http-equiv="refresh" content="0; url=./oews.1_my_job_search.html">
<link rel="canonical" href="./oews.1_my_job_search.html">
<script>location.replace("./oews.1_my_job_search.html" + location.search + location.hash);</script>
</head>
<body>
<p><a href="./oews.1_my_job_search.html">Open My Job Search</a></p>
</body>
</html>
HTML

# Drills link to ./<dashboard>.html, but the bundle names the pages oews.<dashboard>.html.
# Add a redirect at each drill URL that keeps the selection (?$OCC_PICK=...).
for page in docs/oews.*.html; do
  name=$(basename "$page"); short=${name#oews.}
  cat > "docs/$short" <<HTML
<!doctype html>
<meta charset="utf-8">
<script>location.replace("./$name" + location.search + location.hash);</script>
<a href="./$name">Open $short</a>
HTML
done

echo "Home page: docs/index.html -> oews.1_my_job_search.html"
