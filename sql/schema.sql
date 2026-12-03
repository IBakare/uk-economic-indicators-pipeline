IF OBJECT_ID('dbo.dim_series') IS NULL
CREATE TABLE dbo.dim_series (
    series_id  NVARCHAR(20)  NOT NULL PRIMARY KEY,
    name       NVARCHAR(200) NOT NULL,
    source     NVARCHAR(50)  NOT NULL,
    unit       NVARCHAR(20)  NULL,
    frequency  NVARCHAR(20)  NULL
);

IF OBJECT_ID('dbo.fact_observation') IS NULL
CREATE TABLE dbo.fact_observation (
    series_id  NVARCHAR(20)  NOT NULL REFERENCES dbo.dim_series (series_id),
    obs_date   DATE          NOT NULL,
    value      DECIMAL(18,4) NULL,
    loaded_at  DATETIME2     NOT NULL DEFAULT SYSUTCDATETIME(),
    CONSTRAINT PK_fact_observation PRIMARY KEY (series_id, obs_date)
);

IF OBJECT_ID('dbo.data_quality_log') IS NULL
CREATE TABLE dbo.data_quality_log (
    id         INT IDENTITY(1,1) PRIMARY KEY,
    run_at     DATETIME2     NOT NULL DEFAULT SYSUTCDATETIME(),
    series_id  NVARCHAR(20)  NULL,
    check_name NVARCHAR(100) NOT NULL,
    passed     BIT           NOT NULL,
    details    NVARCHAR(500) NULL
);

IF OBJECT_ID('dbo.dim_date') IS NULL
BEGIN
    CREATE TABLE dbo.dim_date (
        date_key    DATE         NOT NULL PRIMARY KEY,
        year        INT          NOT NULL,
        month       INT          NOT NULL,
        month_label NVARCHAR(10) NOT NULL
    );

    ;WITH months AS (
        SELECT CAST('2000-01-01' AS DATE) AS d
        UNION ALL
        SELECT DATEADD(MONTH, 1, d) FROM months WHERE d < '2035-12-01'
    )
    INSERT INTO dbo.dim_date (date_key, year, month, month_label)
    SELECT d, YEAR(d), MONTH(d), FORMAT(d, 'MMM yyyy')
    FROM months
    OPTION (MAXRECURSION 0);
END;
