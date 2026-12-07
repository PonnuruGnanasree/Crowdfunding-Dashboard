# 🧮 PostgreSQL Queries

`crowdfunding.sql` answers 14 questions about Kickstarter campaigns using the `project`, `category`, `creator` and `location` tables.

## KPIs covered
* Projects by outcome, country, category and year
* Amount raised, backers and average days to success for successful projects
* Top 10 successful projects by backers and by amount raised
* Overall success rate
* Success rate by category, by year and month, and by goal range

## Extra analysis
* Staff pick vs success rate and backers
* Top 5 cities by number of projects
* Top 3 categories by amount raised in each year (**CTE + window function**)

## SQL features used
`JOIN`, `GROUP BY`, `COUNT(*) FILTER (WHERE ...)`, `CASE`, `EXTRACT`, `TO_CHAR`, CTEs, `RANK() OVER (...)`

## How to run
Load the four tables into PostgreSQL and run `crowdfunding.sql`.
