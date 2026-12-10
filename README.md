# U.S. Inflation and Interest Rate Analysis (2000–2026)

## Project Overview

This independent economic research project examines the historical relationship between U.S. inflation and the effective federal funds rate from January 2000 through October 2026. Using SQL and Microsoft Excel, the project investigates changes in inflation, interest rates, and monetary conditions across different economic periods.

## Research Objectives

- Calculate year-over-year inflation using the Consumer Price Index (CPI).
- Examine historical trends in inflation and federal funds rates.
- Identify periods when interest rates exceeded or fell below inflation.
- Evaluate annual economic trends and rate-inflation spreads.
- Communicate economic findings through data visualizations.

## Tools and Technologies

- Google BigQuery — SQL execution and data analysis
- Microsoft Excel — Data visualization
- GitHub — Project documentation and version control
- FRED — Economic data collection

## Data Sources

The economic datasets were obtained from Federal Reserve Economic Data (FRED).

| Dataset | Series ID | Original Records |
|---|---|---:|
| Consumer Price Index | CPIAUCSL | 958 |
| Federal Funds Effective Rate | FEDFUNDS | 869 |

- [Consumer Price Index](https://fred.stlouisfed.org/series/CPIAUCSL)
- [Federal Funds Effective Rate](https://fred.stlouisfed.org/series/FEDFUNDS)

## Methodology

1. Imported the original CSV datasets into Google BigQuery.
2. Validated the datasets for missing values and duplicate observations.
3. Calculated year-over-year inflation using SQL window functions.
4. Combined the datasets using monthly observation dates.
5. Calculated the difference between the federal funds rate and inflation.
6. Aggregated monthly observations into annual averages.
7. Developed economic visualizations using Microsoft Excel.

## SQL Techniques Demonstrated

- Common Table Expressions (CTEs)
- Window functions (`LAG`)
- Aggregate functions (`AVG`, `COUNT`, `SUM`)
- Conditional logic (`CASE WHEN`)
- `LEFT JOIN` and `CROSS JOIN`
- `GROUP BY` and `ORDER BY`
- `SAFE_DIVIDE`
- Date extraction and filtering
- Missing-value and duplicate-record validation

## Key Findings

The analysis examined 322 monthly observations, of which 320 contained valid comparisons.

| Economic Indicator | Months | Percentage |
|---|---:|---:|
| Federal funds rate above inflation | 128 | 40% |
| Federal funds rate below inflation | 192 | 60% |
| Unavailable comparisons | 2 | N/A |

Additional findings include:

- Interest rates declined substantially during the early 2000s.
- The federal funds rate approached zero following the 2008 financial crisis.
- Interest rates remained relatively low throughout much of the post-crisis recovery.
- Average inflation peaked in 2022 within the selected analysis period.
- Interest rates subsequently increased while inflation moderated.

### Statistical Correlation Analysis

A Pearson correlation analysis was conducted using 320 valid monthly observations between January 2000 and October 2026.

| Statistical Measure | Result |
|---|---:|
| Valid monthly observations | 320 |
| Average inflation rate | 2.60% |
| Average federal funds rate | 2.05% |
| Average rate-inflation spread (approximate) | -0.55 percentage points |
| Pearson correlation coefficient | 0.3305 |

The results indicate a weak positive linear relationship between inflation and the effective federal funds rate. Although the two economic indicators tended to move in the same direction, the relatively weak correlation suggests that their relationship is more complex than a simple contemporaneous association.

The analysis does not account for monetary policy transmission lags, additional macroeconomic variables, or structural changes across different economic periods. Therefore, the results should not be interpreted as evidence of causation.

## Data Visualizations

### Historical Inflation and Interest Rate Trends

![Inflation and Interest Rate Trends](visualizations/inflation_interest_rate_trends.png)

### Federal Funds Rate Relative to Inflation

![Rate and Inflation Comparison](visualizations/rate_inflation_comparison.png)

## Research Limitations

- The October 2025 CPI observation is unavailable, affecting year-over-year inflation calculations for October 2025 and October 2026.
- Annual averages are calculated using matched, valid monthly observations.
- The 2025 annual results contain incomplete monthly data.
- The 2026 results represent a partial calendar year through October.
- The difference between observed inflation and the nominal federal funds rate does not directly measure the expected real interest rate.
- The analysis identifies historical relationships but does not establish causality.

## Conclusion

The results demonstrate that the effective federal funds rate was below observed year-over-year inflation during 60% of valid monthly observations between January 2000 and October 2026. Historical trends also illustrate substantial changes in inflation and interest rates across different economic periods.

This project demonstrates the practical application of economic analysis, SQL programming, data validation, statistical aggregation, and data visualization to publicly available macroeconomic data.

## Author

Adrian Penalo

M.S. in Economics | B.A. in Economics | A.A.S. in Computer Science

Independent Economic and Data Analysis Portfolio Project
