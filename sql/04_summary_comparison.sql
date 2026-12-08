
-- =====================================================
-- Project: Inflation and Interest Rate Analysis
-- Script: 04_summary_comparison.sql
-- Purpose: Summarize the relationship between
-- inflation and federal funds rates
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
        project-28f91b04-3a0a-40dc-886.inflation_analysis.fed_funds_raw` AS f

    ON c.observation_date = f.observation_date

    WHERE c.observation_date BETWEEN
        DATE '2000-01-01' AND DATE '2026-10-01'
),

classified_data AS (
    SELECT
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
),

summary AS (
    SELECT
        comparison_result,
        COUNT(*) AS months

    FROM classified_data
    GROUP BY comparison_result
),

totals AS (
    SELECT
        SUM(
            IF(comparison_result != 'Unavailable', months, 0)
        ) AS valid_months

    FROM summary
)

SELECT
    s.comparison_result,
    s.months,

    CASE
        WHEN s.comparison_result = 'Unavailable'
            THEN NULL

        ELSE ROUND(
            SAFE_DIVIDE(s.months, t.valid_months) * 100,
            2
        )
    END AS percent_of_valid_months

FROM summary AS s
CROSS JOIN totals AS t

ORDER BY
    CASE s.comparison_result
        WHEN 'Rate above inflation' THEN 1
        WHEN 'Rate below inflation' THEN 2
        WHEN 'Equal' THEN 3
        ELSE 4
    END;
