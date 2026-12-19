USE SedaNorthwindDW;
GO
WITH source_rows AS (
 SELECT CAST(o.OrderID AS nvarchar(20)) order_id,
        p.product_key,c.customer_key,e.employee_key,sh.shipper_key,
        TRY_CONVERT(date,o.OrderDate) order_date,
        TRY_CONVERT(int,od.Quantity) quantity,
        TRY_CONVERT(decimal(18,2),od.UnitPrice) unit_price,
        TRY_CONVERT(decimal(9,4),od.Discount) discount
 FROM stg.orders o
 JOIN stg.order_details od ON o.OrderID=od.OrderID
 JOIN dw.dim_product p ON p.product_id=od.ProductID
 JOIN dw.dim_customer c ON c.customer_id=o.CustomerID
 LEFT JOIN dw.dim_employee e ON e.employee_id=o.EmployeeID
 LEFT JOIN dw.dim_shipper sh ON sh.shipper_id=o.ShipVia
)
MERGE dw.fact_sales AS t
USING (
 SELECT order_id,product_key,customer_key,employee_key,shipper_key,
        CASE WHEN order_date IS NULL THEN NULL ELSE CONVERT(int,CONVERT(char(8),order_date,112)) END order_date_key,
        quantity,unit_price,discount,
        CAST(quantity*unit_price AS decimal(18,2)) gross_sales,
        CAST(quantity*unit_price*(1-ISNULL(discount,0)) AS decimal(18,2)) net_sales
 FROM source_rows
) AS s
ON t.order_id=s.order_id AND t.product_key=s.product_key
WHEN MATCHED THEN UPDATE SET customer_key=s.customer_key,employee_key=s.employee_key,shipper_key=s.shipper_key,
 order_date_key=s.order_date_key,quantity=s.quantity,unit_price=s.unit_price,discount=s.discount,
 gross_sales=s.gross_sales,net_sales=s.net_sales
WHEN NOT MATCHED THEN INSERT(order_id,product_key,customer_key,employee_key,shipper_key,order_date_key,quantity,unit_price,discount,gross_sales,net_sales)
VALUES(s.order_id,s.product_key,s.customer_key,s.employee_key,s.shipper_key,s.order_date_key,s.quantity,s.unit_price,s.discount,s.gross_sales,s.net_sales);
GO
