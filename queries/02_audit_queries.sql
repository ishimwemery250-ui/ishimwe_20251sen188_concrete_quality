-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Recent allowed and denied audit events.
SELECT audit_id, audit_user, audit_date, table_name,
       operation, result, message
FROM audit_log
ORDER BY audit_date DESC, audit_id DESC;

-- Summary of denied operations by table.
SELECT table_name, operation, COUNT(*) AS denied_count
FROM audit_log
WHERE result = 'DENIED'
GROUP BY table_name, operation
ORDER BY denied_count DESC;

-- Denied operations by user.
SELECT audit_user, COUNT(*) AS denied_count
FROM audit_log
WHERE result = 'DENIED'
GROUP BY audit_user
ORDER BY denied_count DESC;

-- Audit activity by day.
SELECT TRUNC(audit_date) AS audit_day,
       COUNT(*) AS event_count,
       SUM(CASE WHEN result = 'ALLOWED' THEN 1 ELSE 0 END) AS allowed_count,
       SUM(CASE WHEN result = 'DENIED' THEN 1 ELSE 0 END) AS denied_count
FROM audit_log
GROUP BY TRUNC(audit_date)
ORDER BY audit_day DESC;
