USE SedaNorthwindDW;
GO
MERGE dw.dim_customer AS t
USING (SELECT CustomerID,CompanyName,City,Region,Country,ContactName FROM stg.customers WHERE CustomerID IS NOT NULL) AS s
ON t.customer_id=s.CustomerID
WHEN MATCHED THEN UPDATE SET company_name=s.CompanyName,city=s.City,region=s.Region,country=s.Country,contact_name=s.ContactName
WHEN NOT MATCHED THEN INSERT(customer_id,company_name,city,region,country,contact_name)
VALUES(s.CustomerID,s.CompanyName,s.City,s.Region,s.Country,s.ContactName);
GO
MERGE dw.dim_product AS t
USING (SELECT p.ProductID,p.ProductName,c.CategoryName,s.CompanyName AS SupplierName,p.Discontinued
       FROM stg.products p LEFT JOIN stg.categories c ON p.CategoryID=c.CategoryID
       LEFT JOIN stg.suppliers s ON p.SupplierID=s.SupplierID WHERE p.ProductID IS NOT NULL) AS x
ON t.product_id=x.ProductID
WHEN MATCHED THEN UPDATE SET product_name=x.ProductName,category_name=x.CategoryName,supplier_name=x.SupplierName,
 discontinued=CASE WHEN x.Discontinued IN ('1','True','true') THEN 1 ELSE 0 END
WHEN NOT MATCHED THEN INSERT(product_id,product_name,category_name,supplier_name,discontinued)
VALUES(x.ProductID,x.ProductName,x.CategoryName,x.SupplierName,CASE WHEN x.Discontinued IN ('1','True','true') THEN 1 ELSE 0 END);
GO
MERGE dw.dim_employee AS t
USING (SELECT EmployeeID,FirstName,LastName,Title,Country FROM stg.employees WHERE EmployeeID IS NOT NULL) AS s
ON t.employee_id=s.EmployeeID
WHEN MATCHED THEN UPDATE SET first_name=s.FirstName,last_name=s.LastName,title=s.Title,country=s.Country
WHEN NOT MATCHED THEN INSERT(employee_id,first_name,last_name,title,country)
VALUES(s.EmployeeID,s.FirstName,s.LastName,s.Title,s.Country);
GO
MERGE dw.dim_shipper AS t
USING (SELECT ShipperID,CompanyName FROM stg.shippers WHERE ShipperID IS NOT NULL) AS s
ON t.shipper_id=s.ShipperID
WHEN MATCHED THEN UPDATE SET shipper_name=s.CompanyName
WHEN NOT MATCHED THEN INSERT(shipper_id,shipper_name) VALUES(s.ShipperID,s.CompanyName);
GO
