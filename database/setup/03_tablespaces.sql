-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

CREATE TABLESPACE concrete_data
  DATAFILE 'concrete_data01.dbf'
  SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

CREATE TABLESPACE concrete_idx
  DATAFILE 'concrete_idx01.dbf'
  SIZE 50M AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE TEMPORARY TABLESPACE concrete_temp
  TEMPFILE 'concrete_temp01.dbf'
  SIZE 50M AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

ALTER USER emery_admin
  DEFAULT TABLESPACE concrete_data
  TEMPORARY TABLESPACE concrete_temp
  QUOTA UNLIMITED ON concrete_data
  QUOTA UNLIMITED ON concrete_idx;
