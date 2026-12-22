--duckdb dw_marts.duckdb -c ".read build_dw_marts.sql"

--Step 1: Create the Schema Table
.read 01_create_table_dw.sql

--Step 2: Load Data to the Table
.read 02_load_schema_dw.sql

--Step 3: Creating Job Postings Flat Table
.read 03_build_flat_mart.sql

--Step 4: Mart -Create skills demand mart
.read 04_create_skills_mart.sql

--step 5: Mart -Create Priority Mart
.read 05_create_priority_mart.sql

--step 6: Mart -Update Priority Mart
.read 06_update_priority_mart.sql
