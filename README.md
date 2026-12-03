# UK Economic Indicators Pipeline

## Problem

Economic indicators that describe the cost of living are published by different organisations, on different schedules and in different formats. Anyone who wants one view of inflation, the labour market and interest rates has to collect each series separately and reconcile them by hand.

This project fetches a chosen set of ONS and Bank of England series on a schedule, checks the data, stores it in SQL Server and feeds a Power BI dashboard.

**Success criteria**
- The data refreshes automatically without manual downloads.
- Each load can be repeated safely without creating duplicates.
- Checks catch empty, duplicated, missing, out-of-range or stale data, and every result is logged.
- Anyone can rebuild it from this README.

## Questions this project answers

1. How has UK inflation changed over the last 10 years?
2. Are earnings keeping up with prices?
3. How do interest rates and unemployment move alongside inflation?

## Architecture



## Data sources

| Series | What it is | Source | Frequency |
|---|---|---|---|
| D7G7 | CPI annual rate, all items | ONS | Monthly |
| MGSX | Unemployment rate, 16 and over, seasonally adjusted | ONS | Monthly |
| KAB9 | Average weekly earnings, total pay | ONS | Monthly |
| IUDBEDR | Official Bank Rate | Bank of England | Daily (converted to monthly in the cleaning step) |

Series codes and dataset paths are confirmed on each source's series page before use. ONS and Bank of England data are published under the Open Government Licence.

## Tools

Python, SQL Server (Developer edition), pandas, pyodbc, GitHub Actions, Power BI.

## How to run it



## Data quality



## Results


## What went wrong and what I learned


## Next steps


