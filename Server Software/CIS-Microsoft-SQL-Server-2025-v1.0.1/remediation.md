# Remediation steps - CIS Microsoft SQL Server 2025 Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure Latest SQL Server Cumulative and Security Updates are Installed (Manual)

Level: L1

Identify the current version and patch level of your SQL Server instances and ensure
they contain the latest security fixes. Make sure to test these fixes in your test
environments before updating production instances.
The most recent SQL Server patches can be found here:
https://learn.microsoft.com/en-us/troubleshoot/sql/releases/download-and-install-latest-
updates

## 1.2 Ensure Single-Function Member Servers are Used (Manual)

Level: L1

Uninstall excess tooling and/or remove unnecessary roles from the underlying operating
system.

## 2.1 Ensure 'Ad Hoc Distributed Queries' Server Configuration Option is set to '0' (Automated)

Level: L1

For AWS RDS Instances, please refer to the documentation for using Parameter Groups
here:
Working with parameter groups
Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Ad Hoc Distributed Queries', 0;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 2.2 Ensure 'CLR Enabled' Server Configuration Option is set to '0' (Automated)

Level: L1

For AWS RDS Instances, please refer to the documentation for using Parameter Groups
here: Working with parameter groups
Run the following T-SQL command:

```text
EXECUTE sp_configure 'clr enabled', 0;
RECONFIGURE;
```

## 2.3 Ensure 'Cross DB Ownership Chaining' Server Configuration Option is set to '0' (Automated)

Level: L1

For AWS RDS Instances, please refer to the documentation for using Parameter Groups
here: Working with parameter groups
Run the following T-SQL command:

```text
EXECUTE sp_configure 'cross db ownership chaining', 0;
RECONFIGURE;
GO
```

## 2.4 Ensure 'Database Mail XPs' Server Configuration Option is set to '0' (Automated)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Database Mail XPs', 0;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 2.5 Ensure 'Ole Automation Procedures' Server Configuration Option is set to '0' (Automated)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Ole Automation Procedures', 0;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 2.6 Ensure 'Remote Access' Server Configuration Option is set to '0' (Automated)

Level: L1

For AWS RDS Instances, please refer to the documentation for using Parameter Groups
here: Working with parameter groups
Otherwise, run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'remote access', 0;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

Restart the Database Engine.

## 2.7 Ensure 'Remote Admin Connections' Server Configuration Option is set to '0' (Automated)

Level: L1

Run the following T-SQL command on non-clustered installations:

```text
EXECUTE sp_configure 'remote admin connections', 0;
RECONFIGURE;
GO
```

## 2.8 Ensure 'Scan For Startup Procs' Server Configuration Option is set to '0' (Automated)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'scan for startup procs', 0;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

Restart the Database Engine.

## 2.9 Ensure 'Trustworthy' Database Property is set to 'Off' (Automated)

Level: L1

Execute the following T-SQL statement against the databases (replace
\<database_name\> below) returned by the Audit Procedure:

```text
ALTER DATABASE [<database_name>] SET TRUSTWORTHY OFF;
```

## 2.10 Ensure Unnecessary SQL Server Protocols are set to 'Disabled' (Manual)

Level: L1

Open SQL Server Configuration Manager; go to the SQL Server Network
Configuration. Ensure that only required protocols are enabled. Disable protocols not
necessary.

## 2.11 Ensure SQL Server is configured to use non-standard ports (Automated)

Level: L1

1. In SQL Server Configuration Manager, in the console pane, expand SQL
Server Network Configuration, expand Protocols for \<InstanceName\>, and
then double-click the TCP/IP protocol
2. In the TCP/IP Properties dialog box, on the IP Addresses tab, several IP
addresses appear in the format IP1, IP2, up to IPAll. One of these is for the IP
address of the loopback adapter, 127.0.0.1. Additional IP addresses appear
for each IP Address on the computer.
3. Under IPAll, change the TCP Port field from 1433 to a non-standard port or
leave the TCP Port field empty and set the TCP Dynamic Ports value to 0 to
enable dynamic port assignment and then click OK.
4. In the console pane, click SQL Server Services.
5. In the details pane, right-click SQL Server (\<InstanceName\>) and then click
Restart, to stop and restart SQL Server.

## 2.12 Ensure 'Hide Instance' option is set to 'Yes' for Production SQL Server instances (Automated)

Level: L1

Perform either the GUI or T-SQL method shown:
GUI Method
1. In SQL Server Configuration Manager, expand SQL Server Network
Configuration, right-click Protocols for \<InstanceName\>, and then select
Properties.
2. On the Flags tab, in the Hide Instance box, select Yes, and then click OK to
close the dialog box. The change takes effect immediately for new connections.
T-SQL Method
Execute the following T-SQL to remediate:

```text
EXEC master.sys.xp_instance_regwrite
      @rootkey = N'HKEY_LOCAL_MACHINE',
      @key = N'SOFTWARE\Microsoft\Microsoft SQL Server\MSSQLServer\SuperSocketNetLib',
      @value_name = N'HideInstance',
      @type = N'REG_DWORD',
      @value = 1;
```

## 2.13 Ensure the 'sa' Login Account is set to 'Disabled' (Automated)

Level: L1

Execute the following T-SQL query:

```text
USE [master]
GO
DECLARE @tsql nvarchar(max)
SET @tsql = 'ALTER LOGIN ' + SUSER_NAME(0x01) + ' DISABLE'
EXEC (@tsql)
GO
```

## 2.14 Ensure the 'sa' Login Account has been renamed (Automated)

Level: L1

Replace the \<different_user\> value within the below syntax and execute to rename
the sa login.

```text
ALTER LOGIN sa WITH NAME = <different_user>;
```

## 2.15 Ensure 'AUTO_CLOSE' is set to 'OFF' on contained databases (Automated)

Level: L1

Execute the following T-SQL, replacing \<database_name\> with each database name
found by the Audit Procedure:

```text
ALTER DATABASE <database_name> SET AUTO_CLOSE OFF;
```

## 2.16 Ensure no login exists with the name 'sa' (Automated)

Level: L1

Execute the appropriate ALTER statement below based on the principal_id returned
for the login named sa. Replace the \<different_name\> value within the below
syntax and execute to rename the sa login.

```text
USE [master]
GO
-- If principal_id = 1 or the login owns database objects, rename the sa login ALTER LOGIN [sa] WITH NAME = <different_name>;
GO
```

## 2.17 Ensure 'clr strict security' Server Configuration Option is set to '1' (Automated)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'clr strict security', 1;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 3.1 Ensure 'Server Authentication' Property is set to 'Windows Authentication Mode' (Automated)

Level: L1

Perform either the GUI or T-SQL method shown:
GUI Method
1. Open SQL Server Management Studio.
2. Open the Object Explorer tab and connect to the target SQL Server instance.
3. Right click the instance name and select Properties.
4. Select the Security page from the left menu.
5. Set the Server authentication setting to Windows Authentication Mode.
T-SQL Method
Run the following T-SQL in a Query Window:

```text
USE [master]
GO
EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 1
GO
```

Restart the SQL Server service for the change to take effect.

## 3.2 Ensure CONNECT permissions on the 'guest' user is Revoked within all SQL Server databases (Automated)

Level: L1

The following code snippet revokes CONNECT permissions from the guest user in a
database. Replace \<database_name\> as appropriate:

```text
USE <database_name>;
GO
REVOKE CONNECT FROM guest;
```

## 3.3 Ensure 'Orphaned Users' are Dropped From SQL Server Databases (Automated)

Level: L1

If the orphaned user cannot or should not be matched to an existing or new login using
the Microsoft documented process referenced below, run the following T-SQL query in
the appropriate database to remove an orphan user:

```text
USE <database_name>;
GO
DROP USER <username>;
```

## 3.4 Ensure SQL Authentication is not used in contained databases (Automated)

Level: L1

Leverage Windows Authenticated users in contained databases.

## 3.5 Ensure the SQL Server’s MSSQL Service Account is Not an Administrator (Manual)

Level: L1

In the case where LocalSystem is used, use SQL Server Configuration Manager to
change to a less privileged account. Otherwise, remove the account or service SID from
the Administrators group. You may need to run the SQL Server Configuration
Manager if underlying permissions had been changed or if SQL Server Configuration
Manager was not originally used to set the service account.

## 3.6 Ensure the SQL Server’s SQLAgent Service Account is Not an Administrator (Manual)

Level: L1

In the case where LocalSystem is used, use SQL Server Configuration Manager to
change to a less privileged account. Otherwise, remove the account or service SID from
the Administrators group. You may need to run the SQL Server Configuration
Manager if underlying permissions had been changed or if SQL Server Configuration
Manager was not originally used to set the service account.

## 3.7 Ensure the SQL Server’s Full-Text Service Account is Not an Administrator (Manual)

Level: L1

In the case where LocalSystem is used, use SQL Server Configuration Manager to
change to a less privileged account. Otherwise, remove the account or service SID from
the Administrators group. You may need to run the SQL Server Configuration
Manager if underlying permissions had been changed or if SQL Server Configuration
Manager was not originally used to set the service account.

## 3.8 Ensure only the default permissions specified by Microsoft are granted to the public server role (Automated)

Level: L1

1. Add the extraneous permissions found in the Audit query results to the specific
logins to user-defined server roles which require the access.
2. Revoke the \<permission_name\> from the public role as shown below

```text
USE [master]
GO
REVOKE <permission_name> FROM public;
GO
```

## 3.9 Ensure Windows BUILTIN groups are not SQL Logins (Automated)

Level: L1

1. For each BUILTIN login, if needed create a more restrictive AD group containing
only the required user accounts.
2. Add the AD group or individual Windows accounts as a SQL Server login and
grant it the permissions required.
3. Drop the BUILTIN login using the syntax below after replacing \<name\> in
[BUILTIN\\<name\>].

```text
USE [master]
GO
DROP LOGIN [BUILTIN\<name>]
GO
```

## 3.10 Ensure Windows local groups are not SQL Logins (Automated)

Level: L1

1. For each LocalGroupName login, if needed create an equivalent AD group
containing only the required user accounts.
2. Add the AD group or individual Windows accounts as a SQL Server login and
grant it the permissions required.
3. Drop the LocalGroupName login using the syntax below after replacing
\<name\>.

```text
USE [master]
GO
DROP LOGIN [<name>]
GO
```

## 3.11 Ensure the public role in the msdb database is not granted access to SQL Agent proxies (Automated)

Level: L1

1. Ensure the required security principals are explicitly granted access to the proxy
(use sp_grant_login_to_proxy).
2. Revoke access to the \<proxyname\> from the public role.

```text
USE [msdb]
GO
EXEC dbo.sp_revoke_login_from_proxy @name = N'public', @proxy_name = N'<proxyname>';
GO
```

## 3.12 Ensure the 'SYSADMIN' Role is Limited to Administrative or Built-in Accounts (Manual)

Level: L1

Remove any un-allowed SQL Server accounts which are granted SYSADMIN role using
this query:

```text
ALTER ROLE SYSADMIN DROP MEMBER <account>;
```

## 3.13 Ensure no admin role membership in MSDB database (Automated)

Level: L1

```text
USE [msdb]
GO
ALTER ROLE [db_owner] DROP MEMBER <username>;
```

## 3.14 Ensure 'Control Server' permission is not granted (Manual)

Level: L1

Remove any un-allowed SQL Server accounts which are granted Control Server using
this query:

```text
use [master] GO REVOKE CONTROL SERVER FROM [%login%]
```

## 3.15 Ensure access to 'sp_invoke_external_rest_endpoint' is limited to trusted accounts only (Manual)

Level: L1

Remove any un-allowed accounts which are granted the privilege to execute the stored
procedure by using this query:

```text
REVOKE EXECUTE ON OBJECT::sys.sp_invoke_external_rest_endpoint FROM [%accountName%];
```

## 4.1 Ensure 'MUST_CHANGE' Option is set to 'ON' for All SQL Authenticated Logins (Manual)

Level: L1

Set the MUST_CHANGE option for SQL Authenticated logins when creating a login
initially:

```text
CREATE LOGIN <login_name> WITH PASSWORD = '<password_value>' MUST_CHANGE, CHECK_EXPIRATION = ON, CHECK_POLICY = ON;
```

Set the MUST_CHANGE option for SQL Authenticated logins when resetting a password:

```text
ALTER LOGIN <login_name> WITH PASSWORD = '<new_password_value>' MUST_CHANGE;
```

## 4.2 Ensure 'CHECK_EXPIRATION' Option is set to 'ON' for All SQL Authenticated Logins Within the Sysadmin Role (Automated)

Level: L1

For each \<login_name\> found by the Audit Procedure, execute the following T-SQL
statement:

```text
ALTER LOGIN [<login_name>] WITH CHECK_EXPIRATION = ON;
```

## 4.3 Ensure 'CHECK_POLICY' Option is set to 'ON' for All SQL Authenticated Logins (Automated)

Level: L1

For each \<login_name\> found by the Audit Procedure, execute the following T-SQL
statement:

```text
ALTER LOGIN [<login_name>] WITH CHECK_POLICY = ON;
```

Note: In the case of AWS RDS do not perform this remediation for the Master account.

## 5.1 Ensure 'Maximum number of error log files' is set to greater than or equal to '12' (Automated)

Level: L1

Adjust the number of logs to prevent data loss. The default value of 6 may be
insufficient for a production environment. Perform either the GUI or T-SQL method
shown:
GUI Method
1. Open SQL Server Management Studio.
2. Open Object Explorer and connect to the target instance.
3. Navigate to the Management tab in Object Explorer and expand. Right click on
the SQL Server Logs file and select Configure
4. Check the Limit the number of error log files before they are recycled
5. Set the Maximum number of error log files to greater than or equal to 12
T-SQL Method
Run the following T-SQL to change the number of error log files, replace
\<NumberGreaterThan11\> with your desired number of error log files:

```text
EXEC master.sys.xp_instance_regwrite
N'HKEY_LOCAL_MACHINE',
N'Software\Microsoft\MSSQLServer\MSSQLServer',
N'NumErrorLogs',
REG_DWORD,
<NumberGreaterThan11>;
```

## 5.2 Ensure 'Default Trace Enabled' Server Configuration Option is set to '1' (Automated)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'default trace enabled', 1;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 5.3 Ensure 'Login Auditing' is set to 'failed logins' (Automated)

Level: L1

Perform either the GUI or T-SQL method shown:
GUI Method
1. Open SQL Server Management Studio.
2. Right click the target instance and select Properties and navigate to the
Security tab.
3. Select the option Failed logins only under the Login Auditing section and click
OK.
4. Restart the SQL Server instance.
T-SQL Method
1. Run:

```text
EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'AuditLevel', REG_DWORD, 2
```

2. Restart the SQL Server instance.

## 5.4 Ensure 'SQL Server Audit' is set to capture both 'failed' and 'successful logins' (Automated)

Level: L1

For AWS RDS Instances, please refer to the documentation for configuring SQL Server
Audit here: SQL Server Audit
Perform either the GUI or T-SQL method shown:
GUI Method
1. Expand the SQL Server in Object Explorer.
2. Expand the Security Folder
3. Right-click on the Audits folder and choose New Audit...
4. Specify a name for the Server Audit.
5. Specify the audit destination details and then click OK to save the Server Audit.
6. Right-click on Server Audit Specifications and choose New Server Audit
Specification...
7. Name the Server Audit Specification
8. Select the just created Server Audit in the Audit drop-down selection.
9. Click the drop-down under Audit Action Type and select
AUDIT_CHANGE_GROUP.
10. Click the new drop-down Audit Action Type and select FAILED_LOGIN_GROUP.
11. Click the new drop-down under Audit Action Type and select
SUCCESSFUL_LOGIN_GROUP.
12. Click the new drop-down under Audit Action Type and select
DATABASE_ROLE_MEMBER_CHANGE_GROUP.
13. Click the new drop-down under Audit Action Type and select
SERVER_ROLE_MEMBER_CHANGE_GROUP.
14. Click the new drop-down under Audit Action Type and select
SERVER_OPERATION_GROUP.
15. Click the new drop-down under Audit Action Type and select
SUCCESSFUL_DATABASE_AUTHENTICATION_GROUP.
16. Click the new drop-down under Audit Action Type and select
FAILED_DATABASE_AUTHENTICATION_GROUP.
17. Click OK to save the Server Audit Specification.
18. Right-click on the new Server Audit Specification and select Enable Server
Audit Specification.
19. Right-click on the new Server Audit and select Enable Server Audit.
T-SQL Method
Execute code similar to:

```text
USE [master]
GO
CREATE SERVER AUDIT TrackLogins
TO APPLICATION_LOG;
GO
CREATE SERVER AUDIT SPECIFICATION TrackAllLogins
FOR SERVER AUDIT TrackLogins
  ADD (FAILED_LOGIN_GROUP),
  ADD (SUCCESSFUL_LOGIN_GROUP),
  ADD (AUDIT_CHANGE_GROUP),
  ADD (DATABASE_ROLE_MEMBER_CHANGE_GROUP),
  ADD (SERVER_ROLE_MEMBER_CHANGE_GROUP),
  ADD (SERVER_OPERATION_GROUP),
  ADD (SUCCESSFUL_DATABASE_AUTHENTICATION_GROUP),
  ADD (FAILED_DATABASE_AUTHENTICATION_GROUP)
WITH (STATE = ON);
GO
ALTER SERVER AUDIT TrackLogins
WITH (STATE = ON);
GO
```

Note: If the write destination for the Audit object is to be the security event log, see the
Books Online topic Write SQL Server Audit Events to the Security Log and follow the
appropriate steps.

## 6.1 Ensure Database and Application User Input is Sanitized (Manual)

Level: L1

The following steps can be taken to remediate SQL injection vulnerabilities:
Review TSQL and application code for SQL Injection
Only permit minimally privileged accounts to send user input to the server
Minimize the risk of SQL injection attack by using parameterized commands and
stored procedures
Reject user input containing binary data, escape sequences, and comment
characters
Always validate user input and do not use it directly to build SQL statements

## 6.2 Ensure 'CLR Assembly Permission Set' is set to 'SAFE_ACCESS' for All CLR Assemblies (Automated)

Level: L1

```text
USE <database_name>;
GO
ALTER ASSEMBLY <assembly_name> WITH PERMISSION_SET = SAFE;
```

## 7.1 Ensure 'Symmetric Key encryption algorithm' is set to 'AES_128' or higher in non-system databases (Automated)

Level: L1

Refer to Microsoft SQL Server Books Online ALTER SYMMETRIC KEY entry:
https://docs.microsoft.com/en-us/sql/t-sql/statements/alter-symmetric-key-transact-sql

## 7.2 Ensure Asymmetric Key Size is set to 'greater than or equal to 2048' in non-system databases (Automated)

Level: L1

Refer to Microsoft SQL Server Books Online ALTER ASYMMETRIC KEY entry:
https://docs.microsoft.com/en-us/sql/t-sql/statements/alter-asymmetric-key-transact-sql

## 7.3 Ensure Database Backups are Encrypted (Automated)

Level: L2

SQL Server backups need to 'Back up to a new media set', not 'Back up to the existing
media set' in order to allow for encryption. The backup option to Encrypt Backup can
be implemented after a Certificate or Asymmetric key has been applied to the SQL
Server for this purpose.
Alternatively, encrypt the database with TDE. This automatically encrypts the backups
as well. See 7.5

## 7.4 Ensure Network Encryption is Configured and Enabled (Automated)

Level: L2

Refer to Microsoft SQL Server Encryption Documentation:
https://learn.microsoft.com/en-us/sql/relational-databases/security/encryption/sql-server-
encryption

## 7.5 Ensure Databases are Encrypted with TDE (Automated)

Level: L2

Implement TDE encryption on each user database with sensitive data.
More info on how to do this is available here: https://learn.microsoft.com/en-
us/sql/relational-databases/security/encryption/transparent-data-encryption

## 8.1 Ensure 'SQL Server Browser Service' is configured correctly (Manual)

Level: L1

Enable or disable the service as needed for your environment.
