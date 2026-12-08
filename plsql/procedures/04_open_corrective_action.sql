-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE PROCEDURE open_corrective_action (
    p_batch_id IN NUMBER,
    p_issue_category IN VARCHAR2,
    p_severity IN VARCHAR2,
    p_corrective_action IN VARCHAR2,
    p_action_id OUT NUMBER
) AUTHID CURRENT_USER AS
    v_count NUMBER;
BEGIN
    IF p_severity NOT IN ('LOW','MEDIUM','HIGH','CRITICAL') THEN
        RAISE_APPLICATION_ERROR(-20041, 'Severity must be LOW, MEDIUM, HIGH or CRITICAL.');
    END IF;
    SELECT COUNT(*) INTO v_count FROM concrete_batches WHERE batch_id = p_batch_id;
    IF v_count = 0 THEN RAISE_APPLICATION_ERROR(-20042, 'Unknown concrete batch.');
    END IF;
    SELECT NVL(MAX(action_id),8000)+1 INTO p_action_id FROM nonconformity_actions;
    INSERT INTO nonconformity_actions
        (action_id,batch_id,raised_date,issue_category,severity,corrective_action,action_status,closed_date)
    VALUES
        (p_action_id,p_batch_id,SYSDATE,p_issue_category,p_severity,p_corrective_action,'OPEN',NULL);
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20049, 'Unable to open corrective action: ' || SQLERRM);
END;
/
