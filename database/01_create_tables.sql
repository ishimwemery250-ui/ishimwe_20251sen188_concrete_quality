-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE TABLE construction_sites (
    site_id NUMBER(10),
    site_code VARCHAR2(30) CONSTRAINT nn_site_code NOT NULL,
    site_name VARCHAR2(150) CONSTRAINT nn_site_name NOT NULL,
    district VARCHAR2(100) CONSTRAINT nn_site_district NOT NULL,
    project_type VARCHAR2(50) CONSTRAINT nn_site_type NOT NULL,
    CONSTRAINT pk_construction_sites PRIMARY KEY (site_id),
    CONSTRAINT uq_construction_sites_code UNIQUE (site_code)
) TABLESPACE concrete_data;

CREATE TABLE suppliers (
    supplier_id NUMBER(10),
    supplier_name VARCHAR2(150) CONSTRAINT nn_supplier_name NOT NULL,
    contact_phone VARCHAR2(30) CONSTRAINT nn_supplier_phone NOT NULL,
    district VARCHAR2(100) CONSTRAINT nn_supplier_district NOT NULL,
    status VARCHAR2(20) DEFAULT 'ACTIVE' CONSTRAINT nn_supplier_status NOT NULL,
    CONSTRAINT pk_suppliers PRIMARY KEY (supplier_id),
    CONSTRAINT uq_suppliers_name UNIQUE (supplier_name),
    CONSTRAINT ck_suppliers_status CHECK (status IN ('ACTIVE','INACTIVE'))
) TABLESPACE concrete_data;

CREATE TABLE concrete_grades (
    grade_id NUMBER(10),
    grade_code VARCHAR2(20) CONSTRAINT nn_grade_code NOT NULL,
    minimum_28_day_strength_mpa NUMBER(6,2) CONSTRAINT nn_grade_strength NOT NULL,
    description VARCHAR2(200),
    CONSTRAINT pk_concrete_grades PRIMARY KEY (grade_id),
    CONSTRAINT uq_concrete_grades_code UNIQUE (grade_code),
    CONSTRAINT ck_concrete_grades_strength CHECK (minimum_28_day_strength_mpa > 0)
) TABLESPACE concrete_data;

CREATE TABLE concrete_batches (
    batch_id NUMBER(10),
    batch_code VARCHAR2(30) CONSTRAINT nn_batch_code NOT NULL,
    site_id NUMBER(10) CONSTRAINT nn_batch_site NOT NULL,
    supplier_id NUMBER(10) CONSTRAINT nn_batch_supplier NOT NULL,
    grade_id NUMBER(10) CONSTRAINT nn_batch_grade NOT NULL,
    batch_date DATE DEFAULT SYSDATE CONSTRAINT nn_batch_date NOT NULL,
    volume_m3 NUMBER(8,2) CONSTRAINT nn_batch_volume NOT NULL,
    truck_registration VARCHAR2(30) CONSTRAINT nn_batch_truck NOT NULL,
    batch_status VARCHAR2(20) DEFAULT 'PENDING' CONSTRAINT nn_batch_status NOT NULL,
    CONSTRAINT pk_concrete_batches PRIMARY KEY (batch_id),
    CONSTRAINT uq_concrete_batches_code UNIQUE (batch_code),
    CONSTRAINT fk_batch_site FOREIGN KEY (site_id) REFERENCES construction_sites(site_id),
    CONSTRAINT fk_batch_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id),
    CONSTRAINT fk_batch_grade FOREIGN KEY (grade_id) REFERENCES concrete_grades(grade_id),
    CONSTRAINT ck_concrete_batches_volume CHECK (volume_m3 > 0),
    CONSTRAINT ck_concrete_batches_status CHECK (batch_status IN ('PENDING','DELIVERED','REJECTED','POURED'))
) TABLESPACE concrete_data;

CREATE TABLE pour_records (
    pour_id NUMBER(10),
    batch_id NUMBER(10) CONSTRAINT nn_pour_batch NOT NULL,
    pour_date DATE CONSTRAINT nn_pour_date NOT NULL,
    structural_element VARCHAR2(100) CONSTRAINT nn_pour_element NOT NULL,
    location_reference VARCHAR2(100),
    volume_used_m3 NUMBER(8,2) CONSTRAINT nn_pour_volume NOT NULL,
    supervisor_name VARCHAR2(150) CONSTRAINT nn_pour_supervisor NOT NULL,
    CONSTRAINT pk_pour_records PRIMARY KEY (pour_id),
    CONSTRAINT fk_pour_batch FOREIGN KEY (batch_id)
        REFERENCES concrete_batches(batch_id) ON DELETE CASCADE,
    CONSTRAINT ck_pour_records_volume CHECK (volume_used_m3 > 0)
) TABLESPACE concrete_data;

CREATE TABLE concrete_tests (
    test_id NUMBER(10),
    batch_id NUMBER(10) CONSTRAINT nn_test_batch NOT NULL,
    test_type VARCHAR2(100) CONSTRAINT nn_test_type NOT NULL,
    test_date DATE CONSTRAINT nn_test_date NOT NULL,
    test_age_days NUMBER(3) CONSTRAINT nn_test_age NOT NULL,
    measured_strength_mpa NUMBER(6,2) CONSTRAINT nn_test_strength NOT NULL,
    test_status VARCHAR2(20) DEFAULT 'RECORDED' CONSTRAINT nn_test_status NOT NULL,
    lab_reference VARCHAR2(50) CONSTRAINT nn_test_lab_ref NOT NULL,
    CONSTRAINT pk_concrete_tests PRIMARY KEY (test_id),
    CONSTRAINT uq_concrete_tests_lab UNIQUE (lab_reference),
    CONSTRAINT fk_test_batch FOREIGN KEY (batch_id)
        REFERENCES concrete_batches(batch_id) ON DELETE CASCADE,
    CONSTRAINT ck_concrete_tests_age CHECK (test_age_days > 0),
    CONSTRAINT ck_concrete_tests_strength CHECK (measured_strength_mpa >= 0),
    CONSTRAINT ck_concrete_tests_status CHECK (test_status IN ('RECORDED','VERIFIED','INVALID'))
) TABLESPACE concrete_data;

CREATE TABLE quality_inspections (
    inspection_id NUMBER(10),
    batch_id NUMBER(10) CONSTRAINT nn_inspection_batch NOT NULL,
    inspection_date DATE CONSTRAINT nn_inspection_date NOT NULL,
    inspection_stage VARCHAR2(50) CONSTRAINT nn_inspection_stage NOT NULL,
    inspection_result VARCHAR2(20) CONSTRAINT nn_inspection_result NOT NULL,
    inspector_name VARCHAR2(150) CONSTRAINT nn_inspector_name NOT NULL,
    remarks VARCHAR2(500),
    CONSTRAINT pk_quality_inspections PRIMARY KEY (inspection_id),
    CONSTRAINT fk_inspection_batch FOREIGN KEY (batch_id)
        REFERENCES concrete_batches(batch_id) ON DELETE CASCADE,
    CONSTRAINT ck_quality_inspections_result CHECK (inspection_result IN ('PASS','FAIL','REVIEW'))
) TABLESPACE concrete_data;

CREATE TABLE nonconformity_actions (
    action_id NUMBER(10),
    batch_id NUMBER(10) CONSTRAINT nn_action_batch NOT NULL,
    raised_date DATE CONSTRAINT nn_action_raised NOT NULL,
    issue_category VARCHAR2(150) CONSTRAINT nn_action_category NOT NULL,
    severity VARCHAR2(20) CONSTRAINT nn_action_severity NOT NULL,
    corrective_action VARCHAR2(500) CONSTRAINT nn_action_text NOT NULL,
    action_status VARCHAR2(20) DEFAULT 'OPEN' CONSTRAINT nn_action_status NOT NULL,
    closed_date DATE,
    CONSTRAINT pk_nonconformity_actions PRIMARY KEY (action_id),
    CONSTRAINT fk_action_batch FOREIGN KEY (batch_id)
        REFERENCES concrete_batches(batch_id) ON DELETE CASCADE,
    CONSTRAINT ck_action_severity CHECK (severity IN ('LOW','MEDIUM','HIGH','CRITICAL')),
    CONSTRAINT ck_action_status CHECK (action_status IN ('OPEN','IN_PROGRESS','CLOSED','CANCELLED')),
    CONSTRAINT ck_action_closed CHECK (closed_date IS NULL OR closed_date >= raised_date)
) TABLESPACE concrete_data;

CREATE TABLE holidays (
    holiday_id NUMBER(10),
    holiday_date DATE CONSTRAINT nn_holiday_date NOT NULL,
    holiday_name VARCHAR2(100) CONSTRAINT nn_holiday_name NOT NULL,
    CONSTRAINT pk_holidays PRIMARY KEY (holiday_id),
    CONSTRAINT uq_holidays_date UNIQUE (holiday_date)
) TABLESPACE concrete_data;

CREATE TABLE audit_log (
    audit_id NUMBER GENERATED ALWAYS AS IDENTITY,
    audit_user VARCHAR2(128) CONSTRAINT nn_audit_user NOT NULL,
    audit_date TIMESTAMP DEFAULT SYSTIMESTAMP CONSTRAINT nn_audit_date NOT NULL,
    table_name VARCHAR2(128) CONSTRAINT nn_audit_table NOT NULL,
    operation VARCHAR2(10) CONSTRAINT nn_audit_operation NOT NULL,
    result VARCHAR2(10) CONSTRAINT nn_audit_result NOT NULL,
    message VARCHAR2(1000),
    CONSTRAINT pk_audit_log PRIMARY KEY (audit_id),
    CONSTRAINT ck_audit_operation CHECK (operation IN ('INSERT','UPDATE','DELETE')),
    CONSTRAINT ck_audit_result CHECK (result IN ('ALLOWED','DENIED'))
) TABLESPACE concrete_data;
