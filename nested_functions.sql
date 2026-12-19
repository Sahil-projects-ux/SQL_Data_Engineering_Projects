--Array Intro
SELECT['python', 'sql', 'r'] AS skills;

WITH skills AS(
    SELECT 'python' AS skill
    UNION ALL
    SELECT 'sql'
    UNION ALL
    SELECT 'r'
),
 skill_array AS(
   SELECT LIST(skill ORDER BY skill) AS SKILLS FROM skills
 )

SELECT SKILLS[1] FROM skill_array; 

--STRUCT
SELECT{skill: 'python', type: 'programming'};

WITH struct_data AS(
    SELECT
    STRUCT_PACK(
        skill := 'python',
        type := 'programming'
        ) AS s
)
SELECT
 s.skill,
 s.type
FROM struct_data;      

WITH structured_data AS(
    SELECT 'python' AS skills, 'programming' AS types 
    UNION ALL
    SELECT 'sql', 'query_language'
    UNION ALL
    SELECT 'r', 'programming'
)
SELECT
 STRUCT_PACK(
    skill := skills,
    type := types
 )
FROM structured_data; 

--ARRAY OF STRUCTS

SELECT[{skill : 'python', type: 'programming'},
{skill : 'sql', type: 'query_language'}] AS array_of_structs;


WITH structured_data AS(
    SELECT 'python' AS skills, 'programming' AS types 
    UNION ALL
    SELECT 'sql', 'query_language'
    UNION ALL
    SELECT 'r', 'programming'
), skills_struct_array_list AS(
    SELECT
    ARRAY_AGG(
    STRUCT_PACK(
        skill := skills,
        type := types
    )
    ) AS skills_array_struct
    FROM structured_data
)
SELECT
 skills_array_struct[1].skill,
 skills_array_struct[2].type,
 skills_array_struct[3]
FROM skills_struct_array_list;

--MAP


--JSON
WITH raw_json AS(
    SELECT
    '{"skill":"python", "type":"programming"}'::JSON AS skill_json
)
SELECT
 STRUCT_PACK(
    skill := JSON_EXTRACT_STRING(skill_json, '$.skill'),
    type := JSON_EXTRACT_STRING(skill_json, '$.type')
 )  AS json_to_struct
FROM raw_json;  

--JSON TO ARRAY OF STRUCTS
SELECT 
    '[
    {"skill":"python", "type":"programming"},
      {"skill":"sql", type:"query_language"}
      ]'::JSON AS json_array_struct; 

--ARRAY EXAMPLE
CREATE OR REPLACE TEMP TABLE jobs_skill_array AS
SELECT
 jpf.job_id,
 jpf.job_title_short,
 jpf.salary_year_avg,
 ARRAY_AGG(sd.skills) AS skills_list
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
  ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
  ON sjd.skill_id = sd.skill_id
GROUP BY
 jpf.job_id,
 jpf.job_title_short,
 jpf.salary_year_avg;  

--Analytical query of median salary using the skills
with flat_skills AS(
    SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_list) AS unnested_skills
    FROM jobs_skill_array
)
SELECT
 unnested_skills,
 MEDIAN(salary_year_avg) AS median_salary
FROM flat_skills
GROUP BY
 unnested_skills
ORDER BY 
 median_salary DESC
LIMIT 40;  

--Example OF ARRAY OF STRUCTS
CREATE OR REPLACE TEMP TABLE skills_array_of_struct AS
SELECT
jpf.job_id,
jpf.job_title_short,
jpf.salary_year_avg,
ARRAY_AGG(
    STRUCT_PACK(
        skill_name := sd.skills,
        skill_type := sd.type
    ) 
) AS skills_name_and_type
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
ON sjd.skill_id = sd.skill_id
GROUP BY
jpf.job_id,
jpf.job_title_short,
jpf.salary_year_avg; 

WITH flat_table AS(
    SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_name_and_type).skill_name AS skill_name,
    UNNEST(skills_name_and_type).skill_type AS skill_type
    FROM skills_array_of_struct
)
SELECT
 skill_type,
 MEDIAN(salary_year_avg) AS median_salary
FROM flat_table
GROUP BY
 skill_type
ORDER BY median_salary DESC;  



