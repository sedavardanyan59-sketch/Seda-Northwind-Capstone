USE SedaNorthwindDW;
GO
IF OBJECT_ID('dw.dim_customer','U') IS NULL
CREATE TABLE dw.dim_customer(
 customer_key int IDENTITY(1,1) PRIMARY KEY,
 customer_id nvarchar(20) NOT NULL UNIQUE,
 company_name nvarchar(100), city nvarchar(100), region nvarchar(100),
 country nvarchar(100), contact_name nvarchar(100)
);
GO
IF OBJECT_ID('dw.dim_product','U') IS NULL
CREATE TABLE dw.dim_product(
 product_key int IDENTITY(1,1) PRIMARY KEY,
 product_id nvarchar(20) NOT NULL UNIQUE,
 product_name nvarchar(100), category_name nvarchar(100),
 supplier_name nvarchar(100), discontinued bit
);
GO
IF OBJECT_ID('dw.dim_employee','U') IS NULL
CREATE TABLE dw.dim_employee(
 employee_key int IDENTITY(1,1) PRIMARY KEY,
 employee_id nvarchar(20) NOT NULL UNIQUE,
 first_name nvarchar(100), last_name nvarchar(100), title nvarchar(100),
 country nvarchar(100)
);
GO
IF OBJECT_ID('dw.dim_shipper','U') IS NULL
CREATE TABLE dw.dim_shipper(
 shipper_key int IDENTITY(1,1) PRIMARY KEY,
 shipper_id nvarchar(20) NOT NULL UNIQUE,
 shipper_name nvarchar(100)
);
GO
IF OBJECT_ID('dw.dim_date','U') IS NULL
CREATE TABLE dw.dim_date(
 date_key int NOT NULL PRIMARY KEY,
 full_date date NOT NULL UNIQUE,
 [year] smallint NOT NULL, quarter_no tinyint NOT NULL,
 month_no tinyint NOT NULL, month_name nvarchar(20) NOT NULL,
 week_no tinyint NOT NULL, day_no tinyint NOT NULL,
 day_name nvarchar(20) NOT NULL, is_weekend bit NOT NULL
);
GO
IF OBJECT_ID('dw.fact_sales','U') IS NULL
CREATE TABLE dw.fact_sales(
 sales_key bigint IDENTITY(1,1) PRIMARY KEY,
 order_id nvarchar(20) NOT NULL, product_key int NOT NULL,
 customer_key int NOT NULL, employee_key int NULL, shipper_key int NULL,
 order_date_key int NULL, quantity int NULL, unit_price decimal(18,2) NULL,
 discount decimal(9,4) NULL, gross_sales decimal(18,2) NULL,
 net_sales decimal(18,2) NULL,
 CONSTRAINT UQ_fact_sales_order_product UNIQUE(order_id, product_key),
 CONSTRAINT FK_fact_customer FOREIGN KEY(customer_key) REFERENCES dw.dim_customer(customer_key),
 CONSTRAINT FK_fact_product FOREIGN KEY(product_key) REFERENCES dw.dim_product(product_key)
);
GO
;WITH d AS (
 SELECT CAST('1990-01-01' AS date) AS dt
 UNION ALL SELECT DATEADD(day,1,dt) FROM d WHERE dt < '9999-12-31'
)
INSERT INTO dw.dim_date(date_key,full_date,[year],quarter_no,month_no,month_name,week_no,day_no,day_name,is_weekend)
SELECT CONVERT(int,CONVERT(char(8),dt,112)),dt,YEAR(dt),DATEPART(quarter,dt),MONTH(dt),
 DATENAME(month,dt),DATEPART(iso_week,dt),DATEPART(day,dt),DATENAME(weekday,dt),
 CASE WHEN DATEPART(weekday,dt) IN (1,7) THEN 1 ELSE 0 END
FROM d
OPTION (MAXRECURSION 0);
GO
