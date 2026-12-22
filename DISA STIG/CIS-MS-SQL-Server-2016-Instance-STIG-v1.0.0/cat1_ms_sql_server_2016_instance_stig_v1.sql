-- CIS MS SQL Server 2016 Instance STIG Benchmark v1.0.0 - CAT I
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 1.2,1.31
-- There is no undo: save the current configuration first, and test on a test system.

-- === 1.2 | review | SQL6-D0-003700 SQL Server must integrate with an organization-level authentication/access mechanism providing account management and automation for all users, groups, roles, and any other principals. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it has alternatives: use only one; it can change what users and applications are allowed to do
-- USE [master]
-- EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 2
-- GO
--
-- USE master;
-- DROP LOGIN login_name;
-- ALTER LOGIN login_name DISABLE;
--
-- USE database_name;
-- DROP USER <user_name>;

-- === 1.31 | review | SQL6-D0-007900 If DBMS authentication using passwords is employed, SQL Server must enforce the DOD standards for password complexity and lifetime. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE LOGIN <login_name> WITH PASSWORD= <enterStrongPasswordHere>, CHECK_EXPIRATION = ON, CHECK_POLICY = ON;

-- === 1.82 | review | SQL6-D0-016200 The SQL Server default account [sa] must be disabled. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- USE master;
-- GO
-- ALTER LOGIN [sa] DISABLE;
-- GO

-- === 1.99 | review | SQL6-D0-018100 When using command-line tools such as SQLCMD in a mixed-mode authentication environment, users must use a logon method that does not expose the password. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 1; GO
