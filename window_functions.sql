SELECT 
 job_id,
 job_title_short,
 job_country,
 salary_hour_avg,
 AVG(salary_hour_avg) OVER(
    PARTITION BY job_title_short, job_country
 ) AS salary_avg
FROM
 job_postings_fact
WHERE salary_hour_avg IS NOT NULL
 AND job_country != 'United States'
ORDER BY
 RANDOM()
LIMIT 30;  

SELECT 
 job_id,
 job_title_short,
 salary_year_avg,
 RANK() OVER(
    ORDER BY salary_year_avg DESC
 ) AS ranked_salary
FROM
 job_postings_fact
WHERE salary_year_avg IS NOT NULL
ORDER BY
 salary_year_avg DESC
LIMIT 30;  

SELECT 
 job_posted_date,
 job_title_short,
 salary_hour_avg,
 AVG(salary_hour_avg) OVER(
    PARTITION BY job_title_short
    ORDER BY job_posted_date
 ) AS salary_avg_running_time
FROM
 job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY
job_title_short,
 job_posted_date 
LIMIT 30;  

SELECT 
 job_id,
 job_title_short,
 salary_hour_avg,
 RANK() OVER(
    PARTITION BY job_title_short
    ORDER BY salary_hour_avg DESC
 ) AS ranked_salary
FROM
 job_postings_fact
WHERE salary_hour_avg IS NOT NULL
ORDER BY
 salary_hour_avg DESC,
 job_title_short
LIMIT 30;  

