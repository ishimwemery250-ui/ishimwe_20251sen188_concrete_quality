-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Batch traceability with batch, site, supplier and grade information.
SELECT * FROM vw_batch_traceability
ORDER BY batch_id;

-- Supplier test compliance ranked by pass rate.
SELECT supplier_name, batch_count, test_count, passing_tests,
       pass_rate_pct,
       RANK() OVER (ORDER BY pass_rate_pct DESC NULLS LAST) AS pass_rank
FROM vw_supplier_compliance;

-- Strength tests compared with the previous test for the same batch.
SELECT batch_id, test_date, measured_strength_mpa,
       LAG(measured_strength_mpa) OVER (
           PARTITION BY batch_id ORDER BY test_date
       ) AS previous_strength,
       measured_strength_mpa - LAG(measured_strength_mpa) OVER (
           PARTITION BY batch_id ORDER BY test_date
       ) AS strength_change
FROM concrete_tests
ORDER BY batch_id, test_date;

-- Remaining volume for each batch.
SELECT b.batch_id, b.batch_code,
       remaining_batch_volume(b.batch_id) AS remaining_m3
FROM concrete_batches b
ORDER BY b.batch_id;

-- Open corrective actions ordered by severity.
SELECT * FROM vw_open_actions
ORDER BY CASE severity
    WHEN 'CRITICAL' THEN 1
    WHEN 'HIGH' THEN 2
    WHEN 'MEDIUM' THEN 3
    ELSE 4
END, raised_date;
