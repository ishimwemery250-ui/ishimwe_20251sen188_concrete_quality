-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE FUNCTION is_restricted_day (
    p_date IN DATE DEFAULT SYSDATE
) RETURN VARCHAR2 AUTHID CURRENT_USER AS
    v_day VARCHAR2(3);
    v_holiday NUMBER;
BEGIN
    v_day := TO_CHAR(p_date,'DY','NLS_DATE_LANGUAGE=ENGLISH');
    SELECT COUNT(*) INTO v_holiday
      FROM holidays
     WHERE holiday_date = TRUNC(p_date);
    IF v_day IN ('MON','TUE','WED','THU','FRI') THEN
        RETURN 'YES';
    ELSIF v_holiday > 0 THEN
        RETURN 'YES';
    ELSE
        RETURN 'NO';
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20131, 'Unable to evaluate restricted day: ' || SQLERRM);
END;
/
