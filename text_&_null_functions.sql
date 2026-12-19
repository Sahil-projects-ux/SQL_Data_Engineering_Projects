SELECT CHAR_LENGTH('sql');

SELECT UPPER('Sahil Limbu');

SELECT LOWER('Sahil Limbu');

SELECT LEFT('MyNameISSAHIL', 6);

SELECT RIGHT('MyNameISSAHIL', 5);

SELECT SUBSTRING('MyNameISSAHIL', 7, 2);

SELECT TRIM(' SAHIL ');

SELECT CONCAT('Computer', '-', 'Science');

SELECT 'Computer'||'-'||'Science';

SELECT REPLACE('Sahil_Limvu', 'v', 'b');

SELECT 
 job_title,
 salary_year_avg,
 salary_hour_avg,
 COALESCE(salary_year_avg, (salary_hour_avg*2080)) AS standarized_salary,
 CASE
  WHEN COALESCE(salary_year_avg, (salary_hour_avg*2080)) = NULL THEN 'Missing'
  WHEN COALESCE(salary_year_avg, (salary_hour_avg*2080)) < 50000 THEN 'LOW'
  WHEN COALESCE(salary_year_avg, (salary_hour_avg*2080)) < 85000 THEN 'Medium'
  WHEN COALESCE(salary_year_avg, (salary_hour_avg*2080)) > 85000 THEN 'High'
 END AS salary_bucket 
FROM job_postings_fact
ORDER BY standarized_salary DESC;  