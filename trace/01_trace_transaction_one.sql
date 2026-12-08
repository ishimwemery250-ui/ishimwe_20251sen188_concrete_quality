-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Read-heavy transaction for SQL Trace.
ALTER SESSION SET NLS_DATE_FORMAT = 'YYYY-MM-DD';

SELECT * FROM vw_batch_traceability
WHERE batch_status IN ('PENDING', 'DELIVERED', 'POURED')
ORDER BY batch_id;

SELECT supplier_name, pass_rate_pct
FROM vw_supplier_compliance
ORDER BY pass_rate_pct DESC NULLS LAST;

SELECT batch_id, remaining_batch_volume(batch_id) AS remaining_m3
FROM concrete_batches
ORDER BY batch_id;
