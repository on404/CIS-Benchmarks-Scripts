-- CIS Microsoft SQL Server 2022 Instance STIG Benchmark v1.0.0 - CAT II
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 1.1,1.6
-- There is no undo: save the current configuration first, and test on a test system.

-- === 1.1 | review | SQLI-22-003600 SQL Server must limit the number of concurrent sessions to an organization-defined number per user for all accounts and/or account types. (Manual)
-- why: CIS marks it as Manual; it has alternatives: use only one; it can change what users and applications are allowed to do
-- EXEC sys.sp_configure N'user connections','5000' /* this is an example max limit */
-- GO
-- RECONFIGURE WITH OVERRIDE
-- GO
--
-- CREATE TRIGGER SQL_STIG_Connection_Limit
-- ON ALL SERVER WITH EXECUTE AS 'renamed_sa' /*Make sure to use the renamed SA account here*/
-- FOR LOGON
-- AS
-- BEGIN
-- If (Select COUNT(1) from sys.dm_exec_sessions WHERE is_user_process = 1 AND original_login_name = ORIGINAL_LOGIN() ) >
--   (CASE ORIGINAL_LOGIN()
--               WHEN 'domain/ima.dba' THEN 150    /*this is a busy DBA's domain account */
--               WHEN 'application1_login' THEN 6  /* this is a SQL login for an application */
--               WHEN 'application2_login' THEN 20 /* this is a SQL login for another application */
--               …
--               ELSE 1 /* All unspecified users are restricted to a single login */
--   END)
--               BEGIN
--                              PRINT 'The login [' + ORIGINAL_LOGIN() + '] has exceeded its concurrent session limit.'
--                              ROLLBACK;
--               END
-- END;

-- === 1.6 | review | SQLI-22-004100 SQL Server must protect against a user falsely repudiating by ensuring the NT AUTHORITY SYSTEM account is not used for administration. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- USE Master;
-- REVOKE <Permission> TO [NT AUTHORITY\SYSTEM]
-- GO

-- === 1.10 | review | SQLI-22-004400 SQL Server must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- CREATE SERVER ROLE SERVER_AUDIT_MAINTAINERS;
-- GO
-- GRANT ALTER ANY SERVER AUDIT TO SERVER_AUDIT_MAINTAINERS;
-- GO
--
-- ALTER SERVER ROLE SERVER_AUDIT_MAINTAINERS ADD MEMBER;
-- GO

-- === 1.12 | review | SQLI-22-004700 SQL Server must initiate session auditing upon startup. (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER SERVER AUDIT [<Server Audit Name>] WITH STATE = ON

-- === 1.15 | review | SQLI-22-006300 SQL Server must protect its audit configuration from authorized and unauthorized access and modification. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- USE master;
-- DENY [ALTER ANY SERVER AUDIT] TO [User];
-- GO

-- === 1.22 | review | SQLI-22-007200 Access to xp_cmdshell must be disabled unless specifically required and approved. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'show advanced options', 1;
-- RECONFIGURE WITH OVERRIDE;
-- EXEC SP_CONFIGURE 'xp_cmdshell', 0;
-- RECONFIGURE WITH OVERRIDE;
-- EXEC SP_CONFIGURE 'show advanced options', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.23 | review | SQLI-22-007300 Access to common language runtime (CLR) code must be disabled or restricted unless specifically required and approved. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'clr enabled', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.25 | review | SQLI-22-007500 Access to linked servers must be disabled or restricted, unless specifically required and approved. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC sp_droplinkedsrvlogin 'LoginName', NULL;

-- === 1.28 | review | SQLI-22-007800 SQL Server must uniquely identify and authenticate users (or processes acting on behalf of organizational users). (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- DROP USER [ IF EXISTS ] <user_name>;

-- === 1.37 | review | SQLI-22-009800 SQL Server must prevent unauthorized and unintended information transfer via shared system resources. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'show advanced options', 1;
-- RECONFIGURE WITH OVERRIDE;
-- EXEC SP_CONFIGURE 'common criteria compliance enabled', 1;
-- RECONFIGURE WITH OVERRIDE;
-- EXEC SP_CONFIGURE 'show advanced options', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.44 | review | SQLI-22-010500 Use of credentials and proxies must be restricted to necessary cases only. (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- DROP CREDENTIAL <Credential Name>
-- GO
-- USE [msdb]
-- EXEC sp_delete_proxy @proxy_name = '<Proxy Name>'
-- GO

-- === 1.49 | review | SQLI-22-011400 SQL Server must enforce access restrictions associated with changes to the configuration of the instance. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- ALTER SERVER ROLE DROP MEMBER login;

-- === 1.52 | review | SQLI-22-012300 SQL Server must maintain a separate execution domain for each executing process. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'clr enabled', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.62 | review | SQLI-22-016200 The SQL Server default account [sa] must be disabled. (Automated)
-- why: it can change what users and applications are allowed to do
-- USE master;
-- GO
-- ALTER LOGIN [sa] DISABLE;
-- GO

-- === 1.63 | review | SQLI-22-016300 The SQL Server default account [sa] must have its name changed. (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- USE master;
-- GO
-- ALTER LOGIN [sa] WITH NAME = <new name>
-- GO

-- === 1.65 | review | SQLI-22-016500 The SQL Server Mirroring endpoint must use AES encryption. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER ENDPOINT <Endpoint Name>
-- FOR DATABASE_MIRRORING
-- (ENCRYPTION = REQUIRED ALGORITHM AES)

-- === 1.66 | review | SQLI-22-016600 The SQL Server Service Broker endpoint must use AES encryption. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER ENDPOINT <EndpointName>
-- FOR SERVICE_BROKER
-- (ENCRYPTION = REQUIRED ALGORITHM AES)

-- === 1.67 | review | SQLI-22-016700 SQL Server execute permissions to access the registry must be revoked unless specifically required and approved. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- USE master
-- GO
-- REVOKE EXECUTE ON [<procedureName>] FROM [<principal>]
-- GO

-- === 1.68 | review | SQLI-22-016800 Filestream must be disabled unless specifically required and approved. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- SET (FILESTREAM_ON = 'NULL'
-- EXEC sp_configure filestream_access_level, 0 RECONFIGURE

-- === 1.69 | review | SQLI-22-017000 The Ole Automation Procedures feature must be disabled unless specifically required and approved. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- sp_configure 'show advanced options', 1;
-- GO
-- RECONFIGURE;
-- GO
-- sp_configure 'Ole Automation Procedures', 0;
-- GO
-- RECONFIGURE;
-- GO

-- === 1.70 | review | SQLI-22-017100 The SQL Server User Options feature must be disabled unless specifically required and approved. (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- sp_configure 'show advanced options', 1;
-- GO
-- RECONFIGURE;
-- GO
-- sp_configure 'user options', 0;
-- GO
-- RECONFIGURE;
-- GO

-- === 1.71 | review | SQLI-22-017200 The "Remote Access" feature must be disabled unless specifically required and approved. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'remote access', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.72 | review | SQLI-22-017400 The "Hadoop Connectivity" feature must be disabled unless specifically required and approved. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE  'hadoop connectivity', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.73 | review | SQLI-22-017500 The "Allow Polybase Export" feature must be disabled, unless specifically required and approved. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'Allow Polybase Export', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.74 | review | SQLI-22-017600 The remote Data Archive feature must be disabled unless specifically required and approved. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'Remote Data Archive', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.75 | review | SQLI-22-017700 The SQL Server External Scripts Enabled feature must be disabled, unless specifically required and approved. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'External Scripts Enabled', 0;
-- RECONFIGURE WITH OVERRIDE;

-- === 1.77 | review | SQLI-22-017900 The SQL Server Replication Xps feature must be disabled unless specifically required and approved. (Automated)
-- why: it can change what users and applications are allowed to do
-- EXEC SP_CONFIGURE 'show advanced options', 1;
-- RECONFIGURE WITH OVERRIDE;
-- EXEC SP_CONFIGURE 'replication xps', 0;
-- RECONFIGURE WITH OVERRIDE;
-- EXEC SP_CONFIGURE 'show advanced options', 0;
-- RECONFIGURE WITH OVERRIDE;
-- GO
-- RECONFIGURE;
-- GO
