-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Normal and boundary calculations
SELECT batch_id, remaining_batch_volume(batch_id) AS remaining_m3,
       concrete_quality_pkg.batch_compliance(batch_id) AS compliance
FROM concrete_batches
ORDER BY batch_id;

SELECT test_id, is_test_passing(test_id) AS result
FROM concrete_tests
ORDER BY test_id;

-- Join, aggregation and subquery tests
SELECT s.supplier_name, COUNT(b.batch_id) AS batch_count
FROM suppliers s JOIN concrete_batches b ON b.supplier_id = s.supplier_id
GROUP BY s.supplier_name;

SELECT batch_id, batch_code
FROM concrete_batches
WHERE batch_id IN (
    SELECT batch_id FROM concrete_tests
    WHERE measured_strength_mpa < 25
);

-- Constraint rejection examples are intentionally run separately to inspect ORA messages:
-- INSERT INTO concrete_batches(batch_id,batch_code,...,volume_m3) VALUES (...,0,...);
-- INSERT INTO pour_records(...,volume_used_m3) VALUES (...,-1);

-- Orphan check
SELECT COUNT(*) AS orphan_pours
FROM pour_records p
WHERE NOT EXISTS (SELECT 1 FROM concrete_batches b WHERE b.batch_id = p.batch_id);

SELECT table_name, constraint_name, constraint_type, status, validated
FROM user_constraints
ORDER BY table_name, constraint_name;
