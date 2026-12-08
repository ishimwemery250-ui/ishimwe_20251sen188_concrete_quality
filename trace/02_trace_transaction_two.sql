-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Procedure-heavy transaction for SQL Trace.
ALTER SESSION SET NLS_DATE_FORMAT = 'YYYY-MM-DD';

DECLARE
    v_test_id NUMBER;
BEGIN
    add_strength_test(
        p_batch_id => 1006,
        p_test_type => 'Trace strength test',
        p_test_date => SYSDATE,
        p_test_age => 28,
        p_strength => 30,
        p_lab_reference => 'TRACE-' || TO_CHAR(SYSTIMESTAMP, 'YYYYMMDDHH24MISSFF3'),
        p_test_id => v_test_id
    );
    COMMIT;
END;
/

SELECT test_id, batch_id, test_status, lab_reference
FROM concrete_tests
WHERE lab_reference LIKE 'TRACE-%'
ORDER BY test_id DESC;
