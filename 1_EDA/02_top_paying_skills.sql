/*
The objective of this project is to find which skills pay the highest for data engineers in USA
 while focusing on remote positions
also finding how frequently are those skills demanded
Question: What are the highest-paying skills for data engineers?
- What is the median salary for each skill required for data engineer?
- How much is the skill frequented to identify both salary and demand?
- Why is it that way? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development
     priorities
*/

SELECT 
  sd.skills,
  jpf.job_country,
  ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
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
HAVING COUNT(jpf.*)>100 
ORDER BY
  median_salary DESC 
LIMIT 25;

/*
Here's a breakdown of the highest-paying skills for Data Engineers:

Points to be noted:
- Terraform sems to be the skill with highest median salary(192k) and still have realtively
  high number of demand 
- Skills like spring, jupyter, golang, mongo have high median salary(more than 155k) but still
  have very less demand(less than 200) 
- airlfow and git have remarkable salary(around 150k) with way high demand(2110 and 1411)  
- Notable skills with both high pay and moderate-to-high frequency include:
  - kubernetes: $155K median salary (960 postings)
  - looker: $145K median salary (426 postings)
  - dynamodb: 145k median salary (368 postings)
- docker, pyspark, elasticsearch, perl, and react all appear in the top 25 for pay, 
  each with hundreds of postings.
- Data pipline tools like spark and kafka have very high demand but their median salary is still
  relatvely low (around 140k)  
- Most skills on the list relatively low demand while somw skills have more demand
  comparatively which shows median salary and demand may not have a straight relationship

Takeaway: The list shows that high salary might not mean high demand and vice versa and learning
          tools like spring, jupyter or golang which have high salary but less demand might not prvide
          much opportunities for people looking to be data engineer in USA.
          Skills like terrafom, airflow, git which have a blend of good salary and high demand may
          be a better choice for people currently looking to be data engineer
            
┌───────────────┬───────────────┬───────────────┬──────────────┐
│    skills     │  job_country  │ median_salary │ demand_count │
│    varchar    │    varchar    │    double     │    int64     │
├───────────────┼───────────────┼───────────────┼──────────────┤
│ terraform     │ United States │      192750.0 │          965 │
│ spring        │ United States │      175500.0 │          172 │
│ jupyter       │ United States │      156250.0 │          129 │
│ golang        │ United States │      156000.0 │          140 │
│ mongo         │ United States │      155527.0 │          111 │
│ ruby          │ United States │      155000.0 │          206 │
│ gdpr          │ United States │      155000.0 │          120 │
│ kubernetes    │ United States │      155000.0 │          960 │
│ graphql       │ United States │      155000.0 │          109 │
│ bitbucket     │ United States │      155000.0 │          129 │
│ typescript    │ United States │      155000.0 │          112 │
│ airflow       │ United States │      154000.0 │         2110 │
│ c             │ United States │      154000.0 │          159 │
│ ansible       │ United States │      153000.0 │          122 │
│ git           │ United States │      150500.0 │         1411 │
│ redis         │ United States │      150000.0 │          124 │
│ perl          │ United States │      148750.0 │          104 │
│ react         │ United States │      145750.0 │          138 │
│ looker        │ United States │      145000.0 │          426 │
│ dynamodb      │ United States │      141250.0 │          368 │
│ spark         │ United States │      140000.0 │         3766 │
│ kafka         │ United States │      140000.0 │         2018 │
│ elasticsearch │ United States │      140000.0 │          200 │
│ pyspark       │ United States │      140000.0 │         1361 │
│ docker        │ United States │      140000.0 │          868 │
└───────────────┴───────────────┴───────────────┴──────────────┘
*/