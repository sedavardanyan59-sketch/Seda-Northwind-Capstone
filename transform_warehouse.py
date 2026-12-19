from pathlib import Path
from sqlalchemy import text
from .db_connector import get_engine

def run_sql_file(path):
    # SQL files use GO batch separators; execute each batch separately.
    sql = Path(path).read_text(encoding="utf-8")
    batches = [b.strip() for b in sql.split("\nGO") if b.strip()]
    engine = get_engine()
    with engine.begin() as conn:
        for batch in batches:
            conn.exec_driver_sql(batch)

def transform():
    run_sql_file("sql/04_upsert_dimensions.sql")
    run_sql_file("sql/05_upsert_fact_sales.sql")
