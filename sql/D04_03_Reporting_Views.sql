USE FoodPriceHealthAnalytics;
GO

CREATE OR ALTER VIEW reporting.vw_CountryAnnual
AS
SELECT
            f.*,
            c.Country,
            c.Is_Focus_Country,
            y.Study_Period
        FROM analytics.FactCountryAnnual f
        INNER JOIN analytics.DimCountry c
            ON f.Country_Code = c.Country_Code
        INNER JOIN analytics.DimYear y
            ON f.Year = y.Year;
GO

CREATE OR ALTER VIEW reporting.vw_PrimaryStudyPeriod
AS
SELECT *
        FROM reporting.vw_CountryAnnual
        WHERE Year BETWEEN 2020 AND 2024;
GO

CREATE OR ALTER VIEW reporting.vw_NigeriaAnnual
AS
SELECT *
        FROM reporting.vw_CountryAnnual
        WHERE Country_Code = 'NGA';
GO

CREATE OR ALTER VIEW reporting.vw_MonthlyInflation
AS
SELECT
            f.*,
            c.Country,
            c.Is_Focus_Country,
            y.Study_Period
        FROM analytics.FactMonthlyInflation f
        INNER JOIN analytics.DimCountry c
            ON f.Country_Code = c.Country_Code
        INNER JOIN analytics.DimYear y
            ON f.Year = y.Year;
GO

CREATE OR ALTER VIEW reporting.vw_LatestCountryComparison
AS
SELECT *
        FROM reporting.vw_CountryAnnual
        WHERE Year = (
            SELECT MAX(Year)
            FROM analytics.DimYear
        );
GO

CREATE OR ALTER VIEW reporting.vw_MarketFoodPrices
AS
SELECT *
        FROM analytics.FactMarketFoodPrices;
GO
