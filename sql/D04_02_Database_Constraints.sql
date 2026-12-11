USE FoodPriceHealthAnalytics;
GO

ALTER TABLE analytics.DimCountry
    ALTER COLUMN Country_Code NVARCHAR(3) NOT NULL;
GO

ALTER TABLE analytics.DimYear
    ALTER COLUMN Year INT NOT NULL;
GO

ALTER TABLE analytics.DimCountry
    ADD CONSTRAINT PK_DimCountry
    PRIMARY KEY (Country_Code);
GO

ALTER TABLE analytics.DimYear
    ADD CONSTRAINT PK_DimYear
    PRIMARY KEY (Year);
GO

ALTER TABLE analytics.FactCountryAnnual
        ALTER COLUMN Country_Code NVARCHAR(3) NOT NULL;
GO

ALTER TABLE analytics.FactCountryAnnual
        ALTER COLUMN Year INT NOT NULL;
GO

ALTER TABLE analytics.FactCountryAnnual
        ADD CONSTRAINT FK_FactCountryAnnual_Country
        FOREIGN KEY (Country_Code)
        REFERENCES analytics.DimCountry(Country_Code);
GO

ALTER TABLE analytics.FactCountryAnnual
        ADD CONSTRAINT FK_FactCountryAnnual_Year
        FOREIGN KEY (Year)
        REFERENCES analytics.DimYear(Year);
GO

ALTER TABLE analytics.FactMonthlyInflation
        ALTER COLUMN Country_Code NVARCHAR(3) NOT NULL;
GO

ALTER TABLE analytics.FactMonthlyInflation
        ALTER COLUMN Year INT NOT NULL;
GO

ALTER TABLE analytics.FactMonthlyInflation
        ADD CONSTRAINT FK_FactMonthlyInflation_Country
        FOREIGN KEY (Country_Code)
        REFERENCES analytics.DimCountry(Country_Code);
GO

ALTER TABLE analytics.FactMonthlyInflation
        ADD CONSTRAINT FK_FactMonthlyInflation_Year
        FOREIGN KEY (Year)
        REFERENCES analytics.DimYear(Year);
GO

ALTER TABLE analytics.FactMarketFoodPrices
        ALTER COLUMN Country_Code NVARCHAR(3) NOT NULL;
GO

ALTER TABLE analytics.FactMarketFoodPrices
        ALTER COLUMN Year INT NOT NULL;
GO

ALTER TABLE analytics.FactMarketFoodPrices
        ADD CONSTRAINT FK_FactMarketFoodPrices_Country
        FOREIGN KEY (Country_Code)
        REFERENCES analytics.DimCountry(Country_Code);
GO

ALTER TABLE analytics.FactMarketFoodPrices
        ADD CONSTRAINT FK_FactMarketFoodPrices_Year
        FOREIGN KEY (Year)
        REFERENCES analytics.DimYear(Year);
GO

ALTER TABLE analytics.FactCountryAnnual
    ADD CONSTRAINT PK_FactCountryAnnual
    PRIMARY KEY (Country_Code, Year);
GO

ALTER TABLE analytics.FactMonthlyInflation
    ALTER COLUMN Month INT NOT NULL;
GO

ALTER TABLE analytics.FactMonthlyInflation
    ADD CONSTRAINT PK_FactMonthlyInflation
    PRIMARY KEY (Country_Code, Year, Month);
GO

ALTER TABLE analytics.FactMarketFoodPrices
    ALTER COLUMN Market_Record_ID BIGINT NOT NULL;
GO

ALTER TABLE analytics.FactMarketFoodPrices
    ADD CONSTRAINT PK_FactMarketFoodPrices
    PRIMARY KEY (Market_Record_ID);
GO

CREATE INDEX IX_Market_Country_Year_Month
    ON analytics.FactMarketFoodPrices
    (Country_Code, Year, Month);
GO
