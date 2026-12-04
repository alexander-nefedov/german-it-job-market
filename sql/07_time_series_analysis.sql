
-- Project: German IT Job Market Intelligence
-- Step 07: Time Series Analysis
-- Month-over-Month development

USE german_it_job_market;

WITH monthly_data AS (
    SELECT
        d.report_date,
        r.region_name,
        f.unemployed,
        f.job_seekers,
        f.vacancies,
        f.vacancies_inflow_12m,

        LAG(f.unemployed) OVER w
            AS unemployed_prev,

        LAG(f.job_seekers) OVER w
            AS job_seekers_prev,

        LAG(f.vacancies) OVER w
            AS vacancies_prev,

        LAG(f.vacancies_inflow_12m) OVER w
            AS inflow_prev

    FROM fact_job_market AS f

    INNER JOIN dim_region AS r
        ON f.region_id = r.region_id

    INNER JOIN dim_date AS d
        ON f.date_id = d.date_id

    WHERE f.occupation_code = '43'

    WINDOW w AS (
        PARTITION BY f.region_id
        ORDER BY d.report_date
    )
)


SELECT
    report_date,
    region_name,

    unemployed,
    unemployed_prev,
    CAST(unemployed AS SIGNED)
        - CAST(unemployed_prev AS SIGNED)
        AS unemployed_mom_abs,
    ROUND(
        100.0 * (CAST(unemployed AS SIGNED)
            - CAST(unemployed_prev AS SIGNED))
        / NULLIF(unemployed_prev, 0),
        2
    ) AS unemployed_mom_pct,

    job_seekers,
    job_seekers_prev,
    CAST(job_seekers AS SIGNED)
        - CAST(job_seekers_prev AS SIGNED)
        AS job_seekers_mom_abs,
    ROUND(
        100.0 * (CAST(job_seekers AS SIGNED)
            - CAST(job_seekers_prev AS SIGNED))
        / NULLIF(job_seekers_prev, 0),
        2
    ) AS job_seekers_mom_pct,

    vacancies,
    vacancies_prev,
    CAST(vacancies AS SIGNED)
        - CAST(vacancies_prev AS SIGNED)
        AS vacancies_mom_abs,
    ROUND(
        100.0 * (CAST(vacancies AS SIGNED)
            - CAST(vacancies_prev AS SIGNED))
        / NULLIF(vacancies_prev, 0),
        2
    ) AS vacancies_mom_pct,

    vacancies_inflow_12m,
    inflow_prev,
    CAST(vacancies_inflow_12m AS SIGNED)
        - CAST(inflow_prev AS SIGNED)
        AS inflow_mom_abs,
    ROUND(
        100.0 * (CAST(vacancies_inflow_12m AS SIGNED)
            - CAST(inflow_prev AS SIGNED))
        / NULLIF(inflow_prev, 0),
        2
    ) AS inflow_mom_pct

FROM monthly_data
ORDER BY report_date, region_name;

-- Year-over-Year development

WITH yearly_data AS (
    SELECT
        d.report_date,
        r.region_name,
        f.unemployed,
        f.job_seekers,
        f.vacancies,
        f.vacancies_inflow_12m,

        LAG(f.unemployed, 12) OVER w
            AS unemployed_prev_year,

        LAG(f.job_seekers, 12) OVER w
            AS job_seekers_prev_year,

        LAG(f.vacancies, 12) OVER w
            AS vacancies_prev_year,

        LAG(f.vacancies_inflow_12m, 12) OVER w
            AS inflow_prev_year

    FROM fact_job_market AS f

    INNER JOIN dim_region AS r
        ON f.region_id = r.region_id

    INNER JOIN dim_date AS d
        ON f.date_id = d.date_id

    WHERE f.occupation_code = '43'

    WINDOW w AS (
        PARTITION BY f.region_id
        ORDER BY d.report_date
    )
)

SELECT
    report_date,
    region_name,

    unemployed,
    unemployed_prev_year,
    CAST(unemployed AS SIGNED)
        - CAST(unemployed_prev_year AS SIGNED)
        AS unemployed_yoy_abs,
    ROUND(
        100.0 * (CAST(unemployed AS SIGNED)
            - CAST(unemployed_prev_year AS SIGNED))
        / NULLIF(unemployed_prev_year, 0),
        2
    ) AS unemployed_yoy_pct,

    job_seekers,
    job_seekers_prev_year,
    CAST(job_seekers AS SIGNED)
        - CAST(job_seekers_prev_year AS SIGNED)
        AS job_seekers_yoy_abs,
    ROUND(
        100.0 * (CAST(job_seekers AS SIGNED)
            - CAST(job_seekers_prev_year AS SIGNED))
        / NULLIF(job_seekers_prev_year, 0),
        2
    ) AS job_seekers_yoy_pct,

    vacancies,
    vacancies_prev_year,
    CAST(vacancies AS SIGNED)
        - CAST(vacancies_prev_year AS SIGNED)
        AS vacancies_yoy_abs,
    ROUND(
        100.0 * (CAST(vacancies AS SIGNED)
            - CAST(vacancies_prev_year AS SIGNED))
        / NULLIF(vacancies_prev_year, 0),
        2
    ) AS vacancies_yoy_pct,

    vacancies_inflow_12m,
    inflow_prev_year,
    CAST(vacancies_inflow_12m AS SIGNED)
        - CAST(inflow_prev_year AS SIGNED)
        AS inflow_yoy_abs,
    ROUND(
        100.0 * (CAST(vacancies_inflow_12m AS SIGNED)
            - CAST(inflow_prev_year AS SIGNED))
        / NULLIF(inflow_prev_year, 0),
        2
    ) AS inflow_yoy_pct

FROM yearly_data
ORDER BY report_date, region_name;


-- Development index
-- Base period: annual average 2021 = 100

WITH base_values AS (
    SELECT
        f.region_id,

        AVG(f.unemployed)
            AS unemployed_base,

        AVG(f.job_seekers)
            AS job_seekers_base,

        AVG(f.vacancies)
            AS vacancies_base,

        AVG(f.vacancies_inflow_12m)
            AS inflow_base

    FROM fact_job_market AS f

    INNER JOIN dim_date AS d
        ON f.date_id = d.date_id

    WHERE f.occupation_code = '43'
        AND d.year = 2021

    GROUP BY f.region_id
)


SELECT
    d.report_date,
    r.region_name,

    f.unemployed,
    ROUND(
        100.0 * f.unemployed
        / NULLIF(b.unemployed_base, 0),
        2
    ) AS unemployed_index,

    f.job_seekers,
    ROUND(
        100.0 * f.job_seekers
        / NULLIF(b.job_seekers_base, 0),
        2
    ) AS job_seekers_index,

    f.vacancies,
    ROUND(
        100.0 * f.vacancies
        / NULLIF(b.vacancies_base, 0),
        2
    ) AS vacancies_index,

    f.vacancies_inflow_12m,
    ROUND(
        100.0 * f.vacancies_inflow_12m
        / NULLIF(b.inflow_base, 0),
        2
    ) AS inflow_index

FROM fact_job_market AS f

INNER JOIN dim_date AS d
    ON f.date_id = d.date_id

INNER JOIN dim_region AS r
    ON f.region_id = r.region_id

INNER JOIN base_values AS b
    ON f.region_id = b.region_id

WHERE f.occupation_code = '43'

ORDER BY d.report_date, r.region_name;

