-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE PROCEDURE register_concrete_batch (
    p_batch_code IN VARCHAR2,
    p_site_id IN NUMBER,
    p_supplier_id IN NUMBER,
    p_grade_id IN NUMBER,
    p_batch_date IN DATE,
    p_volume_m3 IN NUMBER,
    p_truck_registration IN VARCHAR2,
    p_batch_id OUT NUMBER
) AUTHID CURRENT_USER AS
    v_count NUMBER;
BEGIN
    IF p_volume_m3 <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Batch volume must be greater than zero.');
    END IF;
    IF p_batch_code IS NULL OR TRIM(p_batch_code) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20002, 'Batch code is required.');
    END IF;
    SELECT COUNT(*) INTO v_count FROM construction_sites WHERE site_id = p_site_id;
    IF v_count = 0 THEN RAISE_APPLICATION_ERROR(-20003, 'Unknown construction site.'); END IF;
    SELECT COUNT(*) INTO v_count FROM suppliers WHERE supplier_id = p_supplier_id AND status = 'ACTIVE';
    IF v_count = 0 THEN RAISE_APPLICATION_ERROR(-20004, 'Unknown or inactive supplier.'); END IF;
    SELECT COUNT(*) INTO v_count FROM concrete_grades WHERE grade_id = p_grade_id;
    IF v_count = 0 THEN RAISE_APPLICATION_ERROR(-20005, 'Unknown concrete grade.'); END IF;

    SELECT NVL(MAX(batch_id),1000)+1 INTO p_batch_id FROM concrete_batches;
    INSERT INTO concrete_batches
        (batch_id,batch_code,site_id,supplier_id,grade_id,batch_date,volume_m3,truck_registration,batch_status)
    VALUES
        (p_batch_id,p_batch_code,p_site_id,p_supplier_id,p_grade_id,p_batch_date,p_volume_m3,p_truck_registration,'PENDING');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20010, 'A duplicate batch code or key already exists.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20019, 'Unable to register concrete batch: ' || SQLERRM);
END;
/
