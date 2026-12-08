-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE INDEX idx_batch_site ON concrete_batches(site_id) TABLESPACE concrete_idx;
CREATE INDEX idx_batch_supplier ON concrete_batches(supplier_id) TABLESPACE concrete_idx;
CREATE INDEX idx_batch_grade ON concrete_batches(grade_id) TABLESPACE concrete_idx;
CREATE INDEX idx_pour_batch ON pour_records(batch_id) TABLESPACE concrete_idx;
CREATE INDEX idx_test_batch ON concrete_tests(batch_id) TABLESPACE concrete_idx;
CREATE INDEX idx_inspection_batch ON quality_inspections(batch_id) TABLESPACE concrete_idx;
CREATE INDEX idx_action_batch ON nonconformity_actions(batch_id) TABLESPACE concrete_idx;
CREATE INDEX idx_batch_date_status ON concrete_batches(batch_date, batch_status) TABLESPACE concrete_idx;
CREATE UNIQUE INDEX uq_supplier_phone_lower ON suppliers(LOWER(contact_phone)) TABLESPACE concrete_idx;
