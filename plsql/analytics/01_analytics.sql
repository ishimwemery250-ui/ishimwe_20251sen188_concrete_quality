-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Ranking: find each supplier's batches by strength test count.
SELECT supplier_name, batch_count,
       RANK() OVER (ORDER BY batch_count DESC) AS supplier_rank
FROM (
    SELECT s.supplier_name, COUNT(DISTINCT b.batch_id) AS batch_count
    FROM suppliers s
    JOIN concrete_batches b ON b.supplier_id = s.supplier_id
    GROUP BY s.supplier_name
);

-- Running result: compare a batch test with the previous test for that batch.
SELECT batch_id, test_date, measured_strength_mpa,
       LAG(measured_strength_mpa) OVER (PARTITION BY batch_id ORDER BY test_date) AS previous_strength,
       measured_strength_mpa - LAG(measured_strength_mpa) OVER (PARTITION BY batch_id ORDER BY test_date) AS strength_change
FROM concrete_tests;

-- Running total: delivered concrete volume by month.
SELECT batch_date, volume_m3,
       SUM(volume_m3) OVER (ORDER BY batch_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_volume_m3
FROM concrete_batches;

-- Lead comparison: identify the next test date for each batch.
SELECT batch_id, test_date,
       LEAD(test_date) OVER (PARTITION BY batch_id ORDER BY test_date) AS next_test_date
FROM concrete_tests;

-- Ranked supplier pass-rate analysis.
SELECT * FROM (
    SELECT supplier_name, pass_rate_pct,
           ROW_NUMBER() OVER (ORDER BY pass_rate_pct DESC NULLS LAST) AS pass_rank
    FROM vw_supplier_compliance
);
