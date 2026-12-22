-- CIS Microsoft SQL Server 2014 Benchmark v1.1.0 (archived) (archived) - Level 1
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 2.1,2.2
-- There is no undo: save the current configuration first, and test on a test system.

-- === 2.1 | review | Set the 'Ad Hoc Distributed Queries' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Ad Hoc Distributed Queries', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.2 | review | Set the 'CLR Enabled' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'clr enabled', 0;
-- RECONFIGURE;

-- === 2.3 | review | Set the 'Cross DB Ownership Chaining' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'Cross db ownership chaining', 0;
-- RECONFIGURE;
-- GO

-- === 2.4 | review | Set the 'Database Mail XPs' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Database Mail XPs', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.5 | review | Set the 'Ole Automation Procedures' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Ole Automation Procedures', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.6 | review | Set the 'Remote Access' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Remote access', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.7 | review | Set the 'Remote Admin Connections' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'Remote admin connections', 0;
-- RECONFIGURE;
-- GO

-- === 2.8 | review | Set the 'Scan For Startup Procs' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Scan for startup procs', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.9 | review | Set the 'Trustworthy' Database Property to Off (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER DATABASE <dbname>
-- SET TRUSTWORTHY OFF;

-- === 2.13 | review | Disable the 'sa' Login Account (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER LOGIN sa DISABLE;

-- === 2.14 | review | Rename the 'sa' Login Account (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER LOGIN sa WITH NAME = different_user;

-- === 2.15 | review | Set the 'xp_cmdshell' Server Configuration Option to 0 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Xp_cmdshell', 0;
-- RECONFIGURE; GO EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.16 | review | Set AUTO_CLOSE OFF on contained databases (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER DATABASE <database_name> SET AUTO_CLOSE OFF;

-- === 2.17 | review | Verify No Login Has the Name 'sa' (Scored)
-- why: it can change what users and applications are allowed to do
-- DROP LOGIN sa;

-- === 3.2 | review | Revoke CONNECT permissions on the 'guest user' within all SQL Server databases excluding the master, msdb and tempdb (Scored)
-- why: it can change what users and applications are allowed to do
-- USE [database_name];
-- GO
-- REVOKE CONNECT FROM guest;

-- === 3.3 | review | Drop Orphaned Users From SQL Server Databases (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- DROP USER <username>;

-- === 4.1 | review | Set the 'MUST_CHANGE' Option to ON for All SQL Authenticated Logins (Not Scored)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- ALTER LOGIN login_name WITH PASSWORD = password_value MUST_CHANGE;

-- === 4.2 | review | Set the 'CHECK_EXPIRATION' Option to ON for All SQL Authenticated Logins Within the Sysadmin Role (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER LOGIN [login_name] WITH CHECK_EXPIRATION = ON;

-- === 4.3 | review | Set the 'CHECK_POLICY' Option to ON for All SQL Authenticated Logins (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER LOGIN [login_name] WITH CHECK_POLICY = ON;

-- === 5.2 | review | Set the 'Default Trace Enabled' Server Configuration Option to 1 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Default trace enabled', 1;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 5.4 | review | Use SQL Server Audit to capture both failed and successful logins (Not Scored)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- CREATE SERVER AUDIT TrackLogins
-- TO APPLICATION_LOG;
-- GO
-- CREATE SERVER AUDIT SPECIFICATION TrackAllLogins
-- FOR SERVER AUDIT TrackLogins
-- ADD (FAILED_LOGIN_GROUP),
-- ADD (SUCCESSFUL_LOGIN_GROUP),
-- ADD (AUDIT_CHANGE_GROUP)
-- WITH (STATE = ON);
-- GO
-- ALTER SERVER AUDIT TrackLogins
-- WITH (STATE = ON);
-- GO

-- === 6.2 | review | Set the 'CLR Assembly Permission Set' to SAFE_ACCESS for All CLR Assemblies (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER ASSEMBLY assembly_name WITH PERMISSION_SET = SAFE;
