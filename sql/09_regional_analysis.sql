
USE german_it_job_market;

-- Monthly regional shares
-- Berlin as a percentage of Germany

SELECT
    d.report_date,

    de.unemployed AS unemployed_de,
    be.unemployed AS unemployed_be,
    ROUND(
        100.0 * be.unemployed
        / NULLIF(de.unemployed, 0),
        2
    ) AS unemployed_share_pct,

    de.job_seekers AS job_seekers_de,
    be.job_seekers AS job_seekers_be,
    ROUND(
        100.0 * be.job_seekers
        / NULLIF(de.job_seekers, 0),
        2
    ) AS job_seekers_share_pct,

    de.vacancies AS vacancies_de,
    be.vacancies AS vacancies_be,
    ROUND(
        100.0 * be.vacancies
        / NULLIF(de.vacancies, 0),
        2
    ) AS vacancies_share_pct,

    de.vacancies_inflow_12m AS inflow_de,
    be.vacancies_inflow_12m AS inflow_be,
    ROUND(
        100.0 * be.vacancies_inflow_12m
        / NULLIF(de.vacancies_inflow_12m, 0),
        2
    ) AS inflow_share_pct

FROM fact_job_market de

INNER JOIN fact_job_market be
    ON de.date_id = be.date_id
    AND de.occupation_code = be.occupation_code

INNER JOIN dim_date d
    ON de.date_id = d.date_id

WHERE de.occupation_code = '43'
    AND de.region_id = 1
    AND be.region_id = 2

ORDER BY d.report_date;

-- Annual regional shares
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
    COUNT(*) AS reporting_months,

    ROUND(
        100.0 * AVG(be.unemployed)
        / NULLIF(AVG(de.unemployed), 0),
        2
    ) AS unemployed_share_pct,

    ROUND(
        100.0 * AVG(be.job_seekers)
        / NULLIF(AVG(de.job_seekers), 0),
        2
    ) AS job_seekers_share_pct,

    ROUND(
        100.0 * AVG(be.vacancies)
        / NULLIF(AVG(de.vacancies), 0),
        2
    ) AS vacancies_share_pct,

    ROUND(
        100.0 * AVG(be.vacancies_inflow_12m)
        / NULLIF(AVG(de.vacancies_inflow_12m), 0),
        2
    ) AS inflow_share_pct

FROM fact_job_market de

INNER JOIN fact_job_market be
    ON de.date_id = be.date_id
    AND de.occupation_code = be.occupation_code

INNER JOIN dim_date d
    ON de.date_id = d.date_id

CROSS JOIN latest_period lp

WHERE de.occupation_code = '43'
    AND de.region_id = 1
    AND be.region_id = 2
    AND d.month <= lp.latest_month

GROUP BY
    d.year,
    lp.latest_month

HAVING COUNT(*) = lp.latest_month

ORDER BY d.year;

-- Monthly regional ratios and gaps
-- Berlin compared with Germany

WITH regional_ratios AS (
    SELECT
        d.report_date,

        1.0000 * de.unemployed
            / NULLIF(de.vacancies, 0)
            AS unemployed_ratio_de,

        1.0000 * be.unemployed
            / NULLIF(be.vacancies, 0)
            AS unemployed_ratio_be,

        1.0000 * de.job_seekers
            / NULLIF(de.vacancies, 0)
            AS job_seekers_ratio_de,

        1.0000 * be.job_seekers
            / NULLIF(be.vacancies, 0)
            AS job_seekers_ratio_be

    FROM fact_job_market de

    INNER JOIN fact_job_market be
        ON de.date_id = be.date_id
        AND de.occupation_code = be.occupation_code

    INNER JOIN dim_date d
        ON de.date_id = d.date_id

    WHERE de.occupation_code = '43'
        AND de.region_id = 1
        AND be.region_id = 2
)

SELECT
    report_date,

    ROUND(unemployed_ratio_de, 2)
        AS unemployed_ratio_de,

    ROUND(unemployed_ratio_be, 2)
        AS unemployed_ratio_be,

    ROUND(
        unemployed_ratio_be
        / NULLIF(unemployed_ratio_de, 0),
        2
    ) AS unemployed_regional_ratio,

    ROUND(
        unemployed_ratio_be - unemployed_ratio_de,
        2
    ) AS unemployed_regional_gap,

    ROUND(job_seekers_ratio_de, 2)
        AS job_seekers_ratio_de,

    ROUND(job_seekers_ratio_be, 2)
        AS job_seekers_ratio_be,

    ROUND(
        job_seekers_ratio_be
        / NULLIF(job_seekers_ratio_de, 0),
        2
    ) AS job_seekers_regional_ratio,

    ROUND(
        job_seekers_ratio_be - job_seekers_ratio_de,
        2
    ) AS job_seekers_regional_gap

FROM regional_ratios

ORDER BY report_date;

-- Monthly regional comparison
-- Berlin versus Germany excluding Berlin

WITH regional_data AS (
    SELECT
        d.report_date,

        be.unemployed AS unemployed_be,
        be.job_seekers AS job_seekers_be,
        be.vacancies AS vacancies_be,
        be.vacancies_inflow_12m AS inflow_be,

        CAST(de.unemployed AS SIGNED)
            - CAST(be.unemployed AS SIGNED)
            AS unemployed_rest,

        CAST(de.job_seekers AS SIGNED)
            - CAST(be.job_seekers AS SIGNED)
            AS job_seekers_rest,

        CAST(de.vacancies AS SIGNED)
            - CAST(be.vacancies AS SIGNED)
            AS vacancies_rest,

        CAST(de.vacancies_inflow_12m AS SIGNED)
            - CAST(be.vacancies_inflow_12m AS SIGNED)
            AS inflow_rest

    FROM fact_job_market de

    INNER JOIN fact_job_market be
        ON de.date_id = be.date_id
        AND de.occupation_code = be.occupation_code

    INNER JOIN dim_date d
        ON de.date_id = d.date_id

    WHERE de.occupation_code = '43'
        AND de.region_id = 1
        AND be.region_id = 2
)

SELECT
    report_date,

    unemployed_be,
    unemployed_rest,

    job_seekers_be,
    job_seekers_rest,

    vacancies_be,
    vacancies_rest,

    inflow_be,
    inflow_rest,

    ROUND(
        1.0000 * unemployed_be
        / NULLIF(vacancies_be, 0),
        2
    ) AS unemployed_ratio_be,

    ROUND(
        1.0000 * unemployed_rest
        / NULLIF(vacancies_rest, 0),
        2
    ) AS unemployed_ratio_rest,

    ROUND(
        1.0000 * job_seekers_be
        / NULLIF(vacancies_be, 0),
        2
    ) AS job_seekers_ratio_be,

    ROUND(
        1.0000 * job_seekers_rest
        / NULLIF(vacancies_rest, 0),
        2
    ) AS job_seekers_ratio_rest

FROM regional_data

ORDER BY report_date;
