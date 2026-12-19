from pathlib import Path
import pandas as pd
from sqlalchemy import text
from .db_connector import get_engine

TABLE_FILES = {
    "orders": "raw_orders.csv",
    "order_details": "raw_order_details.csv",
    "products": "raw_products.csv",
    "customers": "raw_customers.csv",
    "categories": "raw_categories.csv",
    "suppliers": "raw_suppliers.csv",
    "shippers": "raw_shippers.csv",
    "employees": "raw_employees.csv",
    "employee_territories": "raw_employee_territories.csv",
    "territories": "raw_territories.csv",
    "region": "raw_region.csv",
}

def load_staging(raw_dir="data/raw"):
    engine = get_engine()
    raw_dir = Path(raw_dir)
    with engine.begin() as conn:
        for table, filename in TABLE_FILES.items():
            path = raw_dir / filename
            if not path.exists():
                raise FileNotFoundError(f"Missing source file: {path}")
            df = pd.read_csv(path, dtype=str, keep_default_na=False)
            # Replace staging table contents on each run: deterministic full refresh.
            conn.execute(text(f"TRUNCATE TABLE stg.[{table}]"))
            if not df.empty:
                df.to_sql(table, conn, schema="stg", if_exists="append",
                          index=False, chunksize=1000, method=None)
            print(f"Loaded stg.{table}: {len(df):,} rows")
