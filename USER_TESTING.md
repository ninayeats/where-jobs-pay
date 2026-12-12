# User Testing

Three people tested the three dashboards (My Job Search, Occupation Explorer and Metro Profile) on **[ADD: date or date range]**. Sessions were run **[ADD: in person or over screen share]** on the local preview (`malloyyo dashboard dev`).

## Tester 1

[ADD: one-line description, e.g. "classmate, job hunting in finance"]

| Task | What happened | What confused them |
|---|---|---|
| [ADD] | [ADD] | Wanted the headline tiles at the top of each page to describe more clearly what each page covers. |
| [ADD] | [ADD] | Wanted tile titles and descriptions in plain-language questions and sentences instead of jargon. |

## Tester 2

[ADD: one-line description]

| Task | What happened | What confused them |
|---|---|---|
| [ADD] | [ADD] | Wanted numbers formatted for easier reading: salaries as whole dollars, location quotient to 1 decimal, and thousands separators. |
| [ADD] | [ADD] | Wanted tables limited to the 4–5 most useful columns. |
| [ADD] | [ADD] | Wanted tiles ordered: headline numbers, main chart, detail tables, then map/concentration. |

## Tester 3

[ADD: one-line description]

| Task | What happened | What confused them |
|---|---|---|
| [ADD] | [ADD] | Wanted a clearer description for each page, with a one-line source and caveat note on every page. |

## Changes made

| Tester | Problem | Change | Page(s) |
|---|---|---|---|
| 1 | Headline tiles didn't make clear what each page covers. | Added three headline numbers at the top of each page, labeled for what the page covers, each with a short description in a hover tooltip. | All three |
| 1 | Tile titles and descriptions used jargon. | Rewrote every tile title as a plain-language question and every tile description as a plain sentence. | All three |
| 2 | Numbers were hard to read. | Salaries show as whole dollars, location quotient to 1 decimal, and employment with thousands separators. | All three |
| 2 | Tables had too many columns. | Limited every table to at most 5 columns, keeping the most useful ones. | All three |
| 2 | Tiles were in no clear order. | Reordered tiles: headline numbers, main chart, detail tables, then map/concentration. Occupation Explorer has no main chart, so its tables follow the headline numbers. | All three |
| 3 | Page descriptions were unclear and had no source or caveat note. | Rewrote each page's description and added this note to the end of it: "Source: BLS OEWS, May 2025. Metro areas only. Blank = not published. 'Data Analyst' = Operations Research Analysts." | All three |

## Before and after

Screenshots of the local preview before and after the changes, grouped by the change they show. Some screenshots show more than one change, so they appear in more than one place.

### Headline numbers at the top of each page (Tester 1)

| Before | After |
|---|---|
| ![My Job Search before: no headline numbers](screenshots/before-my-job-search.png) | ![My Job Search after: three headline numbers at the top](screenshots/after-my-job-search-1.png) |
| ![Occupation Explorer before: no headline numbers](screenshots/before-occupation-explorer.png) | ![Occupation Explorer after: three headline numbers at the top](screenshots/after-occupation-explorer-1.png) |
| ![Metro Profile before: no headline numbers](screenshots/before-metro-profile-1.png) | ![Metro Profile after: three headline numbers at the top](screenshots/after-metro-profile-1.png) |

### Plain-language tile titles (Tester 1)

| Before | After |
|---|---|
| ![Metro Profile before: titles "Largest Occupations" and "My Jobs Here"](screenshots/before-metro-profile-2.png) | ![Metro Profile after: titles "Which jobs employ the most people here?" and "How do my five jobs do here?"](screenshots/after-metro-profile-2.png) |
| ![Occupation Explorer before: titles "Most Concentrated" and "Pay by State"](screenshots/before-occupation-explorer.png) | ![Occupation Explorer after: titles "Which states pay the most?" and "Where is this job most common?"](screenshots/after-occupation-explorer-3.png) |

### Easier-to-read numbers (Tester 2)

| Before | After |
|---|---|
| ![Occupation Explorer before: salaries with cents](screenshots/before-occupation-explorer.png) | ![Occupation Explorer after: salaries as whole dollars](screenshots/after-occupation-explorer-2.png) |
| ![Metro Profile before: salaries with cents](screenshots/before-metro-profile-2.png) | ![Metro Profile after: salaries as whole dollars](screenshots/after-metro-profile-2.png) |
| ![Occupation Explorer before: location quotient axis without decimals](screenshots/before-occupation-explorer.png) | ![Occupation Explorer after: location quotient axis to 1 decimal](screenshots/after-occupation-explorer-3.png) |

### Fewer table columns (Tester 2)

| Before | After |
|---|---|
| ![My Job Search before: Best-Paying Metros table with 6 columns](screenshots/before-my-job-search.png) | ![My Job Search after: "Where do my jobs pay the most?" table with 5 columns](screenshots/after-my-job-search-2.png) |
| ![Occupation Explorer before: Salary Range by Metro table with 8 columns](screenshots/before-occupation-explorer.png) | ![Occupation Explorer after: pay range table with 5 columns](screenshots/after-occupation-explorer-2.png) |

### Tile order (Tester 2)

| Before | After |
|---|---|
| ![My Job Search before: tile order](screenshots/before-my-job-search.png) | ![My Job Search after: headline numbers and main chart first](screenshots/after-my-job-search-1.png) ![My Job Search after: detail table, then where the jobs are](screenshots/after-my-job-search-2.png) |
| ![Occupation Explorer before: concentration chart before the map](screenshots/before-occupation-explorer.png) | ![Occupation Explorer after: map, then concentration chart, at the end](screenshots/after-occupation-explorer-3.png) |

### Page descriptions with source and caveat note (Tester 3)

| Before | After |
|---|---|
| ![My Job Search before: short description](screenshots/before-my-job-search.png) | ![My Job Search after: clearer description with source and caveat note](screenshots/after-my-job-search-1.png) |
| ![Occupation Explorer before: short description](screenshots/before-occupation-explorer.png) | ![Occupation Explorer after: clearer description with source and caveat note](screenshots/after-occupation-explorer-1.png) |
| ![Metro Profile before: short description](screenshots/before-metro-profile-1.png) | ![Metro Profile after: clearer description with source and caveat note](screenshots/after-metro-profile-1.png) |
