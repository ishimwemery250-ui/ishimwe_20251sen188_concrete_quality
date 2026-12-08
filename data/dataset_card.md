# Dataset Card

**Project:** Rwanda Construction Concrete Quality, Pour-Batch Traceability and Test Compliance
**Student:** Ishimwe Emery (20251SEN188)

## Source and licence
The supplied CSV files are synthetic demonstration data created for this prototype. They are not official Rwanda construction records or laboratory results. No external licence or official data source was supplied with the starter package.

## Format and scope
- Format: eight comma-separated CSV files
- Collected date: starter package, 2026
- Raw copies: `data/raw/`
- Personal information: none
- Total demonstration records: 41 (6 batches, 6 tests, 5 pours, 5 inspections, 2 actions, 4 sites, 3 suppliers, 4 grades)

## Data quality review
| CSV | Rows | Missing | Duplicate natural/business keys | Observed issue |
|---|---:|---:|---:|---|
| construction_sites.csv | 4 | 0 | 0 | Small synthetic sample |
| suppliers.csv | 3 | 0 | 0 | Synthetic contact details |
| concrete_grades.csv | 4 | 0 | 0 | Project-defined grades |
| concrete_batches.csv | 6 | 0 | 0 | Small synthetic sample |
| pour_records.csv | 5 | 0 | 0 | One record per pour |
| concrete_tests.csv | 6 | 0 | 0 | One record per test |
| quality_inspections.csv | 5 | 0 | 0 | One record per inspection |
| nonconformity_actions.csv | 2 | 2 closed dates | 0 | Closed date is intentionally null for open actions |

## Cleaning rules
- Trim text fields.
- Convert date fields from `YYYY-MM-DD` to Oracle `DATE`.
- Convert numeric fields to `NUMBER`.
- Check foreign-key identifiers before loading child tables.
- Preserve null closed dates for open or in-progress actions.
