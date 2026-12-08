-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE FUNCTION get_grade_code (
    p_batch_id IN NUMBER
) RETURN VARCHAR2 AUTHID CURRENT_USER AS
    v_code VARCHAR2(20);
BEGIN
    SELECT g.grade_code INTO v_code
      FROM concrete_batches b
      JOIN concrete_grades g ON g.grade_id = b.grade_id
     WHERE b.batch_id = p_batch_id;
    RETURN v_code;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20121, 'Unknown concrete batch or grade.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20129, 'Unable to look up concrete grade: ' || SQLERRM);
END;
/
