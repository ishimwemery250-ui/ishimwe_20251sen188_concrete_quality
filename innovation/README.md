# Streamlit Innovation

## Purpose
Interactive quality dashboard for concrete batch traceability, supplier compliance, failed tests and open corrective actions.

## Tool
- Python 3.12
- Streamlit 1.68.0
- python-oracledb 26.2.0
- PDB: `C188_EMERY_CONCRETE_DB`

## Local setup
From the project root:

```powershell
python -m pip install -r innovation\requirements.txt
```

Set the password through an environment variable:

```powershell
$env:ORACLE_PASSWORD="<database-password>"
streamlit run innovation\app.py
```

Alternatively, create `.streamlit/secrets.toml` from the project root:

```toml
[oracle]
username = "emery_admin"
password = "<database-password>"
host = "localhost"
port = 1521
service_name = "C188_EMERY_CONCRETE_DB"
```

Do not commit `.streamlit/secrets.toml` or passwords.

## Features
- Batch, failure, open-action and pour KPIs
- Searchable batch traceability report
- Supplier compliance report and pass-rate chart
- Batch registration, pour recording and strength-test entry forms
- Parameterized Oracle procedure calls

## Security
The app reads dashboard views and calls `REGISTER_CONCRETE_BATCH`, `RECORD_CONCRETE_POUR` and `ADD_STRENGTH_TEST`. Application writes do not execute direct `INSERT` statements. Database procedures, triggers and the audit log remain the enforcement boundary.
