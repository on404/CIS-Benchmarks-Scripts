-- CIS Microsoft SQL Server 2025 Benchmark v1.0.1 - Level 1
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 2.1,2.2
-- There is no undo: save the current configuration first, and test on a test system.

-- === 2.1 | review | Ensure 'Ad Hoc Distributed Queries' Server Configuration Option is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Ad Hoc Distributed Queries', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.2 | review | Ensure 'CLR Enabled' Server Configuration Option is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'clr enabled', 0;
-- RECONFIGURE;

-- === 2.3 | review | Ensure 'Cross DB Ownership Chaining' Server Configuration Option is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'cross db ownership chaining', 0;
-- RECONFIGURE;
-- GO

-- === 2.4 | review | Ensure 'Database Mail XPs' Server Configuration Option is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Database Mail XPs', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.5 | review | Ensure 'Ole Automation Procedures' Server Configuration Option is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'Ole Automation Procedures', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.6 | review | Ensure 'Remote Access' Server Configuration Option is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'remote access', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.7 | review | Ensure 'Remote Admin Connections' Server Configuration Option is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'remote admin connections', 0;
-- RECONFIGURE;
-- GO

-- === 2.8 | review | Ensure 'Scan For Startup Procs' Server Configuration Option is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'scan for startup procs', 0;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 2.9 | review | Ensure 'Trustworthy' Database Property is set to 'Off' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER DATABASE [<database_name>] SET TRUSTWORTHY OFF;

-- === 2.12 | review | Ensure 'Hide Instance' option is set to 'Yes' for Production SQL Server instances (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC master.sys.xp_instance_regwrite
--       @rootkey = N'HKEY_LOCAL_MACHINE',
--       @key = N'SOFTWARE\Microsoft\Microsoft SQL Server\MSSQLServer\SuperSocketNetLib',
--       @value_name = N'HideInstance',
--       @type = N'REG_DWORD',
--       @value = 1;

-- === 2.13 | review | Ensure the 'sa' Login Account is set to 'Disabled' (Automated)
-- why: it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- DECLARE @tsql nvarchar(max)
-- SET @tsql = 'ALTER LOGIN ' + SUSER_NAME(0x01) + ' DISABLE'
-- EXEC (@tsql)
-- GO

-- === 2.14 | review | Ensure the 'sa' Login Account has been renamed (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER LOGIN sa WITH NAME = <different_user>;

-- === 2.15 | review | Ensure 'AUTO_CLOSE' is set to 'OFF' on contained databases (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER DATABASE <database_name> SET AUTO_CLOSE OFF;

-- === 2.16 | review | Ensure no login exists with the name 'sa' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- -- If principal_id = 1 or the login owns database objects, rename the sa login ALTER LOGIN [sa] WITH NAME = <different_name>;
-- GO

-- === 2.17 | review | Ensure 'clr strict security' Server Configuration Option is set to '1' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'clr strict security', 1;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 3.1 | review | Ensure 'Server Authentication' Property is set to 'Windows Authentication Mode' (Automated)
-- why: it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 1
-- GO

-- === 3.2 | review | Ensure CONNECT permissions on the 'guest' user is Revoked within all SQL Server databases (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE <database_name>;
-- GO
-- REVOKE CONNECT FROM guest;

-- === 3.3 | review | Ensure 'Orphaned Users' are Dropped From SQL Server Databases (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE <database_name>;
-- GO
-- DROP USER <username>;

-- === 3.8 | review | Ensure only the default permissions specified by Microsoft are granted to the public server role (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- REVOKE <permission_name> FROM public;
-- GO

-- === 3.9 | review | Ensure Windows BUILTIN groups are not SQL Logins (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- DROP LOGIN [BUILTIN\<name>]
-- GO

-- === 3.10 | review | Ensure Windows local groups are not SQL Logins (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- DROP LOGIN [<name>]
-- GO

-- === 3.11 | review | Ensure the public role in the msdb database is not granted access to SQL Agent proxies (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE [msdb]
-- GO
-- EXEC dbo.sp_revoke_login_from_proxy @name = N'public', @proxy_name = N'<proxyname>';
-- GO

-- === 3.12 | review | Ensure the 'SYSADMIN' Role is Limited to Administrative or Built-in Accounts (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER ROLE SYSADMIN DROP MEMBER <account>;

-- === 3.13 | review | Ensure no admin role membership in MSDB database (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE [msdb]
-- GO
-- ALTER ROLE [db_owner] DROP MEMBER <username>;

-- === 3.15 | review | Ensure access to 'sp_invoke_external_rest_endpoint' is limited to trusted accounts only (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON OBJECT::sys.sp_invoke_external_rest_endpoint FROM [%accountName%];

-- === 4.1 | review | Ensure 'MUST_CHANGE' Option is set to 'ON' for All SQL Authenticated Logins (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE LOGIN <login_name> WITH PASSWORD = '<password_value>' MUST_CHANGE, CHECK_EXPIRATION = ON, CHECK_POLICY = ON;
--
-- ALTER LOGIN <login_name> WITH PASSWORD = '<new_password_value>' MUST_CHANGE;

-- === 4.2 | review | Ensure 'CHECK_EXPIRATION' Option is set to 'ON' for All SQL Authenticated Logins Within the Sysadmin Role (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER LOGIN [<login_name>] WITH CHECK_EXPIRATION = ON;

-- === 4.3 | review | Ensure 'CHECK_POLICY' Option is set to 'ON' for All SQL Authenticated Logins (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER LOGIN [<login_name>] WITH CHECK_POLICY = ON;

-- === 5.1 | review | Ensure 'Maximum number of error log files' is set to greater than or equal to '12' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- EXEC master.sys.xp_instance_regwrite
-- N'HKEY_LOCAL_MACHINE',
-- N'Software\Microsoft\MSSQLServer\MSSQLServer',
-- N'NumErrorLogs',
-- REG_DWORD,
-- <NumberGreaterThan11>;

-- === 5.2 | review | Ensure 'Default Trace Enabled' Server Configuration Option is set to '1' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXECUTE sp_configure 'show advanced options', 1;
-- RECONFIGURE;
-- EXECUTE sp_configure 'default trace enabled', 1;
-- RECONFIGURE;
-- GO
-- EXECUTE sp_configure 'show advanced options', 0;
-- RECONFIGURE;

-- === 5.3 | review | Ensure 'Login Auditing' is set to 'failed logins' (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'AuditLevel', REG_DWORD, 2

-- === 5.4 | review | Ensure 'SQL Server Audit' is set to capture both 'failed' and 'successful logins' (Automated)
-- why: it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- CREATE SERVER AUDIT TrackLogins
-- TO APPLICATION_LOG;
-- GO
-- CREATE SERVER AUDIT SPECIFICATION TrackAllLogins
-- FOR SERVER AUDIT TrackLogins
--   ADD (FAILED_LOGIN_GROUP),
--   ADD (SUCCESSFUL_LOGIN_GROUP),
--   ADD (AUDIT_CHANGE_GROUP),
--   ADD (DATABASE_ROLE_MEMBER_CHANGE_GROUP),
--   ADD (SERVER_ROLE_MEMBER_CHANGE_GROUP),
--   ADD (SERVER_OPERATION_GROUP),
--   ADD (SUCCESSFUL_DATABASE_AUTHENTICATION_GROUP),
--   ADD (FAILED_DATABASE_AUTHENTICATION_GROUP)
-- WITH (STATE = ON);
-- GO
-- ALTER SERVER AUDIT TrackLogins
-- WITH (STATE = ON);
-- GO

-- === 6.2 | review | Ensure 'CLR Assembly Permission Set' is set to 'SAFE_ACCESS' for All CLR Assemblies (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE <database_name>;
-- GO
-- ALTER ASSEMBLY <assembly_name> WITH PERMISSION_SET = SAFE;
