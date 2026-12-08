-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE OR REPLACE VIEW vw_batch_traceability AS
SELECT b.batch_id, b.batch_code, s.site_name, sp.supplier_name,
       g.grade_code, b.batch_date, b.volume_m3, b.batch_status
FROM concrete_batches b
JOIN construction_sites s ON s.site_id = b.site_id
JOIN suppliers sp ON sp.supplier_id = b.supplier_id
JOIN concrete_grades g ON g.grade_id = b.grade_id;

CREATE OR REPLACE VIEW vw_supplier_compliance AS
SELECT sp.supplier_id, sp.supplier_name,
       COUNT(DISTINCT b.batch_id) AS batch_count,
       COUNT(t.test_id) AS test_count,
       SUM(CASE WHEN t.measured_strength_mpa >= g.minimum_28_day_strength_mpa THEN 1 ELSE 0 END) AS passing_tests,
       ROUND(100 * AVG(CASE WHEN t.measured_strength_mpa >= g.minimum_28_day_strength_mpa THEN 1 ELSE 0 END), 2) AS pass_rate_pct
FROM suppliers sp
LEFT JOIN concrete_batches b ON b.supplier_id = sp.supplier_id
LEFT JOIN concrete_tests t ON t.batch_id = b.batch_id
LEFT JOIN concrete_grades g ON g.grade_id = b.grade_id
GROUP BY sp.supplier_id, sp.supplier_name;

CREATE OR REPLACE VIEW vw_open_actions AS
SELECT action_id, batch_id, raised_date, issue_category, severity, corrective_action, action_status
FROM nonconformity_actions
WHERE action_status IN ('OPEN','IN_PROGRESS')
WITH READ ONLY;
