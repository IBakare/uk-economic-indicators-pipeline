-- Run in SSMS. GO is an SSMS batch separator, not part of SQL itself.
CREATE OR ALTER VIEW dbo.vw_indicators_monthly AS
SELECT
    o.obs_date,
    d.month_label,
    s.series_id,
    s.name  AS series_name,
    s.unit,
    o.value
FROM dbo.fact_observation o
JOIN dbo.dim_series s ON s.series_id = o.series_id
JOIN dbo.dim_date  d ON d.date_key  = o.obs_date;
GO

CREATE OR ALTER VIEW dbo.vw_inflation_vs_unemployment AS
SELECT
    obs_date,
    MAX(CASE WHEN series_id = 'D7G7' THEN value END) AS cpi_annual_rate,
    MAX(CASE WHEN series_id = 'MGSX' THEN value END) AS unemployment_rate
FROM dbo.fact_observation
GROUP BY obs_date;
GO
