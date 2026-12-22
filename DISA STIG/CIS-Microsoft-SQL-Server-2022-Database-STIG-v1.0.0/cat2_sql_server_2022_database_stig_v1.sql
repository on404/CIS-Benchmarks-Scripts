-- CIS Microsoft SQL Server 2022 Database STIG Benchmark v1.0.0 - CAT II
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 1.3,1.4
-- There is no undo: save the current configuration first, and test on a test system.

-- === 1.3 | review | SQLD-22-000500 SQL Server must protect against a user falsely repudiating by using system-versioned tables (Temporal Tables). (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- --Alter non-temporal table to define periods for system versioning
-- ALTER TABLE <MyTableName>
-- ADD PERIOD FOR SYSTEM_TIME (SysStartTime, SysEndTime),
-- SysStartTime datetime2 GENERATED ALWAYS AS ROW START HIDDEN NOT NULL
--     DEFAULT SYSUTCDATETIME(),
-- SysEndTime datetime2 GENERATED ALWAYS AS ROW END HIDDEN NOT NULL
--     DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.99999999') ;
-- --Enable system versioning with 1 year retention for historical data
-- ALTER TABLE <MyTableName>
-- SET (SYSTEM_VERSIONING = ON (HISTORY_RETENTION_PERIOD = 1 YEAR)) ;

-- === 1.4 | review | SQLD-22-000600 SQL Server must protect against a user falsely repudiating by ensuring databases are not in a trust relationship. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER DATABASE [<database name>] SET TRUSTWORTHY OFF;

-- === 1.5 | review | SQLD-22-000700 SQL Server must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- CREATE ROLE DATABASE_AUDIT_MAINTAINERS;
-- GO
-- GRANT ALTER ANY DATABASE AUDIT TO DATABASE_AUDIT_MAINTAINERS;
-- GO
-- Use REVOKE and/or DENY and/or ALTER ROLE ... DROP MEMBER ... statements to remove the ALTER ANY DATABASE AUDIT permission from all users. Then, for each authorized database user, run the statement:
-- ALTER ROLE DATABASE_AUDIT_MAINTAINERS ADD MEMBER;
-- GO

-- === 1.6 | review | SQLD-22-001200 SQL Server must limit privileges to change software modules, to include stored procedures, functions, and triggers, and links to software external to SQL Server. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER AUTHORIZATION ON SCHEMA::[<Schema Name>] TO [<Principal Name>]

-- === 1.7 | review | SQLD-22-001300 Database objects (including but not limited to tables, indexes, storage, stored procedures, functions, triggers, links to software external to SQL Server, etc.) must be owned by database/DBMS ... (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- ALTER AUTHORIZATION ON OBJECT::test.table TO AuthorizedUser;

-- === 1.8 | review | SQLD-22-001400 The role(s)/group(s) used to modify database structure (including but not limited to tables, indexes, storage, etc.) and logic modules (stored procedures, functions, triggers, links to software ... (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALTER ON [<Object Name>] FROM [<Principal Name>]

-- === 1.10 | review | SQLD-22-001600 The Database Master Key encryption password must meet DOD password complexity requirements. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- USE [database name];
-- ALTER MASTER KEY REGENERATE WITH ENCRYPTION BY PASSWORD = 'new password';

-- === 1.12 | review | SQLD-22-001800 The certificate used for encryption must be backed up and stored in a secure location that is not on the SQL Server. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- BACKUP CERTIFICATE 'CertificateName' TO FILE = 'path_to_file' WITH PRIVATE KEY (FILE = 'path_to_pvk', ENCRYPTION BY PASSWORD = 'password');

-- === 1.18 | review | SQLD-22-002800 SQL Server must enforce discretionary access control (DAC) policies, as defined by the data owner, over defined subjects and objects. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER AUTHORIZATION ON <Securable> TO <Principal>
--
-- REVOKE [Permission] ON <Securable> FROM <Principal>

-- === 1.20 | review | SQLD-22-003100 SQL Server must enforce access restrictions associated with changes to the configuration of the database(s). (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- ALTER ROLE DROP MEMBER user;
--
-- ALTER AUTHORIZATION ON database::DatabaseName TO login;
