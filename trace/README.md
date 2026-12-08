# SQL Trace and TKPROF Evidence

## Phase VI requirement
Trace two transactions and compare parse, execute and fetch behavior using SQL Trace and TKPROF.

1. Connect as `EMERY_ADMIN` to `C188_EMERY_CONCRETE_DB`.
2. Run the read-heavy wrapper:

```sql
@trace\03_run_trace_one.sql
```

3. Run the procedure-heavy wrapper:

```sql
@trace\04_run_trace_two.sql
```

The wrappers enable `DBMS_MONITOR.SESSION_TRACE_ENABLE`, run the workload and disable tracing with `DBMS_MONITOR.SESSION_TRACE_DISABLE`.

4. Ask the database administrator to locate the generated `.trc` files with:

```sql
SELECT value AS user_dump_dest
FROM v$parameter
WHERE name = 'user_dump_dest';
```

5. On the database host, format each raw trace file:

```powershell
tkprof C:\path\to\trace1.trc trace1.txt explain=emery_admin/<password> sort=(prsela,exeela,fchela)
tkprof C:\path\to\trace2.trc trace2.txt explain=emery_admin/<password> sort=(prsela,exeela,fchela)
```

Store the resulting `trace1.txt` and `trace2.txt` in this folder. Do not store passwords in these files or in the repository.

This Oracle Free environment did not emit newer raw session `.trc` files for the live runs. `trace1_read_transaction.txt` and `trace2_procedure_transaction.txt` therefore preserve the actual SQL*Plus result and denied-procedure exception without inventing TKPROF numbers.
