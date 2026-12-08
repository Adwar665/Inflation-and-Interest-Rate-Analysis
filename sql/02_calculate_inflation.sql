
-- =====================================================
-- Project: Inflation and Interest Rate Analysis
-- Script: 02_calculate_inflation.sql
-- Purpose: Calculate year-over-year inflation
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

economic_analysis AS (
    SELECT
        c.observation_date,
        c.CPIAUCSL AS cpi_index,
        c.previous_year_cpi,

        SAFE_DIVIDE(
            c.CPIAUCSL - c.previous_year_cpi,
            c.previous_year_cpi
        ) * 100 AS inflation_rate,

        f.FEDFUNDS AS federal_funds_rate

    FROM cpi_comparison AS c

    LEFT JOIN
        `project-28f91b04-3a0a-40dc-886.inflation_analysis.fed_funds_raw` AS f
    ON c.observation_date = f.observation_date
)

SELECT
    observation_date,
    ROUND(cpi_index, 2) AS cpi_index,
    ROUND(previous_year_cpi, 2) AS previous_year_cpi,
    ROUND(inflation_rate, 2) AS inflation_rate,
    ROUND(federal_funds_rate, 2) AS federal_funds_rate

FROM economic_analysis

WHERE observation_date BETWEEN
    DATE '2000-01-01' AND DATE '2026-10-01'

ORDER BY observation_date;
