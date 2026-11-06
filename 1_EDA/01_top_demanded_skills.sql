/*
The objective of this course is to find which are most in demand skills for people who are 
looking to work remotely as data engineer in USA
The Questions to be asked are:
- What are most in demand skills for data engineers?
- What types of skills are demanded more than others?
- How much in demand are these skills in USA?
*/
SELECT 
  sd.skills,
  jpf.job_country,
  COUNT(jpf.*) AS demand_count
FROM 
  job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id

INNER JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
WHERE
  jpf.job_title_short = 'Data Engineer'
  AND jpf.job_work_from_home = TRUE
  AND jpf.job_country = 'United States'
GROUP BY
 sd.skills,
 jpf.job_country
ORDER BY
  demand_count DESC 
LIMIT 10;

/*  
Here is a breakdown of most demanded skills for data engineers. SQl and python continue to 
 be the most demanded skills for data engineers. Cloud platforms liks aws and azure are in close
 second which show the rising importance of ability to use cloud platforms to do your job 
 for modern data engineers.
 Big data tools like spark are still in high demand.
 The demand of ability to use data platforms like snowflake or databricks is also increasing.
 The demand of proficiency in data pipeline tools like like airflow, kafka  seems to be 
 steadily increasing which indicates that demand for such skills may increase more in future
 which implies new data engineers can learn these skills.
 Secondary programming like Java have lesser demand than the main languages like python and SQL.
 KEY Takeaways:
 1. Python and SQL are most in demand skills.
 2. Cloud Platforms (AWS, Azure) are critical for modern data engineering
 3. Big data tools like spark continue to be in high demand
 4. Data platform like snowflake, databrick show rise in demand
 4. Data pipeline tools (Airflow, kafka) show steday rise indicting future growth




┌────────────┬───────────────┬──────────────┐
│   skills   │  job_country  │ demand_count │
│  varchar   │    varchar    │    int64     │
├────────────┼───────────────┼──────────────┤
│ sql        │ United States │         8665 │
│ python     │ United States │         8118 │
│ aws        │ United States │         5269 │
│ azure      │ United States │         4419 │
│ spark      │ United States │         3766 │
│ snowflake  │ United States │         2974 │
│ databricks │ United States │         2650 │
│ java       │ United States │         2507 │
│ airflow    │ United States │         2110 │
│ kafka      │ United States │         2018 │
└────────────┴───────────────┴──────────────┘
*/
