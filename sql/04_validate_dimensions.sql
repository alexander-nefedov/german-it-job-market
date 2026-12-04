
-- Project: German IT Job Market Intelligence
-- Step 04: Validate dimension tables

USE german_it_job_market;

SELECT
    'dim_occupation' AS table_name,
    COUNT(*) AS row_count
FROM dim_occupation

UNION ALL

SELECT
    'dim_region',
    COUNT(*)
FROM dim_region

UNION ALL

SELECT
    'dim_date',
    COUNT(*)
FROM dim_date

UNION ALL

SELECT
    'fact_job_market',
    COUNT(*)
FROM fact_job_market;
