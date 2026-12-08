-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE TRIGGER tr_concrete_batches_compound
FOR INSERT OR UPDATE OR DELETE ON concrete_batches
COMPOUND TRIGGER
    v_restricted VARCHAR2(3);
BEFORE STATEMENT IS
BEGIN
    v_restricted := is_restricted_day(SYSDATE);
END BEFORE STATEMENT;
BEFORE EACH ROW IS
BEGIN
    IF v_restricted = 'YES' THEN
        write_audit_attempt('CONCRETE_BATCHES',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE' ELSE 'DELETE' END,
            'DENIED','Database rule blocks weekdays and holiday changes.');
        RAISE_APPLICATION_ERROR(-20301,
            'Action denied: concrete batches cannot be changed on weekdays or holidays.');
    END IF;
END BEFORE EACH ROW;
AFTER STATEMENT IS
BEGIN
    write_audit_attempt('CONCRETE_BATCHES',
        CASE WHEN INSERTING THEN 'INSERT'
             WHEN UPDATING THEN 'UPDATE' ELSE 'DELETE' END,
        'ALLOWED','Compound trigger allowed action.');
END AFTER STATEMENT;
END tr_concrete_batches_compound;
/

CREATE OR REPLACE TRIGGER tr_pour_records_validate
BEFORE INSERT OR UPDATE OR DELETE ON pour_records
FOR EACH ROW
DECLARE
    v_restricted VARCHAR2(3);
    v_delivered NUMBER;
    v_used NUMBER;
BEGIN
    v_restricted := is_restricted_day(SYSDATE);
    IF v_restricted = 'YES' THEN
        write_audit_attempt('POUR_RECORDS',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE' ELSE 'DELETE' END,
            'DENIED','Database rule blocks weekdays and holiday changes.');
        RAISE_APPLICATION_ERROR(-20311,
            'Action denied: pour records cannot be changed on weekdays or holidays.');
    END IF;

    IF INSERTING OR UPDATING THEN
        IF :NEW.volume_used_m3 <= 0 THEN
            RAISE_APPLICATION_ERROR(-20312, 'Pour volume must be greater than zero.');
        END IF;
        SELECT volume_m3 INTO v_delivered
          FROM concrete_batches WHERE batch_id = :NEW.batch_id;
        SELECT NVL(SUM(volume_used_m3),0) INTO v_used
          FROM pour_records WHERE batch_id = :NEW.batch_id;
        IF UPDATING THEN
            v_used := v_used - NVL(:OLD.volume_used_m3,0);
        END IF;
        IF v_used + :NEW.volume_used_m3 > v_delivered THEN
            RAISE_APPLICATION_ERROR(-20313, 'Pour volume exceeds the delivered batch volume.');
        END IF;
    END IF;

    write_audit_attempt('POUR_RECORDS',
        CASE WHEN INSERTING THEN 'INSERT'
             WHEN UPDATING THEN 'UPDATE' ELSE 'DELETE' END,
        'ALLOWED','Simple trigger allowed action.');
END;
/

CREATE OR REPLACE TRIGGER tr_concrete_tests_validate
BEFORE INSERT OR UPDATE OR DELETE ON concrete_tests
FOR EACH ROW
DECLARE
    v_restricted VARCHAR2(3);
BEGIN
    v_restricted := is_restricted_day(SYSDATE);
    IF v_restricted = 'YES' THEN
        write_audit_attempt('CONCRETE_TESTS',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE' ELSE 'DELETE' END,
            'DENIED','Database rule blocks weekdays and holiday changes.');
        RAISE_APPLICATION_ERROR(-20321,
            'Action denied: test records cannot be changed on weekdays or holidays.');
    END IF;
    IF (INSERTING OR UPDATING) AND :NEW.measured_strength_mpa < 0 THEN
        RAISE_APPLICATION_ERROR(-20322, 'Measured strength cannot be negative.');
    END IF;
    write_audit_attempt('CONCRETE_TESTS',
        CASE WHEN INSERTING THEN 'INSERT'
             WHEN UPDATING THEN 'UPDATE' ELSE 'DELETE' END,
        'ALLOWED','Simple trigger allowed action.');
END;
/
