IF DB_ID(N'SedaNorthwindDW') IS NULL
    CREATE DATABASE SedaNorthwindDW;
GO
USE SedaNorthwindDW;
GO
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'stg')
    EXEC('CREATE SCHEMA stg');
GO
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'dw')
    EXEC('CREATE SCHEMA dw');
GO
