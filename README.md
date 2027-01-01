# Formula 1 Performance Dashboard

SQL and Power BI analysis of historical Formula 1 race results.

## Questions answered
1. Which drivers have the most race wins?
2. Which constructors have scored the most points?
3. Which teams have the highest DNF rate?

## Tools
MySQL, Power BI, Excel

## What I did
- Loaded 26,000+ race-result records from a Kaggle F1 dataset into MySQL
- Cleaned missing-value markers into proper NULLs
- Wrote SQL queries using JOIN, GROUP BY, HAVING, and CASE WHEN
- Built a Power BI dashboard with KPI cards, ranked charts, and written insights

## Key findings
- Lewis Hamilton leads with 105 race wins
- Ferrari has the most constructor points (11,095), helped by racing since 1950
- The highest DNF rates belong to older teams from less reliable eras

Note: DNF here means no finishing position was recorded, so it slightly understates the true DNF rate.

## Files
- `f1-queries.sql`: all SQL queries
- `F1-Dashboard.pbix`: Power BI file
- `F1-Dashboard.png` / `.pdf`: dashboard export

Data source: Formula 1 World Championship dataset on Kaggle.
