
-- =====================================================
-- Project: Inflation and Interest Rate Analysis
-- Script: 01_data_validation.sql
-- Purpose: Inspect and validate the raw economic data
-- =====================================================

-- 1. Inspect CPI dataset
SELECT
    COUNT(*) AS total_records,
    MIN(observation_date) AS first_observation,
    MAX(observation_date) AS last_observation,
    COUNTIF(CPIAUCSL IS NULL) AS missing_values
FROM `YOUR_PROJECT_ID.inflation_analysis.cpi_raw`;


-- 2. Inspect Federal Funds Rate dataset
SELECT
    COUNT(*) AS total_records,
    MIN(observation_date) AS first_observation,
    MAX(observation_date) AS last_observation,
    COUNTIF(FEDFUNDS IS NULL) AS missing_values
FROM `YOUR_PROJECT_ID.inflation_analysis.fed_funds_raw`;


-- 3. Check for duplicate CPI dates
SELECT
    observation_date,
    COUNT(*) AS duplicate_count
FROM `YOUR_PROJECT_ID.inflation_analysis.cpi_raw`
GROUP BY observation_date
HAVING COUNT(*) > 1;


-- 4. Check for duplicate Federal Funds Rate dates
SELECT
    observation_date,
    COUNT(*) AS duplicate_count
FROM `YOUR_PROJECT_ID.inflation_analysis.fed_funds_raw`
GROUP BY observation_date
HAVING COUNT(*) > 1;
