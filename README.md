# Rwanda Construction Concrete Quality, Pour-Batch Traceability and Test Compliance System

**Student:** Ishimwe Emery  
**Student ID:** 20251SEN188  
**Group:** Wednesday Group C  
**Course:** INSY 8311 – Database Development with PL/SQL  
**PDB:** `C188_EMERY_CONCRETE_DB`

## Problem statement
Construction projects need reliable traceability from concrete delivery and pouring through laboratory testing and corrective actions. This database records batches, grades, suppliers, pours, tests, inspections and nonconformities in one controlled Oracle model.

## Objectives
- Main objective: provide an auditable concrete-quality and batch-traceability database.
- Record every concrete batch and the receiving construction site.
- Match test results with the concrete grade's minimum 28-day strength.
- Prevent pours exceeding delivered batch quantities.
- Record allowed and denied data changes.
- Provide views and analytics for quality and supplier decisions.

## Phase I – Business Process Modeling
The selected process is concrete delivery through pour, testing and corrective action. Modeling tool: **draw.io**. The approved public diagram link must be added after the user publishes the manually created diagram in draw.io. Supporting explanation: [business_process_explanation.md](docs/business_process/business_process_explanation.md).

## Data source
The supplied CSV files are synthetic demonstration data and are not official Rwanda records. Dataset card: [dataset_card.md](data/dataset_card.md). Raw source copies are preserved unchanged in [data/raw/](data/raw/). Import order: construction_sites, suppliers, concrete_grades, concrete_batches, pour_records, concrete_tests, quality_inspections, nonconformity_actions.

## Database design
- 3NF design: [normalization.md](docs/design/normalization.md)
- Data dictionary: [data_dictionary.md](docs/design/data_dictionary.md)
- Core tables: 8 domain tables plus HOLIDAYS and AUDIT_LOG.
- Constraints: primary, foreign, unique, not-null, check and default.
- Referential rules: cascade for batch-child evidence; NO ACTION for sites, suppliers and grades.

## How to run
1. Connect to Oracle as a CDB privileged account and run `database/setup/01_create_pdb.sql`.
2. Open `C188_EMERY_CONCRETE_DB`.
3. Run `database/setup/02_create_user.sql`, then `03_tablespaces.sql`, `04_archive_log.sql` and `05_verify.sql`.
4. Connect as `EMERY_ADMIN`.
5. Run `database/01_create_tables.sql`, `02_indexes.sql` and `03_views.sql`.
6. Run `database/01_load_sample_data.sql`, `02_holidays.sql` and `03_staging.sql`.
7. Run procedure, function and package scripts in numeric order from `plsql/procedures/`, `plsql/functions/` and `plsql/packages/`.
8. Run the scripts in `plsql/triggers/`.
9. Run `tests/01_validation.sql`, `tests/02_rule_tests.sql`, and the window-function report in `plsql/analytics/01_analytics.sql`.

## PL/SQL and security
Procedures register batches, record pours, add tests and open corrective actions. Functions calculate compliance, remaining volume, grade lookup and restricted-day status. The `CONCRETE_QUALITY_PKG` package contains bulk test verification and a private explicit cursor. Compound and simple triggers enforce quantity rules and weekday/holiday restrictions. Every protected attempt is written to `AUDIT_LOG` through an autonomous transaction. Bind variables and fixed SQL in procedures/functions prevent dynamic-SQL injection; table privileges can be granted or revoked for additional access control.

## Innovation
The innovation is a live Streamlit quality dashboard connected to `C188_EMERY_CONCRETE_DB`. It shows batch traceability, supplier compliance, quality KPIs and open operational forms. Writes call the existing PL/SQL procedures, while triggers and the audit log remain the database enforcement boundary. Setup and run instructions are in [innovation/](innovation/).

## Data pipeline
Raw CSV → quality review and 3NF design → PDB and tablespaces → staging/cleaning and parent-first loading → procedures/functions/window analytics → restricted triggers/audit log → Streamlit dashboard → quality reports and decisions.

## Challenges and future work
- The supplied data is small and synthetic, so it cannot demonstrate at least 500 real records or official Rwanda compliance.
- Future work should replace it with licensed real data and confirm applicable RSB/ACI/ASTM requirements with a qualified instructor or laboratory.
- Future improvements include dashboard authentication, email alerts, scheduled overdue-action checks and a supplier risk score.

## Repository folders
The repository includes setup scripts, DDL, sample data, procedures, functions, packages, analytics, triggers, tests, documentation and presentation folders in the phase structure.

## References
- American Concrete Institute. (n.d.). *Concrete resources*. https://www.concrete.org/
- ASTM International. (n.d.). *Standards and testing*. https://www.astm.org/
- Oracle. (n.d.). *Oracle Database documentation*. https://docs.oracle.com/en/database/
- Rwanda Standards Board. (n.d.). *Standards and regulatory resources*. https://www.rsb.gov.rw/
