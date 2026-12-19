USE SedaNorthwindDW;
GO
IF OBJECT_ID(N'stg.orders', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[orders] (
    [OrderID] nvarchar(max) NULL,
    [CustomerID] nvarchar(max) NULL,
    [EmployeeID] nvarchar(max) NULL,
    [OrderDate] nvarchar(max) NULL,
    [RequiredDate] nvarchar(max) NULL,
    [ShippedDate] nvarchar(max) NULL,
    [ShipVia] nvarchar(max) NULL,
    [Freight] nvarchar(max) NULL,
    [ShipName] nvarchar(max) NULL,
    [ShipAddress] nvarchar(max) NULL,
    [ShipCity] nvarchar(max) NULL,
    [ShipRegion] nvarchar(max) NULL,
    [ShipPostalCode] nvarchar(max) NULL,
    [ShipCountry] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.order_details', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[order_details] (
    [OrderID] nvarchar(max) NULL,
    [ProductID] nvarchar(max) NULL,
    [UnitPrice] nvarchar(max) NULL,
    [Quantity] nvarchar(max) NULL,
    [Discount] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.products', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[products] (
    [ProductID] nvarchar(max) NULL,
    [ProductName] nvarchar(max) NULL,
    [SupplierID] nvarchar(max) NULL,
    [CategoryID] nvarchar(max) NULL,
    [QuantityPerUnit] nvarchar(max) NULL,
    [UnitPrice] nvarchar(max) NULL,
    [UnitsInStock] nvarchar(max) NULL,
    [UnitsOnOrder] nvarchar(max) NULL,
    [ReorderLevel] nvarchar(max) NULL,
    [Discontinued] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.customers', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[customers] (
    [CustomerID] nvarchar(max) NULL,
    [CompanyName] nvarchar(max) NULL,
    [ContactName] nvarchar(max) NULL,
    [ContactTitle] nvarchar(max) NULL,
    [Address] nvarchar(max) NULL,
    [City] nvarchar(max) NULL,
    [Region] nvarchar(max) NULL,
    [PostalCode] nvarchar(max) NULL,
    [Country] nvarchar(max) NULL,
    [Phone] nvarchar(max) NULL,
    [Fax] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.categories', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[categories] (
    [CategoryID] nvarchar(max) NULL,
    [CategoryName] nvarchar(max) NULL,
    [Description] nvarchar(max) NULL,
    [Picture] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.suppliers', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[suppliers] (
    [SupplierID] nvarchar(max) NULL,
    [CompanyName] nvarchar(max) NULL,
    [ContactName] nvarchar(max) NULL,
    [ContactTitle] nvarchar(max) NULL,
    [Address] nvarchar(max) NULL,
    [City] nvarchar(max) NULL,
    [Region] nvarchar(max) NULL,
    [PostalCode] nvarchar(max) NULL,
    [Country] nvarchar(max) NULL,
    [Phone] nvarchar(max) NULL,
    [Fax] nvarchar(max) NULL,
    [HomePage] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.shippers', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[shippers] (
    [ShipperID] nvarchar(max) NULL,
    [CompanyName] nvarchar(max) NULL,
    [Phone] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.employees', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[employees] (
    [EmployeeID] nvarchar(max) NULL,
    [LastName] nvarchar(max) NULL,
    [FirstName] nvarchar(max) NULL,
    [Title] nvarchar(max) NULL,
    [TitleOfCourtesy] nvarchar(max) NULL,
    [BirthDate] nvarchar(max) NULL,
    [HireDate] nvarchar(max) NULL,
    [Address] nvarchar(max) NULL,
    [City] nvarchar(max) NULL,
    [Region] nvarchar(max) NULL,
    [PostalCode] nvarchar(max) NULL,
    [Country] nvarchar(max) NULL,
    [HomePhone] nvarchar(max) NULL,
    [Extension] nvarchar(max) NULL,
    [Photo] nvarchar(max) NULL,
    [Notes] nvarchar(max) NULL,
    [ReportsTo] nvarchar(max) NULL,
    [PhotoPath] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.employee_territories', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[employee_territories] (
    [EmployeeID] nvarchar(max) NULL,
    [TerritoryID] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.territories', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[territories] (
    [TerritoryID] nvarchar(max) NULL,
    [TerritoryDescription] nvarchar(max) NULL,
    [RegionID] nvarchar(max) NULL
    );
END;
GO
IF OBJECT_ID(N'stg.region', N'U') IS NULL
BEGIN
    CREATE TABLE stg.[region] (
    [RegionID] nvarchar(max) NULL,
    [RegionDescription] nvarchar(max) NULL
    );
END;
GO