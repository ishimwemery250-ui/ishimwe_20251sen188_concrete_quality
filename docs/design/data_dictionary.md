# Data Dictionary

| Table | Column | Oracle type | Null | Constraint | Purpose |
|---|---|---|---|---|---|
| CONSTRUCTION_SITES | site_id | NUMBER(10) | No | PK | Surrogate site identifier |
| CONSTRUCTION_SITES | site_code | VARCHAR2(30) | No | UQ | Public construction-site code |
| CONSTRUCTION_SITES | site_name | VARCHAR2(150) | No | NOT NULL | Site name |
| CONSTRUCTION_SITES | district | VARCHAR2(100) | No | NOT NULL | Rwanda district |
| CONSTRUCTION_SITES | project_type | VARCHAR2(50) | No | NOT NULL | Project category |
| SUPPLIERS | supplier_id | NUMBER(10) | No | PK | Surrogate supplier identifier |
| SUPPLIERS | supplier_name | VARCHAR2(150) | No | UQ | Supplier name |
| SUPPLIERS | contact_phone | VARCHAR2(30) | No | NOT NULL, unique function index | Supplier contact |
| SUPPLIERS | district | VARCHAR2(100) | No | NOT NULL | Supplier district |
| SUPPLIERS | status | VARCHAR2(20) | No | CHECK | ACTIVE or INACTIVE |
| CONCRETE_GRADES | grade_id | NUMBER(10) | No | PK | Surrogate grade identifier |
| CONCRETE_GRADES | grade_code | VARCHAR2(20) | No | UQ | Grade code such as C25 |
| CONCRETE_GRADES | minimum_28_day_strength_mpa | NUMBER(6,2) | No | CHECK > 0 | Required 28-day strength |
| CONCRETE_BATCHES | batch_id | NUMBER(10) | No | PK | Surrogate batch identifier |
| CONCRETE_BATCHES | batch_code | VARCHAR2(30) | No | UQ | Traceable batch code |
| CONCRETE_BATCHES | site_id | NUMBER(10) | No | FK | Destination construction site |
| CONCRETE_BATCHES | supplier_id | NUMBER(10) | No | FK | Concrete supplier |
| CONCRETE_BATCHES | grade_id | NUMBER(10) | No | FK | Required grade |
| CONCRETE_BATCHES | volume_m3 | NUMBER(8,2) | No | CHECK > 0 | Delivered concrete volume |
| CONCRETE_BATCHES | batch_status | VARCHAR2(20) | No | CHECK | PENDING, DELIVERED, REJECTED or POURED |
| POUR_RECORDS | pour_id | NUMBER(10) | No | PK | Surrogate pour identifier |
| POUR_RECORDS | batch_id | NUMBER(10) | No | FK CASCADE | Source batch |
| POUR_RECORDS | volume_used_m3 | NUMBER(8,2) | No | CHECK > 0 | Volume used in this pour |
| CONCRETE_TESTS | test_id | NUMBER(10) | No | PK | Surrogate test identifier |
| CONCRETE_TESTS | batch_id | NUMBER(10) | No | FK CASCADE | Tested batch |
| CONCRETE_TESTS | measured_strength_mpa | NUMBER(6,2) | No | CHECK >= 0 | Laboratory strength result |
| CONCRETE_TESTS | lab_reference | VARCHAR2(50) | No | UQ | Laboratory certificate/reference |
| QUALITY_INSPECTIONS | inspection_id | NUMBER(10) | No | PK | Surrogate inspection identifier |
| QUALITY_INSPECTIONS | batch_id | NUMBER(10) | No | FK CASCADE | Inspected batch |
| QUALITY_INSPECTIONS | inspection_result | VARCHAR2(20) | No | CHECK | PASS, FAIL or REVIEW |
| NONCONFORMITY_ACTIONS | action_id | NUMBER(10) | No | PK | Surrogate action identifier |
| NONCONFORMITY_ACTIONS | batch_id | NUMBER(10) | No | FK CASCADE | Affected batch |
| NONCONFORMITY_ACTIONS | severity | VARCHAR2(20) | No | CHECK | LOW, MEDIUM, HIGH or CRITICAL |
| NONCONFORMITY_ACTIONS | action_status | VARCHAR2(20) | No | CHECK | OPEN, IN_PROGRESS, CLOSED or CANCELLED |
| HOLIDAYS | holiday_id | NUMBER(10) | No | PK | Surrogate holiday identifier |
| HOLIDAYS | holiday_date | DATE | No | UQ | Restricted public holiday |
| AUDIT_LOG | audit_id | NUMBER | No | Identity PK | Audit event identifier |
| AUDIT_LOG | audit_user | VARCHAR2(128) | No | NOT NULL | Oracle session user |
| AUDIT_LOG | operation | VARCHAR2(10) | No | CHECK | INSERT, UPDATE or DELETE |
| AUDIT_LOG | result | VARCHAR2(10) | No | CHECK | ALLOWED or DENIED |

## Referential actions
| Foreign key | Rule | Child effect | Why |
|---|---|---|---|
| fk_pour_batch | ON DELETE CASCADE | Delete pours with their batch | A pour cannot exist without a batch |
| fk_test_batch | ON DELETE CASCADE | Delete tests with their batch | Test belongs wholly to batch |
| fk_inspection_batch | ON DELETE CASCADE | Delete inspections with their batch | Inspection belongs wholly to batch |
| fk_action_batch | ON DELETE CASCADE | Delete actions with their batch | Action is batch-specific |
| fk_batch_site | NO ACTION | Delete is rejected while child batches exist | Preserve site history |
| fk_batch_supplier | NO ACTION | Delete is rejected while child batches exist | Preserve supplier traceability |
| fk_batch_grade | NO ACTION | Delete is rejected while child batches exist | Preserve grade history |

Oracle does not support ON UPDATE CASCADE. Surrogate primary keys are not changed; if a key must change, application code should update within a transaction or replace the parent/child relationship explicitly.
