-- =====================================================
-- Project: Inflation and Interest Rate Analysis
-- Script: 05_annual_trends.sql
-- Purpose: Examine annual economic trends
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

monthly_data AS (
    SELECT
        c.observation_date,

        EXTRACT(YEAR FROM c.observation_date)
            AS calendar_year,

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
),

valid_data AS (
    SELECT *
    FROM monthly_data
    WHERE inflation_rate IS NOT NULL
      AND federal_funds_rate IS NOT NULL
)

SELECT
    calendar_year,

    COUNT(*) AS valid_months,

    ROUND(AVG(inflation_rate), 2)
        AS average_annual_inflation,

    ROUND(AVG(federal_funds_rate), 2)
        AS average_federal_funds_rate,

    ROUND(
        AVG(federal_funds_rate - inflation_rate), 2
    ) AS average_rate_inflation_spread

FROM valid_data

GROUP BY calendar_year

ORDER BY calendar_year;
