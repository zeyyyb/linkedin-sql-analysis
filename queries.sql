-- LinkedIn Job Postings: analysis queries (PostgreSQL)

-- 1) Number of postings by work type
SELECT formatted_work_type, COUNT(*)
FROM job_postings
GROUP BY formatted_work_type
ORDER BY COUNT(*) DESC;

-- 2) Top 10 companies by number of postings (JOIN)
SELECT c.name, COUNT(*) AS posting_count
FROM job_postings AS j
JOIN companies AS c ON j.company_id = c.company_id
GROUP BY c.name
ORDER BY posting_count DESC
LIMIT 10;

-- 3) Top 10 companies with part-time postings
SELECT c.name, COUNT(*) AS posting_count
FROM job_postings AS j
JOIN companies AS c ON j.company_id = c.company_id
WHERE j.formatted_work_type = 'Part-time'
GROUP BY c.name
ORDER BY posting_count DESC
LIMIT 10;

-- 4) Average maximum yearly salary by experience level
SELECT formatted_experience_level,
       COUNT(*) AS posting_count,
       ROUND(AVG(max_salary)) AS avg_max_salary
FROM job_postings
WHERE pay_period = 'YEARLY'
  AND max_salary IS NOT NULL
  AND formatted_experience_level IS NOT NULL
GROUP BY formatted_experience_level
ORDER BY avg_max_salary DESC;
