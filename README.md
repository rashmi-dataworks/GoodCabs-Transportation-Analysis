# GoodCabs – Transportation Data Analysis

**A Codebasics Resume Project Challenge | SQL Analysis and Power BI Dashboard**

This repository contains an end-to-end transportation analytics project based on GoodCabs, a cab service operating across tier-2 Indian cities. The project uses business data to examine trip performance, revenue trends, passenger behaviour, and operational target achievement.

The work is being developed in two parts: **SQL-based ad-hoc business analysis** and a **Power BI dashboard**. The SQL analysis and its query outputs are available now. The Power BI dashboard section will be updated once the dashboard is complete.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Business Problem](#business-problem)
- [Project Objectives](#project-objectives)
- [Dataset Overview](#dataset-overview)
- [Tools and Skills](#tools-and-skills)
- [Repository Structure](#repository-structure)
- [SQL Ad-hoc Analysis](#sql-ad-hoc-analysis)
- [How to Explore the Project](#how-to-explore-the-project)
- [Power BI Dashboard](#power-bi-dashboard)
- [Metric and Data Notes](#metric-and-data-notes)
- [Project Status](#project-status)

---

## Project Overview

| Project detail | Description |
|---|---|
| Project | GoodCabs – Transportation Data Analysis |
| Challenge | Codebasics Resume Project Challenge |
| Industry | Transportation / Mobility |
| Analysis period | January–June 2024 |
| Geographic coverage | 10 tier-2 Indian cities |
| Current deliverable | SQL ad-hoc business analysis |
| Next deliverable | Power BI dashboard |

## Business Problem

GoodCabs operates in tier-2 cities and needs to understand how its business is performing across different markets. The analysis focuses on questions such as:

- Which cities generate the highest trip volumes and revenue?
- How do fare and trip characteristics differ by city?
- Are cities meeting their monthly trip targets?
- Which cities are acquiring the most new passengers?
- How frequently do repeat passengers use the service?
- How does the repeat passenger rate change across months and cities?

The project aims to turn the available operational data into clear business insights that can support performance monitoring and decision-making.

## Project Objectives

1. Evaluate city-level trip volume and fare performance.
2. Analyse monthly trip performance against business targets.
3. Understand repeat passenger trip-frequency distribution.
4. Identify the cities with the highest and lowest new passenger counts.
5. Find each city's highest-revenue month.
6. Compare monthly and overall city-level repeat passenger rates.
7. Develop a Power BI dashboard to communicate key metrics and findings.

## Dataset Overview

The project dataset covers **10 cities over six months (January to June 2024)**. The supplied files include trip-level data, passenger summaries, city and date information, repeat-trip distribution, and business targets.

| Dataset | Purpose |
|---|---|
| `fact_trips` | Trip-level information, including fare, distance, date, city, and passenger type |
| `fact_passenger_summary` | Monthly city-level passenger summary |
| `dim_city` | City details and identifiers |
| `dim_date` | Date, month, and day-type attributes |
| `dim_repeat_trip_distribution` | Repeat passenger counts by trip-frequency bucket, city, and month |
| `monthly_target_trips` | Monthly trip targets by city |
| `monthly_target_new_passengers` | Monthly new passenger targets by city |
| `city_target_passenger_rating` | Target average passenger rating by city |

*The original project brief and supporting business-question documents are available in the `source/` folder.*

## Tools and Skills

**Tools**
- MySQL
- SQL
- Microsoft Power BI (dashboard development in progress)

**SQL concepts applied**
- Joins
- Aggregate functions and `GROUP BY`
- Common Table Expressions (CTEs)
- Conditional aggregation using `CASE`
- Window functions
- Ranking with `ROW_NUMBER()` and `RANK()`
- Percentage calculations and `NULLIF()` for safe division
- Date functions for monthly analysis

## Repository Structure

```text
GoodCabs-Transportation-Analysis/
│
├── README.md
├── .gitignore
│
├── source/
│   ├── problem_statement.pdf
│   ├── ad-hoc-requests.pdf
│   ├── Key_Metrics_For_Dashboard.pdf
│   └── primary_and_secondary_questions.pdf
│
├── sql/
│   └── ad-hoc-analysis/
│       ├── 01_city_fare_trip_summary.sql
│       ├── 02_monthly_trip_target_performance.sql
│       ├── 03_repeat_passenger_trip_frequency.sql
│       ├── 04_new_passenger_city_ranking.sql
│       ├── 05_highest_revenue_month_by_city.sql
│       └── 06_repeat_passenger_rate_analysis.sql
│
├── outputs/
│   └── ad-hoc-analysis/
│       ├── 01_city_fare_trip_summary.csv
│       ├── 02_monthly_trip_target_performance.csv
│       ├── 03_repeat_passenger_trip_frequency.csv
│       ├── 04_new_passenger_city_ranking.csv
│       ├── 05_highest_revenue_month_by_city.csv
│       └── 06_repeat_passenger_rate_analysis.csv
│
└── power-bi/
    └── dashboard/
        └── README.md
```

## SQL Ad-hoc Analysis

Six business requests are answered using SQL. Each query is stored separately, and its corresponding result is available as a CSV file in `outputs/ad-hoc-analysis/`.

| # | Business request | Key SQL techniques |
|---:|---|---|
| 01 | City-level trip and fare summary | Joins, aggregation, window function |
| 02 | Monthly city-level trip target performance | CTE, joins, `CASE`, percentage variance |
| 03 | Repeat passenger trip-frequency distribution | CTE, conditional aggregation, percentage calculations |
| 04 | City ranking by new passengers | CTE, aggregation, `ROW_NUMBER()`, `CASE` |
| 05 | Highest-revenue month for each city | CTEs, aggregation, `RANK()`, window functions |
| 06 | Monthly and overall repeat passenger rate by city | Joins, window functions, percentage calculations |

### Query files

- [`01_city_fare_trip_summary.sql`](sql/ad-hoc-analysis/01_city_fare_trip_summary.sql)
- [`02_monthly_trip_target_performance.sql`](sql/ad-hoc-analysis/02_monthly_trip_target_performance.sql)
- [`03_repeat_passenger_trip_frequency.sql`](sql/ad-hoc-analysis/03_repeat_passenger_trip_frequency.sql)
- [`04_new_passenger_city_ranking.sql`](sql/ad-hoc-analysis/04_new_passenger_city_ranking.sql)
- [`05_highest_revenue_month_by_city.sql`](sql/ad-hoc-analysis/05_highest_revenue_month_by_city.sql)
- [`06_repeat_passenger_rate_analysis.sql`](sql/ad-hoc-analysis/06_repeat_passenger_rate_analysis.sql)

## How to Explore the Project

### 1. Clone the repository

```bash
git clone https://github.com/<your-github-username>/GoodCabs-Transportation-Analysis.git
cd GoodCabs-Transportation-Analysis
```

Replace `<your-github-username>` with your GitHub username.

### 2. Review the project brief

Start with the documents in the `source/` folder to understand the business context, project requirements, and ad-hoc requests.

### 3. Run the SQL analysis

1. Open MySQL Workbench or your preferred MySQL client.
2. Connect to the database containing the GoodCabs tables.
3. Open a query from `sql/ad-hoc-analysis/`.
4. Check and update database/schema qualifiers if your local database names differ.
5. Execute the query and compare the result with the corresponding CSV in `outputs/ad-hoc-analysis/`.

> **Note:** The SQL scripts assume the table names and columns supplied with the project dataset. The monthly target query uses `trips_db` and `targets_db` schema qualifiers; update these if your local schema names are different.

## Power BI Dashboard

The Power BI component is currently in progress. The `power-bi/dashboard/` folder is reserved for the completed report and its supporting documentation.

Once completed, this section will be updated with:
- The Power BI `.pbix` report, subject to file-size considerations.
- Dashboard screenshots or exported report pages.
- An explanation of the report pages, KPIs, filters, and key insights.
- A presentation or walkthrough link, if available.

## Metric and Data Notes

- Passenger summary figures are monthly city-level aggregates. Adding them across months produces monthly passenger records, not necessarily distinct individuals across the full six-month period.
- The repeat passenger rates in this project are calculated from the supplied monthly passenger aggregates. They should not be described as cohort retention rates.
- Revenue and percentage outputs are kept numeric in SQL wherever possible so they can be formatted and analysed in Power BI.

## Project Status

| Component | Status |
|---|---|
| Project brief and business-question review | Completed |
| Six SQL ad-hoc business requests | Completed |
| CSV query outputs | Added |
| Power BI dashboard | In progress |
| Dashboard documentation and presentation | To be added |

---

**Part of the Codebasics Resume Project Challenge.**

