
-- =====================================================
-- Project: Inflation and Interest Rate Analysis
-- Script: 06_correlation_analysis.sql
-- Purpose: Measure the correlation between inflation
-- and the federal funds rate
-- =====================================================

WITH cpi_comparison AS (
    SELECT
        observation_date,
        CPIAUCSL,
        LAG(CPIAUCSL, 12) OVER (
            ORDER BY observation_date
        ) AS previous_year_cpi
    FROM
        `project-28f91b04-3a0a-40dc-886.inflation_analysis.cpi_raw`
),

combined_data AS (
    SELECT
        c.observation_date,

        SAFE_DIVIDE(
            c.CPIAUCSL - c.previous_year_cpi,
            c.previous_year_cpi
        ) * 100 AS inflation_rate,

        f.FEDFUNDS AS federal_funds_rate

    FROM cpi_comparison AS c

    LEFT JOIN
        `project-28f91b04-3a0a-40dc-886.inflation_analysis.fed_funds_raw` AS f
    ON c.observation_date = f.observation_date

    WHERE c.observation_date BETWEEN
        DATE '2000-01-01' AND DATE '2026-10-01'
)

SELECT
    COUNT(*) AS valid_observations,

    ROUND(AVG(inflation_rate), 2)
        AS average_inflation,

    ROUND(AVG(federal_funds_rate), 2)
        AS average_interest_rate,

    ROUND(
        CORR(inflation_rate, federal_funds_rate), 4
    ) AS correlation_coefficient

FROM combined_data

WHERE inflation_rate IS NOT NULL
  AND federal_funds_rate IS NOT NULL;
