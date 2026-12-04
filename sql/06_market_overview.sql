
-- Project: German IT Job Market Intelligence
-- Step 06: Market Overview
-- Monthly development of the IT labour market

USE german_it_job_market;

SELECT
    d.report_date,
    r.region_name,
    o.occupation_code,
    o.occupation_name,
    f.unemployed,
    f.job_seekers,
    f.vacancies,
    f.vacancies_inflow_12m
FROM fact_job_market AS f
INNER JOIN dim_occupation AS o
    ON f.occupation_code = o.occupation_code
INNER JOIN dim_region AS r
    ON f.region_id = r.region_id
INNER JOIN dim_date AS d
    ON f.date_id = d.date_id
WHERE f.occupation_code = '43'
ORDER BY
    d.report_date,
    r.region_id;

-- Absolute and relative changes:
-- January 2021 vs October 2026

WITH market_comparison AS (
    SELECT
        r.region_name,
        a.unemployed AS unemployed_start,
        b.unemployed AS unemployed_end,
        a.job_seekers AS job_seekers_start,
        b.job_seekers AS job_seekers_end,
        a.vacancies AS vacancies_start,
        b.vacancies AS vacancies_end,
        a.vacancies_inflow_12m AS inflow_start,
        b.vacancies_inflow_12m AS inflow_end

    FROM fact_job_market AS a

    INNER JOIN fact_job_market AS b
        ON a.region_id = b.region_id
        AND a.occupation_code = b.occupation_code

    INNER JOIN dim_region AS r
        ON a.region_id = r.region_id

    WHERE a.occupation_code = '43'
    AND a.date_id = (
        SELECT MIN(date_id)
        FROM fact_job_market
    )
    AND b.date_id = (
        SELECT MAX(date_id)
        FROM fact_job_market
    )
)
SELECT
    region_name,

    unemployed_start,
    unemployed_end,
    CAST(unemployed_end AS SIGNED)
        - CAST(unemployed_start AS SIGNED)
        AS unemployed_change_abs,
    ROUND(
        (unemployed_end / NULLIF(unemployed_start, 0) - 1) * 100,
        2
    ) AS unemployed_change_pct,

    job_seekers_start,
    job_seekers_end,
    CAST(job_seekers_end AS SIGNED)
        - CAST(job_seekers_start AS SIGNED)
        AS job_seekers_change_abs,
    ROUND(
        (job_seekers_end / NULLIF(job_seekers_start, 0) - 1) * 100,
        2
    ) AS job_seekers_change_pct,

    vacancies_start,
    vacancies_end,
    CAST(vacancies_end AS SIGNED)
        - CAST(vacancies_start AS SIGNED)
        AS vacancies_change_abs,
    ROUND(
        (vacancies_end / NULLIF(vacancies_start, 0) - 1) * 100,
        2
    ) AS vacancies_change_pct,

    inflow_start,
    inflow_end,
    CAST(inflow_end AS SIGNED)
        - CAST(inflow_start AS SIGNED)
        AS inflow_change_abs,
    ROUND(
        (inflow_end / NULLIF(inflow_start, 0) - 1) * 100,
        2
    ) AS inflow_change_pct

FROM market_comparison;
