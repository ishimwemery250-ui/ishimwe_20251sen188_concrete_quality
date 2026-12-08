-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE FUNCTION is_test_passing (
    p_test_id IN NUMBER
) RETURN VARCHAR2 AUTHID CURRENT_USER AS
    v_strength NUMBER;
    v_minimum NUMBER;
BEGIN
    SELECT t.measured_strength_mpa, g.minimum_28_day_strength_mpa
      INTO v_strength, v_minimum
      FROM concrete_tests t
      JOIN concrete_batches b ON b.batch_id = t.batch_id
      JOIN concrete_grades g ON g.grade_id = b.grade_id
     WHERE t.test_id = p_test_id;
    RETURN CASE WHEN v_strength >= v_minimum THEN 'PASS' ELSE 'FAIL' END;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20101, 'Unknown strength test.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20109, 'Unable to evaluate test compliance: ' || SQLERRM);
END;
/
