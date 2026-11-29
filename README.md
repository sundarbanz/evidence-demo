# TTC Subway Delays

An [Evidence](https://evidence.studio) report that answers: **is the TTC subway getting worse?**

It analyzes ~160,000 subway delay incidents from Toronto Open Data (January 2018–October 2025) and shows that yes — 2024 lost 61% more delay minutes than 2019. Growth is driven mainly by security incidents and people at track level, not by train equipment failures.

## What’s in the report

- Headline KPIs comparing 2019 vs 2024 (minutes lost, delay counts, averages)
- Minutes lost by year and by cause category
- Top delay causes and stations for 2024
- Patterns by hour of day, month, and subway line
- A short look at whether 2025 is improving

Filter by subway line throughout the page.

## Stack

- **Evidence Core** — SQL-driven charts and KPIs in Markdown
- **MotherDuck** — hosted DuckDB warehouse for the delay table
- **City of Toronto Open Data** — TTC Subway Delay Data (Open Government Licence – Toronto)

## Project layout

```
pages/index.md          # The report page
queries/                # SQL used by charts and tables
data/ttc_subway_delays.csv
connection.yaml.example # MotherDuck connection template
theme.yaml              # Evidence theme
```

The CSV merges yearly delay files, joins TTC delay-code descriptions, groups codes into five cause categories, and normalizes line/station names. Rows with 0 minutes of delay are kept in the file but excluded in queries.

## Run it

1. Install the Evidence CLI:

   ```bash
   curl -fsSL https://evidence.studio/install.sh | sh
   ```

2. Create a free [MotherDuck](https://motherduck.com) account. Create a database named `ttc`, then upload `data/ttc_subway_delays.csv` as a table named `subway_delays`.

3. In MotherDuck settings, create a service token, then:

   ```bash
   cp connection.yaml.example connection.yaml
   ```

   Paste your token into `connection.yaml` (this file is gitignored).

4. From this folder:

   ```bash
   evidence validate   # checks page syntax
   evidence dev        # opens the report at localhost:3000
   ```

## Data source

City of Toronto Open Data — [TTC Subway Delay Data](https://open.toronto.ca/), Open Government Licence – Toronto.
