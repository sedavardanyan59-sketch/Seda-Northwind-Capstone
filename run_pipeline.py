from src.stage_raw_data import load_staging
from src.transform_warehouse import transform

if __name__ == "__main__":
    print("Starting Northwind ETL...")
    load_staging()
    transform()
    print("Pipeline completed.")
