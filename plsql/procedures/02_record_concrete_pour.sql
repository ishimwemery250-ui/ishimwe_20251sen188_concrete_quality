-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE PROCEDURE record_concrete_pour (
    p_batch_id IN NUMBER,
    p_pour_date IN DATE,
    p_element IN VARCHAR2,
    p_location IN VARCHAR2,
    p_volume_m3 IN NUMBER,
    p_supervisor IN VARCHAR2,
    p_pour_id OUT NUMBER
) AUTHID CURRENT_USER AS
    v_batch_volume NUMBER;
    v_used NUMBER;
BEGIN
    IF p_volume_m3 <= 0 THEN
        RAISE_APPLICATION_ERROR(-20021, 'Pour volume must be greater than zero.');
    END IF;
    BEGIN
        SELECT volume_m3 INTO v_batch_volume FROM concrete_batches WHERE batch_id = p_batch_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN RAISE_APPLICATION_ERROR(-20022, 'Unknown concrete batch.');
    END;
    SELECT NVL(SUM(volume_used_m3),0) INTO v_used FROM pour_records WHERE batch_id = p_batch_id;
    IF v_used + p_volume_m3 > v_batch_volume THEN
        RAISE_APPLICATION_ERROR(-20023, 'Pour volume exceeds the delivered batch volume.');
    END IF;
    SELECT NVL(MAX(pour_id),500)+1 INTO p_pour_id FROM pour_records;
    INSERT INTO pour_records
        (pour_id,batch_id,pour_date,structural_element,location_reference,volume_used_m3,supervisor_name)
    VALUES
        (p_pour_id,p_batch_id,p_pour_date,p_element,p_location,p_volume_m3,p_supervisor);
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20029, 'Unable to record concrete pour: ' || SQLERRM);
END;
/
