SELECT
 job_title_short,
 salary_hour_avg,
 CASE
  WHEN salary_hour_avg < 25 THEN 'Low'
  WHEN salary_hour_avg < 50 THEN 'Medium'
  ELSE 'High'
 END AS salary_category
FROM job_postings_fact
WHERE salary_hour_avg IS NOT NULL
LIMIT 10; 

--Handling Null Values
SELECT
 job_title_short,
 salary_hour_avg,
 CASE
  WHEN salary_hour_avg IS NULL THEN 'Missing'
  WHEN salary_hour_avg < 25 THEN 'Low'
  WHEN salary_hour_avg < 50 THEN 'Medium'
  ELSE 'High'
 END AS salary_category
FROM job_postings_fact
LIMIT 10; 

--Categorizing Categorizal Data
WITH title_lower AS(
   SELECT 
   job_title,
   LOWER(TRIM(job_title)) AS job_title_clean
   FROM job_postings_fact
)
SELECT
 job_title,
 CASE 
  WHEN job_title_clean LIKE '%data%' AND job_title_clean LIKE '%analyst%' THEN 'Data Analyst'
  WHEN job_title_clean LIKE '%data%' AND job_title_clean LIKE '%engineer%' THEN 'Data Engineer'
  WHEN job_title_clean LIKE '%data%' AND job_title_clean LIKE '%scientist%' THEN 'Data Scientist'
  ELSE 'Others'
 END AS job_category,
FROM title_lower
ORDER BY RANDOM()
LIMIT 20; 

--Conditional Aggregations
SELECT 
 job_title_short,
 COUNT(*) AS total_job_postings,
 MEDIAN(
    CASE
    WHEN salary_year_avg < 100000 THEN salary_year_avg
    END
 ) AS median_low_salary,
 MEDIAN(
    CASE
    WHEN salary_year_avg >= 100000 THEN salary_year_avg
    END
 ) AS median_high_salary
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL
GROUP BY
 job_title_short; 

-- Conditional Calculations 
SELECT 
 job_title_short,
 salary_hour_avg,
 salary_year_avg,
 CASE
  WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
  WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg*2080
  END AS salary_category
FROM job_postings_fact
WHERE salary_year_avg IS NOT NULL AND salary_hour_avg IS NOT NULL  

