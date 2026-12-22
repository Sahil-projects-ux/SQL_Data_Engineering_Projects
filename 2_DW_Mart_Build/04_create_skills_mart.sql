--Step 4: Mart -Create skills demand mart

--Dropping Schema if it exists to make code idempotent
DROP SCHEMA IF EXISTS skills_mart CASCADE;

--Creating a Schema
CREATE SCHEMA skills_mart;

CREATE TABLE skills_mart.dim_skills(
    skill_id    INTEGER     PRIMARY KEY,
    skills      VARCHAR,
    type        VARCHAR
    );

SELECT 'Loading into Skills Dimension Table AS Info';
INSERT INTO skills_mart.dim_skills(
    skill_id,
    skills,
    type
)
SELECT 
 skill_id,
 skills,
 type
FROM skills_dim; 

--Creating a date_month Table
CREATE TABLE skills_mart.dim_date_month(
    month_started_date      DATE  PRIMARY KEY,
    Year                    INTEGER,
    Month                   INTEGER,
    Quarter                 INTEGER,
    Quarter_name            VARCHAR,
    Year_Quarter            VARCHAR
);

SELECT '==Loading into Date Month Dimension Table==' AS Info;
INSERT INTO skills_mart.dim_date_month(
    month_started_date,
    Year,
    Month,
    Quarter,
    Quarter_name,
    Year_Quarter
)
SELECT DISTINCT
 DATE_TRUNC('month', job_posted_date)::DATE AS month_started_date,
 EXTRACT(YEAR FROM job_posted_date) AS Year,
 EXTRACT(MONTH FROM job_posted_date) AS Month,
 EXTRACT(QUARTER FROM job_posted_date) AS Quarter,
  'Q-'|| EXTRACT(QUARTER FROM job_posted_date)::VARCHAR AS Quarter_name,   
 EXTRACT(YEAR FROM job_posted_date)::VARCHAR ||'-Q'||
    EXTRACT(QUARTER FROM job_posted_date)::VARCHAR AS Year_Quarter   
FROM 
 job_postings_fact
ORDER BY month_started_date; 


CREATE TABLE skills_mart.job_skills_demand_monthly(
    skill_id                INTEGER,
    month_started_date      DATE,
    job_title_short         VARCHAR,
    postings_count          INTEGER,
    remote_postings_count   INTEGER,
    health_insurance_count   INTEGER,
    no_degree_mention_count INTEGER,
    PRIMARY KEY(skill_id, month_started_date, job_title_short),
    FOREIGN KEY(skill_id) REFERENCES skills_mart.dim_skills(skill_id),
    FOREIGN KEY(month_started_date) REFERENCES  skills_mart.dim_date_month(month_started_date)
);

SELECT '==Loading into Job Demand Flat Table==' AS Info;
INSERT INTO skills_mart.job_skills_demand_monthly(
    skill_id,
    month_started_date,
    job_title_short,
    postings_count,
    remote_postings_count,
    health_insurance_count,
    no_degree_mention_count
)
WITH job_postings_prep AS(
    SELECT
        sjd.skill_id,
        DATE_TRUNC('month', jpf.job_posted_date)::DATE AS month_started_date,
        jpf.job_title_short,
        CASE WHEN jpf.job_work_from_home IS TRUE THEN 1 ELSE 0 END AS 'is_remote',
        CASE WHEN jpf.job_health_insurance IS TRUE THEN 1 ELSE 0 END AS 'has_health_insurance',
        CASE WHEN jpf.job_no_degree_mention IS TRUE THEN 1 ELSE 0 END AS 'no_degree_mentioned'
    FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sjd
        ON sjd.job_id = jpf.job_id
    ORDER BY month_started_date    
)
SELECT 
    skill_id,
    month_started_date,
    job_title_short,
    COUNT(*) AS postings_count,
    SUM(is_remote) AS remote_postings_count,
    SUM(has_health_insurance) AS health_insurance_count,
    SUM(no_degree_mentioned) AS no_degree_mention_count
FROM job_postings_prep
GROUP BY ALL
ORDER BY
    skill_id, month_started_date, job_title_short;  

SELECT 'Skill Dimension' AS table_name, COUNT(*) AS record_count FROM skills_mart.dim_skills
UNION ALL
SELECT 'Date Time Dimension', COUNT(*) FROM skills_mart.dim_date_month
UNION ALL 
SELECT 'Job Demand Fact', COUNT(*) FROM skills_mart.job_skills_demand_monthly;  

SELECT '==Skill Dimsension Sample==' AS Info;
SELECT *
FROM skills_mart.dim_skills
LIMIT 5;

SELECT '==Date Time Dimension Sample==' AS Info;
SELECT *
FROM skills_mart.dim_date_month
LIMIT 5;

SELECT '==Job Demand Fact Sample==' AS Info;
SELECT *
FROM skills_mart.job_skills_demand_monthly
LIMIT 5;