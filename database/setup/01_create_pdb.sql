-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group:C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Run as a CDB common privileged account.
CREATE PLUGGABLE DATABASE C188_emery_concrete_db
  ADMIN USER emery_admin IDENTIFIED BY Emery
  FILE_NAME_CONVERT=('pdbseed','C188_emery_concrete_db');

ALTER PLUGGABLE DATABASE C188_emery_concrete_db OPEN;
ALTER PLUGGABLE DATABASE C188_emery_concrete_db SAVE STATE;
