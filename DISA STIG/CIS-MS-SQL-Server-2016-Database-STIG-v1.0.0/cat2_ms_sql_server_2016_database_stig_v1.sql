-- CIS MS SQL Server 2016 Database STIG Benchmark v1.0.0 - CAT II
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 1.3,1.5
-- There is no undo: save the current configuration first, and test on a test system.

-- === 1.3 | review | SQL6-D0-000400 SQL Server must protect against a user falsely repudiating by ensuring only clearly unique Active Directory user accounts can connect to the database. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- DROP USER [ IF EXISTS ] <user_name>;

-- === 1.5 | review | SQL6-D0-000600 SQL Server must protect against a user falsely repudiating by ensuring databases are not in a trust relationship. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER DATABASE [<database name>] SET TRUSTWORTHY OFF

-- === 1.6 | review | SQL6-D0-000700 SQL Server must allow only the ISSM (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- CREATE ROLE DATABASE_AUDIT_MAINTAINERS;
-- GO
-- GRANT ALTER ANY DATABASE AUDIT TO DATABASE_AUDIT_MAINTAINERS;
-- GO
--
-- ALTER ROLE DATABASE_AUDIT_MAINTAINERS ADD MEMBER;
-- GO

-- === 1.7 | review | SQL6-D0-001100 SQL Server must limit privileges to change software modules, to include stored procedures, functions, and triggers. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALTER ON [<Object Name>] TO [<Principal Name>]

-- === 1.8 | review | SQL6-D0-001200 SQL Server must limit privileges to change software modules, to include stored procedures, functions, and triggers, and links to software external to SQL Server. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER AUTHORIZATION ON SCHEMA::[<Schema Name>] TO [<Principal Name>]

-- === 1.9 | review | SQL6-D0-001300 Database objects (including but not limited to tables, indexes, storage, stored procedures, functions, triggers, links to software external to SQL Server, etc.) must be owned by database/DBMS ... (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- USE AdventureWorks2012;
-- GO
-- ALTER SCHEMA HumanResources TRANSFER Person.Address;
-- GO

-- === 1.10 | review | SQL6-D0-001400 The role(s)/group(s) used to modify database structure (including but not necessarily limited to tables, indexes, storage, etc.) and logic modules (stored procedures, functions, triggers, links to ... (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALTER ON [<Object Name>] TO [<Principal Name>]

-- === 1.12 | review | SQL6-D0-001600 The Database Master Key encryption password must meet DOD password complexity requirements. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- USE [database name];
-- ALTER MASTER KEY REGENERATE WITH ENCRYPTION BY PASSWORD = '[new password]';

-- === 1.14 | review | SQL6-D0-001800 The Certificate used for encryption must be backed up and stored in a secure location that is not on the SQL Server. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- BACKUP CERTIFICATE 'CertificateName' TO FILE = 'path_to_file'
-- WITH PRIVATE KEY (FILE = 'path_to_pvk', ENCRYPTION BY PASSWORD = 'password');

-- === 1.24 | review | SQL6-D0-003000 SQL Server must prohibit user installation of logic modules (stored procedures, functions, triggers, views, etc.) without explicit privileged status. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALTER ON [<Object Name>] TO [<Principal Name>]

-- === 1.25 | review | SQL6-D0-003100 SQL Server must enforce access restrictions associated with changes to the configuration of the database(s). (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- ALTER ROLE DROP MEMBER user;
--
-- ALTER AUTHORIZATION ON database::DatabaseName TO login;
