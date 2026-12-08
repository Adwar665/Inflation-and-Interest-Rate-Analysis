
-- =====================================================
-- Project: Inflation and Interest Rate Analysis
-- Script: 03_compare_inflation_and_rates.sql
-- Purpose: Compare inflation with federal funds rates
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
    observation_date,

    ROUND(inflation_rate, 2) AS inflation_rate,

    ROUND(federal_funds_rate, 2) AS federal_funds_rate,

    ROUND(
        federal_funds_rate - inflation_rate, 2
    ) AS rate_inflation_spread,

    CASE
        WHEN inflation_rate IS NULL
          OR federal_funds_rate IS NULL
            THEN 'Unavailable'

        WHEN federal_funds_rate > inflation_rate
            THEN 'Rate above inflation'

        WHEN federal_funds_rate < inflation_rate
            THEN 'Rate below inflation'

        ELSE 'Equal'
    END AS comparison_result

FROM combined_data

ORDER BY observation_date;
