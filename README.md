# Rwanda Construction Concrete Quality, Pour-Batch Traceability and Test Compliance System

**Student:** Ishimwe Emery  
**Student ID:** 20251SEN188  
**Group:** Wednesday Group C  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Suggested repository name:** `ishimwe_20251sen188_concrete_quality`

## Project purpose
A database-driven prototype for recording concrete suppliers, construction sites, delivered batches, pour records, strength-test results, inspections and corrective actions. It supports traceability from delivery through quality verification.

## Proposed Oracle/PLSQL capabilities
- Relational data model with primary and foreign keys.
- Procedures to register batches, record pours, enter laboratory tests and open corrective actions.
- Functions to calculate test compliance against the specified concrete grade.
- Triggers to validate quantities and record audit events.
- Packages to group batch, test and quality-control operations.
- Cursor and bulk-processing reports for batch compliance and supplier performance.
- Optional Oracle APEX dashboard for batch status, failed tests and open actions.

## Data notice
All CSV rows supplied here are **synthetic demonstration data** created for this prototype. They are not official Rwanda construction records, laboratory results, supplier information or national statistics.

## Suggested import order
1. `construction_sites.csv`
2. `suppliers.csv`
3. `concrete_grades.csv`
4. `concrete_batches.csv`
5. `pour_records.csv`
6. `concrete_tests.csv`
7. `quality_inspections.csv`
8. `nonconformity_actions.csv`

## Getting started
1. Create an Oracle schema for the project.
2. Run the scripts in `database/01_schema/` in dependency order.
3. Import the CSV files using the order above.
4. Implement and compile procedures, functions, packages and triggers.
5. Run tests in `database/08_tests/`.
6. Capture genuine SQL Developer/APEX screenshots in `screenshots/`.

The files are a project starter package, not a completed or deployed production system. Validate the topic with the instructor and adapt the scope to the official marking guide.
