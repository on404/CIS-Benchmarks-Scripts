# Remediation steps - CIS Microsoft SQL Server 2014 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Install the Latest SQL Server Service Packs and Hotfixes (Not Scored)

Level: L1

Identify the current version and patch level of your SQL Server instances and ensure they
contain the latest security fixes.  Make sure to test these fixes in your test environments
before updating production instances.
The most recent SQL Server patches can be found here:
 Hotfixes and Cumulative updates: http://blogs.msdn.com/b/sqlreleaseservices/
 Service Packs: https://support.microsoft.com/en-us/kb/2958069

## 1.2 Install on dedicated single-function member servers (Not Scored)

Level: L1

Uninstall excess tooling and/or remove unnecessary roles from the underlying operating
system.

## 2.1 Set the 'Ad Hoc Distributed Queries' Server Configuration Option to 0 (Scored)

Level: L1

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

## 2.2 Set the 'CLR Enabled' Server Configuration Option to 0 (Scored)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'clr enabled', 0;
RECONFIGURE;
```

## 2.3 Set the 'Cross DB Ownership Chaining' Server Configuration Option to 0 (Scored)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'Cross db ownership chaining', 0;
RECONFIGURE;
GO
```

## 2.4 Set the 'Database Mail XPs' Server Configuration Option to 0 (Scored)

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

## 2.5 Set the 'Ole Automation Procedures' Server Configuration Option to 0 (Scored)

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

## 2.6 Set the 'Remote Access' Server Configuration Option to 0 (Scored)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Remote access', 0;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 2.7 Set the 'Remote Admin Connections' Server Configuration Option to 0 (Scored)

Level: L1

Run the following T-SQL command on non-clustered installations:

```text
EXECUTE sp_configure 'Remote admin connections', 0;
RECONFIGURE;
GO
```

## 2.8 Set the 'Scan For Startup Procs' Server Configuration Option to 0 (Scored)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Scan for startup procs', 0;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 2.9 Set the 'Trustworthy' Database Property to Off (Scored)

Level: L1

Execute the following statement against the databases returned by the Audit Procedure:

```text
ALTER DATABASE <dbname>
SET TRUSTWORTHY OFF;
```

## 2.10 Disable Unnecessary SQL Server Protocols (Not Scored)

Level: L1

Open SQL Server Configuration Manager; go to the SQL Server Network
Configuration.  Ensure that only required protocols are enabled. Disable protocols not
necessary.

## 2.11 Configure SQL Server to use non-standard ports (Not Scored)

Level: L1

1. In SQL Server Configuration Manager, in the console pane, expand SQL Server
Network Configuration, expand Protocols for , and then double-click the TCP/IP or
VIA protocol
2. In the TCP/IP Properties dialog box, on the IP Addresses tab, several IP addresses
appear in the format IP1, IP2, up to IPAll. One of these is for the IP address of the
loopback adapter, 127.0.0.1. Additional IP addresses appear for each IP Address on
the computer
3. Change the TCP Port field from 1433 to another non-standard port or leave the TCP
Port field empty and set the TCP Dynamic Ports value to 0 to enable dynamic port
assignment and then click OK.
4. In the console pane, click SQL Server Services.
5. In the details pane, right-click SQL Server () and then click Restart, to stop and
restart SQL Server.

## 2.12 Set the 'Hide Instance' option to 'Yes' for Production SQL Server instances (Scored)

Level: L1

1. In SQL Server Configuration Manager, expand SQL Server Network Configuration,
right-click Protocols for \<server instance\>, and then select Properties.
2. On the Flags tab, in the Hide Instance box, select Yes, and then click OK to close the
dialog box. The change takes effect immediately for new connections.

## 2.13 Disable the 'sa' Login Account (Scored)

Level: L1

Execute the following query:

```text
ALTER LOGIN sa DISABLE;
```

## 2.14 Rename the 'sa' Login Account (Scored)

Level: L1

Replace the different_user value within the below syntax and execute rename the sa login.

```text
ALTER LOGIN sa WITH NAME = different_user;
```

## 2.15 Set the 'xp_cmdshell' Server Configuration Option to 0 (Scored)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Xp_cmdshell', 0;
RECONFIGURE; GO EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 2.16 Set AUTO_CLOSE OFF on contained databases (Scored)

Level: L1

Perform the following to establish the prescribed state for a given contained database:

```text
ALTER DATABASE <database_name> SET AUTO_CLOSE OFF;
```

## 2.17 Verify No Login Has the Name 'sa' (Scored)

Level: L1

Execute the following query:

```text
DROP LOGIN sa;
```

## 3.1 Set The 'Server Authentication' Property To Windows Authentication mode (Scored)

Level: L1

Perform the following steps:
1. Open SQL Server Management Studio.
2. Open the Object Explorer tab and connect to the target database instance.
3. Right click the instance name and select Properties.
4. Select the Security page from the left menu.
5. Set the Server authentication setting to Windows Authentication mode.

## 3.2 Revoke CONNECT permissions on the 'guest user' within all SQL Server databases excluding the master, msdb and tempdb (Scored)

Level: L1

The following code snippet revokes CONNECT permissions from the guest user in a
database:

```text
USE [database_name];
GO
REVOKE CONNECT FROM guest;
```

## 3.3 Drop Orphaned Users From SQL Server Databases (Scored)

Level: L1

Run the following T-SQL query to remove an orphan user:

```text
DROP USER <username>;
```

## 3.4 Do not use SQL Authentication in contained databases (Scored)

Level: L1

Leverage Windows Authentication.

## 4.1 Set the 'MUST_CHANGE' Option to ON for All SQL Authenticated Logins (Not Scored)

Level: L1

Set the MUST_CHANGE option for SQL Authenticated logins

```text
ALTER LOGIN login_name WITH PASSWORD = password_value MUST_CHANGE;
```

## 4.2 Set the 'CHECK_EXPIRATION' Option to ON for All SQL Authenticated Logins Within the Sysadmin Role (Scored)

Level: L1

```text
ALTER LOGIN [login_name] WITH CHECK_EXPIRATION = ON;
```

## 4.3 Set the 'CHECK_POLICY' Option to ON for All SQL Authenticated Logins (Scored)

Level: L1

```text
ALTER LOGIN [login_name] WITH CHECK_POLICY = ON;
```

## 5.1 Set the 'Maximum number of error log files' setting to greater than or equal to 12 (Not Scored)

Level: L1

Adjust the number of logs to prevent data loss. The default value of 6 may be insufficient
for a production environment.
1. Open SQL Server Management Studio.
2. Open Object Explorer and connect to the target instance.
3. Navigate to the Management tab in Object Explorer and expand. Right click on the
SQL Server Logs file and select Configure
4. Check the Limit the number of error log files before they are recycled
5. Set the Maximum number of error log files to greater than or equal to 12

## 5.2 Set the 'Default Trace Enabled' Server Configuration Option to 1 (Scored)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Default trace enabled', 1;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 5.3 Set 'Login Auditing' to failed logins (Not Scored)

Level: L1

Perform the following steps to set the level of auditing:
1. Open SQL Server Management Studio.
2. Right click the target instance and select Properties and navigate to the Security tab.
3. Select the option Failed logins only under the "Login Auditing" section and click
OK.
4. Restart the SQL Server instance.

## 5.4 Use SQL Server Audit to capture both failed and successful logins (Not Scored)

Level: L1

Via the SSMS GUI Interface:
1. Expand the SQL Server in Object Explorer.
2. Expand the Secuirty Folder
3. Right-click on the Audits folder and choose New Audit...
4. Specify a name for the Server Audit.
5. Specify the audit destination details and then click OK to save the Server Audit.
6. Right-click on Server Audit Specifications and choose New Server Audit
Specification...
7. Name the Server Audit Specification
8. Select the just created Server Audit in the Audit drop-down selection.
9. Click the drop down under Audit Action Type and select AUDIT_CHANGE_GROUP.
10. Click the new drop down under Audit Action Type and select
FAILED_LOGIN_GROUP.
11. Click the new drop down under Audit Action Type and select
SUCCESSFUL_LOGIN_GROUP.
12. Click OK to save the Server Audit Specification.
13. Right-click on the new Server Audit Specification and select Enable Server Audit
Specification.
14. Right-click on the new Server Audit and select Enable Server Audit.
Via T-SQL:
Execute code similar to:

```text
CREATE SERVER AUDIT TrackLogins
TO APPLICATION_LOG;
GO
CREATE SERVER AUDIT SPECIFICATION TrackAllLogins
FOR SERVER AUDIT TrackLogins
ADD (FAILED_LOGIN_GROUP),
ADD (SUCCESSFUL_LOGIN_GROUP),
ADD (AUDIT_CHANGE_GROUP)
WITH (STATE = ON);
GO
ALTER SERVER AUDIT TrackLogins
WITH (STATE = ON);
GO
```

Please note, if the write destination for the Audit object is to be the security event log, see
the Books Online topic Write SQL Server Audit Events to the Security Log and follow the
appropriate steps.

## 6.1 Sanitize Database and Application User Input (Not Scored)

Level: L1

The following steps can be taken to remediate SQL injection vulnerabilities:
 Review TSQL and application code for SQL Injection
 Only permit minimally privileged accounts to send user input to the server
 Minimize the risk of SQL injection attack by using parameterized commands and
stored procedures
 Reject user input containing binary data, escape sequences, and comment
characters
 Always validate user input and do not use it directly to build SQL statements

## 6.2 Set the 'CLR Assembly Permission Set' to SAFE_ACCESS for All CLR Assemblies (Scored)

Level: L1

ALTER ASSEMBLY assembly_name WITH PERMISSION_SET = SAFE;

## 7.1 Ensure Symmetric Key encryption algorithm is AES_128 or higher in non-system databases (Scored)

Level: L1

Refer to Microsoft SQL Server Books Online ALTER SYMMETRIC KEY entry:
http://msdn.microsoft.com/en-US/library/ms189440.aspx

## 7.2 Ensure asymmetric key size is greater than or equal to 2048 in non- system databases (Scored)

Level: L1

Refer to Microsoft SQL Server Books Online ALTER ASYMMETRIC KEY entry:
http://msdn.microsoft.com/en-us/library/ms187311.aspx

## 8.1 SQL Server Browser Service (Not Scored)

Level: L1

[This section intentionally left blank.]
