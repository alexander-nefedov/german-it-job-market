
USE german_it_job_market;

-- Occupational granularity assessment
-- Temporal coverage, data availability and market size

WITH total_periods AS (
    SELECT
        COUNT(DISTINCT date_id) AS expected_months
    FROM fact_job_market
    WHERE occupation_code = '43'
)

SELECT
    o.occupation_level,
    o.occupation_code,
    o.occupation_name,
    r.region_name,

    COUNT(*) AS reporting_months,

    ROUND(
        100.0 * COUNT(*)
        / tp.expected_months, 2
    ) AS coverage_pct,

    ROUND(
        100.0 * COUNT(f.vacancies)
        / tp.expected_months, 2
    ) AS vacancies_available_pct,

    SUM(
        CASE WHEN f.vacancies = 0
            THEN 1 ELSE 0
        END
    ) AS vacancies_zero_months,

    SUM(
        CASE WHEN f.vacancies_status = 'suppressed'
            THEN 1 ELSE 0
        END
    ) AS vacancies_suppressed_months,

    ROUND(
        100.0 * COUNT(f.vacancies_inflow_12m)
        / tp.expected_months, 2
    ) AS inflow_available_pct,

    ROUND(AVG(f.vacancies), 2) AS avg_vacancies,

    MIN(f.vacancies) AS min_vacancies,

    MAX(f.vacancies) AS max_vacancies,

    ROUND(AVG(f.job_seekers), 2) AS avg_job_seekers

FROM fact_job_market f

INNER JOIN dim_occupation o
    ON f.occupation_code = o.occupation_code

INNER JOIN dim_region r
    ON f.region_id = r.region_id

CROSS JOIN total_periods tp

WHERE o.occupation_level BETWEEN 3 AND 5

GROUP BY
    o.occupation_level,
    o.occupation_code,
    o.occupation_name,
    r.region_name,
    tp.expected_months

ORDER BY
    o.occupation_level,
    o.occupation_code,
    r.region_name;

-- Occupational demand structure
-- Level 3: share of total registered IT demand

SELECT
    d.report_date,
    r.region_name,
    o.occupation_code,
    o.occupation_name,
    f.vacancies,
    t.vacancies AS vacancies_total,
    ROUND(
        100.0 * f.vacancies /
        NULLIF(t.vacancies, 0), 2
    ) AS vacancies_share_pct,
    f.vacancies_inflow_12m AS inflow_12m,
    t.vacancies_inflow_12m AS inflow_total_12m,
    ROUND(
        100.0 * f.vacancies_inflow_12m /
        NULLIF(t.vacancies_inflow_12m, 0), 2
    ) AS inflow_share_pct
FROM fact_job_market f
INNER JOIN fact_job_market t
    ON f.date_id = t.date_id
    AND f.region_id = t.region_id
    AND t.occupation_code = '43'
INNER JOIN dim_occupation o
    ON f.occupation_code = o.occupation_code
INNER JOIN dim_date d
    ON f.date_id = d.date_id
INNER JOIN dim_region r
    ON f.region_id = r.region_id
WHERE o.occupation_level = 3
ORDER BY
    d.report_date,
    r.region_name,
    o.occupation_code;

    -- Annual occupational demand structure
-- Level 3: comparable YTD periods

WITH latest_period AS (
    SELECT MONTH(MAX(d.report_date)) AS latest_month
    FROM fact_job_market f
    INNER JOIN dim_date d
        ON f.date_id = d.date_id
    WHERE f.occupation_code = '43'
)
SELECT
    d.year,
    r.region_name,
    o.occupation_code,
    o.occupation_name,
    COUNT(*) AS reporting_months,
    ROUND(AVG(f.vacancies), 2) AS avg_vacancies,
    ROUND(
        100.0 * AVG(f.vacancies) /
        NULLIF(AVG(t.vacancies), 0), 2
    ) AS vacancies_share_pct,
    ROUND(
        AVG(f.vacancies_inflow_12m), 2
    ) AS avg_inflow_12m,
    ROUND(
        100.0 * AVG(f.vacancies_inflow_12m) /
        NULLIF(AVG(t.vacancies_inflow_12m), 0), 2
    ) AS inflow_share_pct
FROM fact_job_market f
INNER JOIN fact_job_market t
    ON f.date_id = t.date_id
    AND f.region_id = t.region_id
    AND t.occupation_code = '43'
INNER JOIN dim_occupation o
    ON f.occupation_code = o.occupation_code
INNER JOIN dim_date d
    ON f.date_id = d.date_id
INNER JOIN dim_region r
    ON f.region_id = r.region_id
CROSS JOIN latest_period lp
WHERE o.occupation_level = 3
    AND d.month <= lp.latest_month
GROUP BY
    d.year,
    r.region_name,
    o.occupation_code,
    o.occupation_name,
    lp.latest_month
HAVING COUNT(*) = lp.latest_month
ORDER BY
    d.year,
    r.region_name,
    o.occupation_code;

    -- Annual occupational supply and demand
-- Level 3: comparable YTD periods

WITH latest_period AS (
    SELECT MONTH(MAX(d.report_date)) AS latest_month
    FROM fact_job_market f
    INNER JOIN dim_date d
        ON f.date_id = d.date_id
    WHERE f.occupation_code = '43'
)
SELECT
    d.year,
    r.region_name,
    o.occupation_code,
    o.occupation_name,
    COUNT(*) AS reporting_months,
    ROUND(AVG(f.unemployed), 2) AS avg_unemployed,
    ROUND(AVG(f.job_seekers), 2) AS avg_job_seekers,
    ROUND(AVG(f.vacancies), 2) AS avg_vacancies,
    ROUND(
        AVG(f.unemployed) /
        NULLIF(AVG(f.vacancies), 0), 2
    ) AS unemployed_per_vacancy,
    ROUND(
        AVG(f.job_seekers) /
        NULLIF(AVG(f.vacancies), 0), 2
    ) AS job_seekers_per_vacancy
FROM fact_job_market f
INNER JOIN dim_occupation o
    ON f.occupation_code = o.occupation_code
INNER JOIN dim_date d
    ON f.date_id = d.date_id
INNER JOIN dim_region r
    ON f.region_id = r.region_id
CROSS JOIN latest_period lp
WHERE o.occupation_level = 3
    AND d.month <= lp.latest_month
GROUP BY
    d.year,
    r.region_name,
    o.occupation_code,
    o.occupation_name,
    lp.latest_month
HAVING COUNT(*) = lp.latest_month
ORDER BY
    d.year,
    r.region_name,
    o.occupation_code;

    -- Anforderungsniveau: historical vacancy coverage
-- Comparison of level 5 with the official level 2 total

WITH coverage_data AS (
    SELECT
        d.report_date,
        r.region_name,
        SUM(CASE
            WHEN o.occupation_level = 2
            THEN f.vacancies
        END) AS vacancies_level_2,
        SUM(CASE
            WHEN o.occupation_level = 5
            THEN f.vacancies
        END) AS vacancies_level_5
    FROM fact_job_market f
    INNER JOIN dim_occupation o
        ON f.occupation_code = o.occupation_code
    INNER JOIN dim_date d
        ON f.date_id = d.date_id
    INNER JOIN dim_region r
        ON f.region_id = r.region_id
    WHERE o.occupation_level IN (2, 5)
    GROUP BY
        d.report_date,
        r.region_name
)
SELECT
    report_date,
    region_name,
    vacancies_level_2,
    vacancies_level_5,
    vacancies_level_2 - vacancies_level_5
        AS vacancies_gap,
    ROUND(
        100.0 * vacancies_level_5
        / NULLIF(vacancies_level_2, 0), 2
    ) AS coverage_pct
FROM coverage_data
ORDER BY
    region_name,
    report_date;