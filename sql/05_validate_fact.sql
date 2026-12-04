
-- Project: German IT Job Market Intelligence
-- Step 05: Validate fact table

USE german_it_job_market;

SELECT
    COUNT(*) AS total_rows,
    SUM(vacancies IS NULL) AS vacancies_null,
    SUM(vacancies = 0) AS vacancies_zero,
    SUM(vacancies_inflow_12m IS NULL) AS inflow_null,
    SUM(vacancies_inflow_12m = 0) AS inflow_zero
FROM fact_job_market;

-- Monthly data update validation

SELECT
    r.region_name,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT f.date_id) AS reporting_periods,
    MAX(d.report_date) AS latest_report_date,
    SUM(
        CASE
            WHEN f.date_id = (
                SELECT MAX(date_id)
                FROM fact_job_market
            )
            THEN 1
            ELSE 0
        END
    ) AS latest_period_rows
FROM fact_job_market f
INNER JOIN dim_region r
    ON f.region_id = r.region_id
INNER JOIN dim_date d
    ON f.date_id = d.date_id
GROUP BY r.region_name
ORDER BY r.region_name;
