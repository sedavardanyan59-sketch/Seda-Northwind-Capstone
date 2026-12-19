# Seda | Northwind Enterprise Analytics Pipeline

An end-to-end analytics capstone built around the Northwind Traders dataset.

## Architecture
`Northwind CSVs -> Python ETL -> SQL Server stg -> SQL Server dw (Star Schema) -> Statistical analysis -> Power BI`

## Requirements
- Python 3.10+
- SQL Server (local, Express, or managed instance)
- ODBC Driver 18 for SQL Server
- Power BI Desktop (Windows) for the `.pbix` / `.pbip` deliverables

## Quick start
1. Download the 11 Northwind CSV files and place them in `data/raw/`. See `data/raw/README.md` for expected filenames and column notes.
2. Copy `.env.example` to `.env` and set SQL Server connection details.
3. Install packages:
   ```bash
   pip install -r requirements.txt
   ```
4. Create database and schemas:
   ```bash
   sqlcmd -S localhost -E -i sql/01_create_db_and_schemas.sql
   ```
5. Create staging and warehouse tables:
   ```bash
   sqlcmd -S localhost -d SedaNorthwindDW -E -i sql/02_create_staging.sql
   sqlcmd -S localhost -d SedaNorthwindDW -E -i sql/03_create_warehouse.sql
   ```
6. Run the pipeline:
   ```bash
   python run_pipeline.py
   ```
7. Open `notebooks/statistical_analysis.ipynb` in Jupyter and run the analysis.
8. In Power BI Desktop, connect to `SedaNorthwindDW`, use the `dw` schema, and follow `reports/POWER_BI_BUILD_GUIDE.md`.

## Important implementation notes
- Staging tables preserve source column names and raw values as text to avoid changing source values during ingestion.
- Warehouse loads use deterministic business keys and SQL Server `MERGE` statements, making repeated runs idempotent.
- The date dimension is generated from 1990-01-01 through 9999-12-31. Generating all dates is a large operation; run the DDL on a suitable SQL Server instance and allow sufficient time/storage.
- Statistical results are data-dependent. The notebook computes results from the loaded warehouse; do not claim significance until the notebook has been run.
- Power BI `.pbix` and `.pbip` are native Power BI Desktop artifacts and must be created/saved in Power BI Desktop. This repository includes the build guide, theme JSON, model design, and DAX definitions; it does not pretend to contain a fabricated PBIX binary.

## Repository contents
- `data/raw/`: place the source CSVs here
- `sql/`: database, staging, star-schema, and idempotent load scripts
- `src/`: Python connection, ingestion, and orchestration code
- `notebooks/`: reproducible statistical analysis
- `reports/`: Power BI build guide, theme, and DAX measures

## Data source
Use the public Northwind Traders CSV dataset referenced by your course instructor. Verify that the 11 downloaded files match the expected table names before running ETL.
