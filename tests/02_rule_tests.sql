-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Normal weekend test: call the rule directly.
SELECT is_restricted_day(DATE '2026-12-12') AS weekend_result FROM dual;
SELECT is_restricted_day(DATE '2026-12-14') AS weekday_result FROM dual;
SELECT is_restricted_day(DATE '2026-12-25') AS holiday_result FROM dual;

-- Weekday insert will be denied by the compound trigger.
-- INSERT INTO concrete_batches
-- (batch_id,batch_code,site_id,supplier_id,grade_id,batch_date,volume_m3,truck_registration,batch_status)
-- VALUES (1099,'TEST-WEEKDAY',1,1,2,SYSDATE,1,'TEST-1','PENDING');

-- Audit evidence
SELECT audit_user, audit_date, table_name, operation, result, message
FROM audit_log
ORDER BY audit_date DESC;
