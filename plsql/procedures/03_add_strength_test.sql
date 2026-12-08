-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE PROCEDURE add_strength_test (
    p_batch_id IN NUMBER,
    p_test_type IN VARCHAR2,
    p_test_date IN DATE,
    p_test_age IN NUMBER,
    p_strength IN NUMBER,
    p_lab_reference IN VARCHAR2,
    p_test_id OUT NUMBER
) AUTHID CURRENT_USER AS
    v_count NUMBER;
BEGIN
    IF p_strength < 0 THEN RAISE_APPLICATION_ERROR(-20031, 'Measured strength cannot be negative.');
    END IF;
    IF p_test_age <= 0 THEN RAISE_APPLICATION_ERROR(-20032, 'Test age must be greater than zero.');
    END IF;
    SELECT COUNT(*) INTO v_count FROM concrete_batches WHERE batch_id = p_batch_id;
    IF v_count = 0 THEN RAISE_APPLICATION_ERROR(-20033, 'Unknown concrete batch.');
    END IF;
    SELECT NVL(MAX(test_id),9000)+1 INTO p_test_id FROM concrete_tests;
    INSERT INTO concrete_tests
        (test_id,batch_id,test_type,test_date,test_age_days,measured_strength_mpa,test_status,lab_reference)
    VALUES
        (p_test_id,p_batch_id,p_test_type,p_test_date,p_test_age,p_strength,'RECORDED',p_lab_reference);
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20034, 'The laboratory reference already exists.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20039, 'Unable to add strength test: ' || SQLERRM);
END;
/
