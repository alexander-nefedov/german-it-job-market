
-- Project: German IT Job Market Intelligence
-- Step 02: Create dimension tables

USE german_it_job_market;

-- Occupation dimension

CREATE TABLE IF NOT EXISTS dim_occupation (
    occupation_code VARCHAR(5) PRIMARY KEY,
    occupation_name VARCHAR(255) NOT NULL,
    occupation_level TINYINT UNSIGNED NOT NULL,
    parent_code VARCHAR(5),

    CONSTRAINT fk_occupation_parent
        FOREIGN KEY (parent_code)
        REFERENCES dim_occupation (occupation_code),

    CONSTRAINT chk_occupation_level
        CHECK (occupation_level BETWEEN 2 AND 5)
);

-- Region dimension

CREATE TABLE IF NOT EXISTS dim_region (
    region_id SMALLINT UNSIGNED PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL UNIQUE
);

-- Date dimension

CREATE TABLE IF NOT EXISTS dim_date (
    date_id INT UNSIGNED PRIMARY KEY,
    report_date DATE NOT NULL UNIQUE,
    year SMALLINT UNSIGNED NOT NULL,
    month TINYINT UNSIGNED NOT NULL,

    CONSTRAINT chk_month
        CHECK (month BETWEEN 1 AND 12)
);
