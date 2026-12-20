--duckdb dw_marts.duckdb -c ".read build_dw_marts.sql"

--Step 1: Create the Schema Table
.read 01_create_table_dw.sql

--Step 2: Load Data to the Table
.read 02_load_schema_dw.sql