/*
The objective of this project is to find the most optimal skills for data engineers in USA
to learn seperated by taking the salary and demand into account
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/

SELECT 
    sd.skills,
    jpf.job_country,
    ROUND(MEDIAN(jpf.salary_year_avg), 1) AS median_salary,
    COUNT(jpf.*) AS demand_count,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
    ROUND((LN(COUNT(jpf.*)) * MEDIAN(jpf.salary_year_avg))/1_000_000, 2) AS optimal_score
FROM job_postings_fact jpf
INNER JOIN skills_job_dim sjd ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim sd ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.salary_year_avg IS NOT NULL
    AND jpf.job_work_from_home = True 
    AND jpf.job_country = 'United States'
GROUP BY
    sd.skills,
    jpf.job_country
HAVING 
    COUNT(sjd.job_id) >= 100
ORDER BY
    optimal_score DESC
LIMIT 25;

/*
Here's a breakdown of the most optimal skills for Data Engineers, based on both high demand and high salaries:

Top Skills by Optimal Score:
- Terraform leads the list with a $192K median salary and 146 postings, resulting in the highest overall "optimal score".
- Python, AWS and SQL dominate demand (over 500 postings each), with strong median salaries more than 130k.
- airflow(154k salary and 298 jobs), spark(140k salary and 269 jobs) are highly sought after data pipeline tools
- Tools like Snowflake, Azure, and Databricks each have 250–475 postings and median salaries between $128–$137K.
- Snowflake seems to be the more popular data platform than databrick with higher demand and salary.
- git, kafka and azure all have relatively good optimal score with moderate demand and salary
- secondary language like java may also prove benefitial in future
- skills like tableu, Power BI, r all have low optimal core with low salary and demand

summary:
  It seems skill having the highest salary or highest number of demand are not sure optimal skills to learn
  for data engineers in USA.
  A skills having high salary may not have high demand and a skill with high demand may not have good salry
  It seems like skills like terraform, python, airflow, spark etc which have a combination of both demand and salary maybe
  more optimal for new data engineers

┌────────────┬───────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │  job_country  │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    varchar    │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ terraform  │ United States │      192750.0 │          146 │             5.0 │          0.96 │
│ python     │ United States │      135500.0 │          853 │             6.7 │          0.91 │
│ aws        │ United States │      140000.0 │          583 │             6.4 │          0.89 │
│ sql        │ United States │      130000.0 │          850 │             6.7 │          0.88 │
│ airflow    │ United States │      154000.0 │          298 │             5.7 │          0.88 │
│ spark      │ United States │      140000.0 │          369 │             5.9 │          0.83 │
│ snowflake  │ United States │      139500.0 │          352 │             5.9 │          0.82 │
│ git        │ United States │      150500.0 │          176 │             5.2 │          0.78 │
│ azure      │ United States │      130000.0 │          358 │             5.9 │          0.76 │
│ kafka      │ United States │      140000.0 │          189 │             5.2 │          0.73 │
│ scala      │ United States │      137500.0 │          185 │             5.2 │          0.72 │
│ databricks │ United States │      135500.0 │          202 │             5.3 │          0.72 │
│ kubernetes │ United States │      155000.0 │          101 │             4.6 │          0.72 │
│ java       │ United States │      130000.0 │          214 │             5.4 │           0.7 │
│ redshift   │ United States │      130000.0 │          198 │             5.3 │          0.69 │
│ pyspark    │ United States │      140000.0 │          120 │             4.8 │          0.67 │
│ hadoop     │ United States │      135000.0 │          144 │             5.0 │          0.67 │
│ nosql      │ United States │      135500.0 │          138 │             4.9 │          0.67 │
│ gcp        │ United States │      136000.0 │          119 │             4.8 │          0.65 │
│ r          │ United States │      135289.5 │          116 │             4.8 │          0.64 │
│ power bi   │ United States │      120070.1 │          111 │             4.7 │          0.57 │
│ sql server │ United States │      120000.0 │          116 │             4.8 │          0.57 │
│ tableau    │ United States │      115000.0 │          133 │             4.9 │          0.56 │
└────────────┴───────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
*/