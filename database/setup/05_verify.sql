-- Name: Ishimwe Emery
-- Student ID: 20251SEN188
-- Group: Wednesday Group C
-- Project: Rwanda Construction Concrete Quality and Batch Traceability

SELECT name, open_mode FROM v$pdbs
WHERE name = 'C188_EMERY_CONCRETE_DB';

SELECT username, default_tablespace, temporary_tablespace
FROM dba_users WHERE username = 'EMERY_ADMIN';

SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb,
       autoextensible, maxbytes/1024/1024 AS maxsize_mb
FROM dba_data_files
WHERE tablespace_name IN ('CONCRETE_DATA','CONCRETE_IDX')
UNION ALL
SELECT tablespace_name, file_name, bytes/1024/1024,
       autoextensible, maxbytes/1024/1024
FROM dba_temp_files
WHERE tablespace_name = 'CONCRETE_TEMP';

SELECT log_mode FROM v$database;
