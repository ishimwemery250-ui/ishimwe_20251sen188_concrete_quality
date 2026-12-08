-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE PACKAGE concrete_quality_pkg AS
    PROCEDURE bulk_mark_failed_tests;
    PROCEDURE supplier_summary(p_supplier_id IN NUMBER);
    FUNCTION batch_compliance(p_batch_id IN NUMBER) RETURN VARCHAR2;
END concrete_quality_pkg;
/

CREATE OR REPLACE PACKAGE BODY concrete_quality_pkg AS
    CURSOR c_failed_tests IS
        SELECT t.test_id, b.batch_id, g.minimum_28_day_strength_mpa, t.measured_strength_mpa
          FROM concrete_tests t
          JOIN concrete_batches b ON b.batch_id = t.batch_id
          JOIN concrete_grades g ON g.grade_id = b.grade_id
         WHERE t.test_status = 'RECORDED';

    PROCEDURE bulk_mark_failed_tests AS
        TYPE failed_rec IS RECORD (
            test_id NUMBER,
            batch_id NUMBER,
            minimum_strength NUMBER,
            measured_strength NUMBER
        );
        TYPE failed_tab IS TABLE OF failed_rec;
        l_failed failed_tab;
    BEGIN
        OPEN c_failed_tests;
        FETCH c_failed_tests BULK COLLECT INTO l_failed;
        CLOSE c_failed_tests;

        FOR i IN 1..l_failed.COUNT LOOP
            IF l_failed(i).measured_strength < l_failed(i).minimum_strength THEN
                UPDATE concrete_tests
                   SET test_status = 'INVALID'
                 WHERE test_id = l_failed(i).test_id;
            ELSE
                UPDATE concrete_tests
                   SET test_status = 'VERIFIED'
                 WHERE test_id = l_failed(i).test_id;
            END IF;
        END LOOP;
    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20201, 'Bulk test verification failed: ' || SQLERRM);
    END bulk_mark_failed_tests;

    PROCEDURE supplier_summary(p_supplier_id IN NUMBER) AS
        v_name suppliers.supplier_name%TYPE;
        v_count NUMBER;
    BEGIN
        SELECT supplier_name INTO v_name FROM suppliers WHERE supplier_id = p_supplier_id;
        SELECT COUNT(*) INTO v_count FROM concrete_batches WHERE supplier_id = p_supplier_id;
        DBMS_OUTPUT.PUT_LINE(v_name || ': ' || v_count || ' batches');
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20211, 'Unknown supplier.');
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20219, 'Unable to summarize supplier: ' || SQLERRM);
    END supplier_summary;

    FUNCTION batch_compliance(p_batch_id IN NUMBER) RETURN VARCHAR2 AS
        v_passes NUMBER := 0;
        v_fails NUMBER := 0;
    BEGIN
        SELECT SUM(CASE WHEN t.measured_strength_mpa >= g.minimum_28_day_strength_mpa THEN 1 ELSE 0 END),
               SUM(CASE WHEN t.measured_strength_mpa < g.minimum_28_day_strength_mpa THEN 1 ELSE 0 END)
          INTO v_passes, v_fails
          FROM concrete_tests t
          JOIN concrete_batches b ON b.batch_id = t.batch_id
          JOIN concrete_grades g ON g.grade_id = b.grade_id
         WHERE t.batch_id = p_batch_id;
        IF v_fails > 0 THEN RETURN 'FAIL';
        ELSIF v_passes > 0 THEN RETURN 'PASS';
        ELSE RETURN 'NO_TEST';
        END IF;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 'NO_TEST';
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20221, 'Unable to evaluate batch compliance: ' || SQLERRM);
    END batch_compliance;
END concrete_quality_pkg;
/
