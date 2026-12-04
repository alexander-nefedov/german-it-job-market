
-- Project: German IT Job Market Intelligence
-- Step 03: Create fact table

USE german_it_job_market;

CREATE TABLE IF NOT EXISTS fact_job_market (
    occupation_code VARCHAR(5) NOT NULL,
    region_id SMALLINT UNSIGNED NOT NULL,
    date_id INT UNSIGNED NOT NULL,

    unemployed INT UNSIGNED,
    job_seekers INT UNSIGNED,
    vacancies INT UNSIGNED,
    vacancies_inflow_12m INT UNSIGNED,

    unemployed_status VARCHAR(10) NOT NULL,
    job_seekers_status VARCHAR(10) NOT NULL,
    vacancies_status VARCHAR(10) NOT NULL,
    vacancies_inflow_12m_status VARCHAR(10) NOT NULL,

    source_file VARCHAR(255) NOT NULL,

    PRIMARY KEY (occupation_code, region_id, date_id),

    CONSTRAINT fk_fact_occupation
        FOREIGN KEY (occupation_code)
        REFERENCES dim_occupation (occupation_code),

    CONSTRAINT fk_fact_region
        FOREIGN KEY (region_id)
        REFERENCES dim_region (region_id),

    CONSTRAINT fk_fact_date
        FOREIGN KEY (date_id)
        REFERENCES dim_date (date_id),

    CONSTRAINT chk_unemployed_status
        CHECK (unemployed_status IN
            ('reported', 'zero', 'suppressed', 'missing')),

    CONSTRAINT chk_job_seekers_status
        CHECK (job_seekers_status IN
            ('reported', 'zero', 'suppressed', 'missing')),

    CONSTRAINT chk_vacancies_status
        CHECK (vacancies_status IN
            ('reported', 'zero', 'suppressed', 'missing')),

    CONSTRAINT chk_inflow_status
        CHECK (vacancies_inflow_12m_status IN
            ('reported', 'zero', 'suppressed', 'missing'))
);
