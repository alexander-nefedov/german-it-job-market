
-- Project: German IT Job Market Intelligence
-- Step 08: Supply and Demand Analysis
-- Labour supply per registered vacancy

USE german_it_job_market;

SELECT
    d.report_date,
    r.region_name,

    f.unemployed,
    f.job_seekers,
    f.vacancies,

    ROUND(
        1.0 * f.unemployed
        / NULLIF(f.vacancies, 0),
        2
    ) AS unemployed_per_vacancy,

    ROUND(
        1.0 * f.job_seekers
        / NULLIF(f.vacancies, 0),
        2
    ) AS job_seekers_per_vacancy

FROM fact_job_market AS f

INNER JOIN dim_date AS d
    ON f.date_id = d.date_id

INNER JOIN dim_region AS r
    ON f.region_id = r.region_id

WHERE f.occupation_code = '43'

ORDER BY d.report_date, r.region_name;

-- Minimum and maximum labour market ratios

WITH market_ratios AS (
    SELECT
        d.report_date,
        r.region_name,
        f.unemployed,
        f.job_seekers,
        f.vacancies,

        1.0000 * f.unemployed
            / NULLIF(f.vacancies, 0)
            AS unemployed_per_vacancy,

        1.0000 * f.job_seekers
            / NULLIF(f.vacancies, 0)
            AS job_seekers_per_vacancy

    FROM fact_job_market AS f

    INNER JOIN dim_date AS d
        ON f.date_id = d.date_id

    INNER JOIN dim_region AS r
        ON f.region_id = r.region_id

    WHERE f.occupation_code = '43'
        AND f.vacancies > 0
),

ranked_ratios AS (
    SELECT
        *,

        DENSE_RANK() OVER (
            PARTITION BY region_name
            ORDER BY unemployed_per_vacancy ASC
        ) AS unemployed_min_rank,

        DENSE_RANK() OVER (
            PARTITION BY region_name
            ORDER BY unemployed_per_vacancy DESC
        ) AS unemployed_max_rank,

        DENSE_RANK() OVER (
            PARTITION BY region_name
            ORDER BY job_seekers_per_vacancy ASC
        ) AS job_seekers_min_rank,

        DENSE_RANK() OVER (
            PARTITION BY region_name
            ORDER BY job_seekers_per_vacancy DESC
        ) AS job_seekers_max_rank

    FROM market_ratios
)

SELECT
    report_date,
    region_name,
    unemployed,
    job_seekers,
    vacancies,
    ROUND(unemployed_per_vacancy, 2)
        AS unemployed_per_vacancy,
    ROUND(job_seekers_per_vacancy, 2)
        AS job_seekers_per_vacancy,
    unemployed_min_rank,
    unemployed_max_rank,
    job_seekers_min_rank,
    job_seekers_max_rank

FROM ranked_ratios

WHERE unemployed_min_rank = 1
    OR unemployed_max_rank = 1
    OR job_seekers_min_rank = 1
    OR job_seekers_max_rank = 1

ORDER BY region_name, report_date;

-- Annual supply and demand ratios
-- Complete calendar years

SELECT
    d.year,
    r.region_name,
    COUNT(*) AS reporting_months,
    ROUND(AVG(f.unemployed), 2) AS avg_unemployed,
    ROUND(AVG(f.job_seekers), 2) AS avg_job_seekers,
    ROUND(AVG(f.vacancies), 2) AS avg_vacancies,
    ROUND(
        AVG(f.unemployed)
        / NULLIF(AVG(f.vacancies), 0),
        2
    ) AS unemployed_per_vacancy,
    ROUND(
        AVG(f.job_seekers)
        / NULLIF(AVG(f.vacancies), 0),
        2
    ) AS job_seekers_per_vacancy
FROM fact_job_market f
INNER JOIN dim_date d
    ON f.date_id = d.date_id
INNER JOIN dim_region r
    ON f.region_id = r.region_id
WHERE f.occupation_code = '43'
GROUP BY
    d.year,
    r.region_name
HAVING COUNT(*) = 12
ORDER BY
    d.year,
    r.region_name;

-- Annual supply and demand ratios
-- Comparable year-to-date periods

WITH latest_period AS (
    SELECT
        MONTH(MAX(d.report_date)) AS latest_month
    FROM fact_job_market f
    INNER JOIN dim_date d
        ON f.date_id = d.date_id
    WHERE f.occupation_code = '43'
)

SELECT
    d.year,
    r.region_name,
    COUNT(*) AS reporting_months,
    ROUND(AVG(f.unemployed), 2) AS avg_unemployed,
    ROUND(AVG(f.job_seekers), 2) AS avg_job_seekers,
    ROUND(AVG(f.vacancies), 2) AS avg_vacancies,
    ROUND(
        AVG(f.unemployed)
        / NULLIF(AVG(f.vacancies), 0),
        2
    ) AS unemployed_per_vacancy,
    ROUND(
        AVG(f.job_seekers)
        / NULLIF(AVG(f.vacancies), 0),
        2
    ) AS job_seekers_per_vacancy
FROM fact_job_market f
INNER JOIN dim_date d
    ON f.date_id = d.date_id
INNER JOIN dim_region r
    ON f.region_id = r.region_id
CROSS JOIN latest_period lp
WHERE f.occupation_code = '43'
    AND d.month <= lp.latest_month
GROUP BY
    d.year,
    r.region_name,
    lp.latest_month
HAVING COUNT(*) = lp.latest_month
ORDER BY
    d.year,
    r.region_name;
