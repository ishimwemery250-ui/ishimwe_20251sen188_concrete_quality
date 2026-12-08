-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

-- Archive logging is a CDB/container-wide setting. It cannot be enabled
-- for one PDB only because redo/archive behavior is managed by the CDB.
-- Do not change it on the shared lab server.
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;

SELECT log_mode FROM v$database;
