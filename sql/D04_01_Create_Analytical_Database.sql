USE master;
GO

IF DB_ID('FoodPriceHealthAnalytics') IS NULL
BEGIN
    CREATE DATABASE FoodPriceHealthAnalytics;
END;
GO

USE FoodPriceHealthAnalytics;
GO

IF SCHEMA_ID('staging') IS NULL
    EXEC('CREATE SCHEMA staging');
GO

IF SCHEMA_ID('analytics') IS NULL
    EXEC('CREATE SCHEMA analytics');
GO

IF SCHEMA_ID('reporting') IS NULL
    EXEC('CREATE SCHEMA reporting');
GO

SELECT 
    @@SERVERNAME AS Server_Name,
    DB_NAME() AS Database_Name,
    GETDATE() AS Created_On;
GO