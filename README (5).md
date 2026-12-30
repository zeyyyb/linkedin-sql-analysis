# LinkedIn Job Postings: SQL Analysis (PostgreSQL)

SQL part of my LinkedIn job postings project. The same dataset is also analysed visually in my Power BI project: [linkedin-job-postings-powerbi](https://github.com/zeyyyb/linkedin-job-postings-powerbi).

## What is in this repo

- `schema.sql`: table definitions for `companies` and `job_postings`
- `queries.sql`: four analysis queries (GROUP BY, JOIN, WHERE, AVG)

## Data

Cleaned version of the LinkedIn Job Postings 2023 dataset from Kaggle: 6,063 companies and 15,886 job postings. Loaded into PostgreSQL with pgAdmin.

## Results

| Question | Finding |
|---|---|
| Postings by work type | Full-time 12,844; Contract 1,739; Part-time 1,010 |
| Top hiring companies | City Lifestyle (161), Verizon (113), Insight Global (108), Amazon (93), Google (93) |
| Top part-time employers | Holiday Stationstores (39), 7-Eleven (37), Claire's (30), Vivian Health (26), Appen (21) |
| Average max yearly salary by level | Director about 192k, Executive about 182k, Mid-Senior about 145k, Associate about 104k, Entry level about 99k |

## Notes

- Salary figures only include postings with a yearly pay period and a listed salary. Salaries were rounded to whole numbers during cleaning.
- The internship group has only 5 postings with salary data, so its average is not reliable.
- The data mostly covers US postings.

## Skills used

PostgreSQL, pgAdmin, SELECT, GROUP BY, ORDER BY, JOIN, WHERE, aggregate functions (COUNT, AVG, ROUND).
