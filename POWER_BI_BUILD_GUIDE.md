# Power BI build guide

Connect Power BI Desktop to SQL Server database `SedaNorthwindDW`, schema `dw`.

## Model relationships (single direction, 1-to-many)
- `dim_customer[customer_key]` -> `fact_sales[customer_key]`
- `dim_product[product_key]` -> `fact_sales[product_key]`
- `dim_employee[employee_key]` -> `fact_sales[employee_key]`
- `dim_shipper[shipper_key]` -> `fact_sales[shipper_key]`
- `dim_date[date_key]` -> `fact_sales[order_date_key]`

## Suggested report pages
1. Executive Summary: Net Sales, Orders, Units Sold, Average Order Value, sales trend.
2. Product Performance: category/product sales, quantity, discount impact.
3. Customer & Geography: country/city sales, customer ranking.
4. Operations: employee performance, shipper performance, order trends.

## Interactions
Add slicers for date, country, category and employee; drillthrough from product/customer; report-page tooltip; field parameter to switch sales/quantity/orders; dynamic title; conditional formatting to highlight outliers.

## Power Query M UDF
Create a blank query named `fxCleanText`:
```powerquery
(value as nullable text) as nullable text =>
    if value = null then null else Text.Trim(Text.Clean(value))
```
Use it in a custom column to normalize descriptive text.

## DAX UDF (user-defined function)
In a recent Power BI Desktop version supporting DAX user-defined functions, create:
```dax
FUNCTION SafeDivide = (numerator: scalar, denominator: scalar) =>
    DIVIDE(numerator, denominator)
```
If DAX UDF authoring is not enabled in your Desktop version, use the equivalent measure pattern `DIVIDE([Net Sales], [Units Sold])` and document the version limitation.

## Save deliverables
Save the report as `reports/northwind_executive_dashboard.pbix`, then use File > Save as > Power BI project (`.pbip`) in the same folder. Commit both the `.pbix` and generated `.pbip` folder.
