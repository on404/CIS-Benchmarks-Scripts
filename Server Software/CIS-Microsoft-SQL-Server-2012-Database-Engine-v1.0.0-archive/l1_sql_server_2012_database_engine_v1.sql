-- CIS Microsoft SQL Server 2012 Database Engine Benchmark v1.0.0 (archived) - Level 1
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
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Remote admin connections', 1;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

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

-- === 3.1 | review | Revoke Execute on 'xp_availablemedia' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_availablemedia TO PUBLIC;

-- === 3.2 | review | Set the 'xp_cmdshell' option to disabled (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Xp_cmdshell', 0;
-- RECONFIGURE; GO EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 3.3 | review | Revoke Execute on 'xp_dirtree' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_dirtree TO PUBLIC;

-- === 3.4 | review | Revoke Execute on 'xp_enumgroups' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_enumgroups to PUBLIC;

-- === 3.5 | review | Revoke Execute on 'xp_fixeddrives' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_fixeddrives TO PUBLIC;

-- === 3.6 | review | Revoke Execute on 'xp_servicecontrol' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_servicecontrol TO PUBLIC;

-- === 3.7 | review | Revoke Execute on 'xp_subdirs' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_subdirs TO PUBLIC;

-- === 3.8 | review | Revoke Execute on 'xp_regaddmultistring' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_regaddmultistring TO PUBLIC;

-- === 3.9 | review | Revoke Execute on 'xp_regdeletekey' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_regdeletekey TO PUBLIC;

-- === 3.10 | review | Revoke Execute on 'xp_regdeletevalue' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_regdeletevalue TO PUBLIC;

-- === 3.11 | review | Revoke Execute on 'xp_regenumvalues' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_regenumvalues TO PUBLIC;

-- === 3.12 | review | Revoke Execute on 'xp_regremovemultistring' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_regremovemultistring TO PUBLIC;

-- === 3.13 | review | Revoke Execute on 'xp_regwrite' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_regwrite TO PUBLIC;

-- === 3.14 | review | Revoke Execute on 'xp_regread' to PUBLIC (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON xp_regread TO PUBLIC;

-- === 4.2 | review | Revoke CONNECT permissions on the 'guest user' within all SQL Server databases excluding the master, msdb and tempdb (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE CONNECT FROM guest;

-- === 4.3 | review | Drop Orphaned Users From SQL Server Databases (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- DROP USER <username>;

-- === 5.1 | review | Set the 'MUST_CHANGE' Option to ON for All SQL Authenticated Logins (Not Scored)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- ALTER LOGIN login_name WITH PASSWORD = password_value MUST_CHANGE;

-- === 5.3 | review | Set the 'CHECK_POLICY' Option to ON for All SQL Authenticated Logins (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER LOGIN [login_name] WITH CHECK_POLICY = ON;

-- === 6.2 | review | Set the 'Default Trace Enabled' Server Configuration Option to 1 (Scored)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Default trace enabled', 1;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 7.2 | review | Set the 'CLR Assembly Permission Set' to SAFE_ACCESS for All CLR Assemblies (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER ASSEMBLY assembly_name WITH PERMISSION_SET = SAFE;
