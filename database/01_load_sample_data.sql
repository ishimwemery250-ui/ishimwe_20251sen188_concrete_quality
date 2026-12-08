-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

INSERT INTO construction_sites VALUES (1,'SITE-KGL-001','Nyamirambo Residential Block','Nyarugenge','Residential');
INSERT INTO construction_sites VALUES (2,'SITE-KGL-002','Kicukiro Office Extension','Kicukiro','Commercial');
INSERT INTO construction_sites VALUES (3,'SITE-MUS-001','Musanze Community Hall','Musanze','Public facility');
INSERT INTO construction_sites VALUES (4,'SITE-HUY-001','Huye Student Housing','Huye','Residential');

INSERT INTO suppliers VALUES (1,'BuildMix Kigali','0788000101','Gasabo','ACTIVE');
INSERT INTO suppliers VALUES (2,'Prime Concrete Services','0788000102','Kicukiro','ACTIVE');
INSERT INTO suppliers VALUES (3,'Highland ReadyMix','0788000103','Musanze','ACTIVE');

INSERT INTO concrete_grades VALUES (1,'C20',20,'General reinforced concrete applications');
INSERT INTO concrete_grades VALUES (2,'C25',25,'Common structural concrete');
INSERT INTO concrete_grades VALUES (3,'C30',30,'Higher-strength structural concrete');
INSERT INTO concrete_grades VALUES (4,'C35',35,'High-strength structural concrete');

INSERT INTO concrete_batches VALUES (1001,'BCH-2026-001',1,1,2,DATE '2026-10-05',8.5,'RAA 123A','DELIVERED');
INSERT INTO concrete_batches VALUES (1002,'BCH-2026-002',1,2,2,DATE '2026-10-06',6.0,'RAA 456B','DELIVERED');
INSERT INTO concrete_batches VALUES (1003,'BCH-2026-003',2,1,3,DATE '2026-10-08',12.0,'RAB 111C','DELIVERED');
INSERT INTO concrete_batches VALUES (1004,'BCH-2026-004',3,3,1,DATE '2026-10-10',5.5,'RAC 222D','DELIVERED');
INSERT INTO concrete_batches VALUES (1005,'BCH-2026-005',4,2,3,DATE '2026-10-12',9.0,'RAD 333E','DELIVERED');
INSERT INTO concrete_batches VALUES (1006,'BCH-2026-006',2,1,3,DATE '2026-10-14',7.0,'RAA 789F','PENDING');

INSERT INTO pour_records VALUES (501,1001,DATE '2026-10-05','Foundation','Grid A1-A4',8.2,'Jean N.');
INSERT INTO pour_records VALUES (502,1002,DATE '2026-10-06','Ground floor slab','Block A',5.8,'Alice M.');
INSERT INTO pour_records VALUES (503,1003,DATE '2026-10-08','Columns','Level 1',11.5,'Peter K.');
INSERT INTO pour_records VALUES (504,1004,DATE '2026-10-10','Walkway slab','North wing',5.2,'Diane U.');
INSERT INTO pour_records VALUES (505,1005,DATE '2026-10-12','Beams','Level 2',8.7,'Eric B.');

INSERT INTO concrete_tests VALUES (9001,1001,'Compressive strength',DATE '2026-10-12',7,18.4,'RECORDED','LAB-001');
INSERT INTO concrete_tests VALUES (9002,1001,'Compressive strength',DATE '2026-11-02',28,27.1,'RECORDED','LAB-002');
INSERT INTO concrete_tests VALUES (9003,1002,'Compressive strength',DATE '2026-11-03',28,23.8,'RECORDED','LAB-003');
INSERT INTO concrete_tests VALUES (9004,1003,'Compressive strength',DATE '2026-11-05',28,31.6,'RECORDED','LAB-004');
INSERT INTO concrete_tests VALUES (9005,1004,'Compressive strength',DATE '2026-11-07',28,19.2,'RECORDED','LAB-005');
INSERT INTO concrete_tests VALUES (9006,1005,'Compressive strength',DATE '2026-11-09',28,29.7,'RECORDED','LAB-006');

INSERT INTO quality_inspections VALUES (7001,1001,DATE '2026-10-05','Delivery','PASS','Aline K.','Delivery ticket and slump check recorded');
INSERT INTO quality_inspections VALUES (7002,1002,DATE '2026-10-06','Delivery','PASS','Aline K.','Visual inspection completed');
INSERT INTO quality_inspections VALUES (7003,1003,DATE '2026-10-08','Delivery','PASS','Patrick R.','Batch documents checked');
INSERT INTO quality_inspections VALUES (7004,1004,DATE '2026-10-10','Post-pour','REVIEW','Diane U.','28-day test result below specified grade');
INSERT INTO quality_inspections VALUES (7005,1005,DATE '2026-10-12','Delivery','PASS','Patrick R.','Delivery accepted');

INSERT INTO nonconformity_actions VALUES (8001,1004,DATE '2026-11-08','Low compressive strength','HIGH','Engineer review and structural assessment required','OPEN',NULL);
INSERT INTO nonconformity_actions VALUES (8002,1002,DATE '2026-11-04','Strength below target grade','MEDIUM','Review mix design and supplier test certificate','IN_PROGRESS',NULL);

COMMIT;
