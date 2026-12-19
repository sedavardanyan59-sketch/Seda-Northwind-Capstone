# Final submission checklist

This repository is a runnable project scaffold, not a verified final submission yet.

## Must complete on your machine
- [ ] Download the instructor-approved 11 Northwind CSVs into `data/raw/`.
- [ ] Confirm source filenames and exact column headers; update staging DDL if they differ.
- [ ] Configure `.env` for your SQL Server and install ODBC Driver 18.
- [ ] Run database/schema and table creation scripts.
- [ ] Run the Python pipeline and resolve any source-specific schema/type issues.
- [ ] Validate row counts, foreign keys, duplicate business keys and repeat-run idempotency.
- [ ] Run the notebook and replace interpretation placeholders with actual statistical results.
- [ ] Build the report in Power BI Desktop, add required DAX calculated tables/columns/measures, M UDF and supported DAX UDF, and save `.pbix` and `.pbip`.
- [ ] Test the complete workflow from a clean database.
- [ ] Add instructor `Arman-Asryan` as collaborator and send the Slack confirmation yourself.

## Known caveats to validate
- The exact 11 source CSV filenames and headers vary between Northwind distributions.
- A complete daily date dimension through 9999-12-31 is very large and may exceed practical SQL Server limits/time. Confirm the instructor expects literal daily rows through that endpoint before executing.
- SQL Server `MERGE` should be tested under the target SQL Server version and concurrency conditions.
- Power BI Desktop files cannot be authored or validated in this environment.
