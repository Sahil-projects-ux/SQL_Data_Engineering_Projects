--.read DDL_DML_pt_1.sql

USE data_jobs;

DROP DATABASE IF EXISTS jobs_mart;

CREATE DATABASE IF NOT EXISTS jobs_mart;
SHOW DATABASES;

SELECT 
 *
FROM information_schema.schemata;


USE jobs_mart;

CREATE SCHEMA IF NOT EXISTS staging;

--DROP SCHEMA IF EXISTS staging;

CREATE TABLE IF NOT EXISTS staging.preferred_roles(
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR
);

SELECT 
 *
FROM information_schema.tables
WHERE table_catalog = 'jobs_mart'; 

INSERT INTO staging.preferred_roles(role_id, role_name)
VALUES
    (1, 'Data Engineer'),
    (2, 'Data Analyst'),
    (3, 'Data Scientist'),
    (4, 'Senior Data Engineer'),
    (5, 'Software Engineer'); 

 

ALTER TABLE staging.preferred_roles
ADD COLUMN preferred_role BOOLEAN;

UPDATE staging.preferred_roles
SET preferred_role = TRUE
WHERE role_id = 1 OR role_id = 4;

UPDATE staging.preferred_roles
SET preferred_role = FALSE
WHERE role_id = 2 OR role_id = 3 OR role_id = 5;

ALTER TABLE staging.preferred_roles
RENAME TO priority_roles;

ALTER TABLE staging.priority_roles
RENAME COLUMN preferred_role TO priority_lvl;

ALTER TABLE staging.priority_roles
ALTER COLUMN priority_lvl TYPE INTEGER;

UPDATE staging.priority_roles
SET priority_lvl = 1
WHERE role_name = 'Data Engineer' OR role_name = 'Senior Data Engineer';

SELECT
 *
FROM
 staging.priority_roles;  
