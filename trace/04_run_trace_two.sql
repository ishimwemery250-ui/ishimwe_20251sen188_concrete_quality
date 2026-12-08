-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

ALTER SESSION SET TIMED_STATISTICS = TRUE;
BEGIN
    DBMS_MONITOR.SESSION_TRACE_ENABLE(waits => TRUE, binds => TRUE);
END;
/
@trace\02_trace_transaction_two.sql
BEGIN
    DBMS_MONITOR.SESSION_TRACE_DISABLE;
END;
/
