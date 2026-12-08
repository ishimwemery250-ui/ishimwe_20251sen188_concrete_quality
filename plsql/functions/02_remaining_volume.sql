-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE FUNCTION remaining_batch_volume (
    p_batch_id IN NUMBER
) RETURN NUMBER AUTHID CURRENT_USER AS
    v_delivered NUMBER;
    v_used NUMBER;
BEGIN
    SELECT volume_m3 INTO v_delivered FROM concrete_batches WHERE batch_id = p_batch_id;
    SELECT NVL(SUM(volume_used_m3),0) INTO v_used FROM pour_records WHERE batch_id = p_batch_id;
    RETURN GREATEST(v_delivered - v_used, 0);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20111, 'Unknown concrete batch.');
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20119, 'Unable to calculate remaining volume: ' || SQLERRM);
END;
/
