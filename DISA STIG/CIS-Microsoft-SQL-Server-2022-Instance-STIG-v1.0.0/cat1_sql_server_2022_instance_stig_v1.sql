-- CIS Microsoft SQL Server 2022 Instance STIG Benchmark v1.0.0 - CAT I
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 1.2,1.4
-- There is no undo: save the current configuration first, and test on a test system.

-- === 1.2 | review | SQLI-22-003700 SQL Server must integrate with an organization-level authentication/access mechanism providing account management and automation for all users, groups, roles, and any other principals. (Automated)
-- why: it has a value to fill in; it has alternatives: use only one; it can change what users and applications are allowed to do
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

-- === 1.4 | review | SQLI-22-003900 SQL Server must enforce approved authorizations for logical access to information and system resources in accordance with applicable access control policies. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- ALTER SERVER ROLE …. DROP MEMBER statements to add and remove

-- === 1.29 | review | SQLI-22-007900 If DBMS authentication using passwords is employed, SQL Server must enforce the DOD standards for password complexity and lifetime. (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER LOGIN [LoginnameHere] WITH CHECK_EXPIRATION=ON;
-- ALTER LOGIN [LoginNameHere] WITH CHECK_POLICY=ON;
--
-- CREATE LOGIN [LoginNameHere]  WITH PASSWORD = 'ComplexPasswordHere', CHECK_EXPIRATION = ON, CHECK_POLICY = ON;

-- === 1.35 | review | SQLI-22-009600 The Service Master Key must be backed up and stored in a secure location that is not on the SQL Server. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- BACKUP SERVICE MASTER KEY TO FILE = 'path_to_file'
-- ENCRYPTION BY PASSWORD = 'password';

-- === 1.36 | review | SQLI-22-009700 The Master Key must be backed up and stored in a secure location that is not on the SQL Server. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- BACKUP MASTER KEY TO FILE = 'path_to_file'
-- ENCRYPTION BY PASSWORD = 'password';

-- === 1.78 | review | SQLI-22-018100 When using command-line tools such as SQLCMD in a mixed-mode authentication environment, users must use a logon method that does not expose the password. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- USE [master]
-- GO
-- EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 1; GO
