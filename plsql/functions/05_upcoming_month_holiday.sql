-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE FUNCTION is_upcoming_month_holiday (
    p_date IN DATE DEFAULT SYSDATE
) RETURN VARCHAR2 AUTHID CURRENT_USER AS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
      FROM holidays
     WHERE holiday_date BETWEEN TRUNC(p_date,'MM')
                            AND ADD_MONTHS(TRUNC(p_date,'MM'),1)-1;
    RETURN CASE WHEN v_count > 0 THEN 'YES' ELSE 'NO' END;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20141, 'Unable to evaluate upcoming-month holidays: ' || SQLERRM);
END;
/
