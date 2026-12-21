# Remediation steps - CIS Microsoft SQL Server 2012 Database Engine Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Install the Latest SQL Server Service Packs and Hotfixes (Scored)

Level: L1

Identify the current version and patch level of your SQL Server instances and ensure they
contain the latest security fixes.  Make sure to test these fixes in your test environments
before updating production instances.
The most recent SQL Server patches can be found here:
Hotfixes and Cumulative updates: http://blogs.msdn.com/b/sqlreleaseservices/
Service Packs: http://support.microsoft.com/kb/968382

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

Run the following T-SQL command on clustered installations:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Remote admin connections', 1;
RECONFIGURE;
GO
EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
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

Execute the following statement against the database:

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

## 3.1 Revoke Execute on 'xp_availablemedia' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_availablemedia TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.2 Set the 'xp_cmdshell' option to disabled (Scored)

Level: L1

Run the following T-SQL command:

```text
EXECUTE sp_configure 'show advanced options', 1;
RECONFIGURE;
EXECUTE sp_configure 'Xp_cmdshell', 0;
RECONFIGURE; GO EXECUTE sp_configure 'show advanced options', 0;
RECONFIGURE;
```

## 3.3 Revoke Execute on 'xp_dirtree' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_dirtree TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.4 Revoke Execute on 'xp_enumgroups' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_enumgroups to PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.5 Revoke Execute on 'xp_fixeddrives' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_fixeddrives TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.6 Revoke Execute on 'xp_servicecontrol' to PUBLIC (Scored)

Level: L1

Revoke use by all general us

```text
REVOKE EXECUTE ON xp_servicecontrol TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure

## 3.7 Revoke Execute on 'xp_subdirs' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_subdirs TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.8 Revoke Execute on 'xp_regaddmultistring' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_regaddmultistring TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.9 Revoke Execute on 'xp_regdeletekey' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_regdeletekey TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.10 Revoke Execute on 'xp_regdeletevalue' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_regdeletevalue TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.11 Revoke Execute on 'xp_regenumvalues' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_regenumvalues TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.12 Revoke Execute on 'xp_regremovemultistring' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_regremovemultistring TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.13 Revoke Execute on 'xp_regwrite' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_regwrite TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 3.14 Revoke Execute on 'xp_regread' to PUBLIC (Scored)

Level: L1

Revoke use by all general users on the SQL Server machine:

```text
REVOKE EXECUTE ON xp_regread TO PUBLIC;
```

Note: Server logins within the sysadmin role will retain use of this procedure.

## 4.1 Set The 'Server Authentication' Property To Windows Authentication mode (Scored)

Level: L1

Perform the following steps:
1. Open SQL Server Management Studio.
2. Open the Object Explorer tab and connect to the target database instance.
3. Right click the instance name and select Properties.
4. Select the Security page from the left menu.
5. Set the Server authentication setting to Windows Authentication mode.

## 4.2 Revoke CONNECT permissions on the 'guest user' within all SQL Server databases excluding the master, msdb and tempdb (Scored)

Level: L1

The following code snippet revokes CONNECT permissions from the guest user in a
database:

```text
REVOKE CONNECT FROM guest;
```

## 4.3 Drop Orphaned Users From SQL Server Databases (Scored)

Level: L1

Run the following T-SQL query to remove an orphan user:

```text
DROP USER <username>;
```

## 5.1 Set the 'MUST_CHANGE' Option to ON for All SQL Authenticated Logins (Not Scored)

Level: L1

Set the MUST_CHANGE option for SQL Authenticated logins

```text
ALTER LOGIN login_name WITH PASSWORD = password_value MUST_CHANGE;
```

## 5.2 Set the 'CHECK_EXPIRATION' Option to ON for All SQL Authenticated Logins Within the Sysadmin Role (Scored)

Level: not stated

```text
ALTER LOGIN [login_name] WITH CHECK_EXPIRATION = ON;
```

## 5.3 Set the 'CHECK_POLICY' Option to ON for All SQL Authenticated Logins (Scored)

Level: L1

```text
ALTER LOGIN [login_name] WITH CHECK_POLICY = ON;
```

## 6.1 Set the 'Maximum number of error log files' setting to greater than or equal to 12 (Not Scored)

Level: L1

Adjust the number of logs to prevent data loss. The default value of 6 may be insufficient
for a production environment.
1. Open SQL Server Management Studio.
2. Open Object Explorer and connect to the target instance.
3. Navigate to the Management tab in Object Explorer and expand. Right click on the
SQL Server Logs file and select Configure
4. Check the Limit the number of error log files before they are recycled
5. Set the Maximum number of error log files to greater than or equal to 12

## 6.2 Set the 'Default Trace Enabled' Server Configuration Option to 1 (Scored)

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

## 6.3 Set 'Login Auditing' to Both failed and successful logins (Not Scored)

Level: L1

Perform the following steps to set the level of auditing:
1. Open SQL Server Management Studio.
2. Right click the target instance and select Properties and navigate to the Security tab.
3. Select the option Both failed and successful logins under the "Login Auditing"
section and click OK.
4. Restart the SQL Server instance.

## 7.1 Sanitize Database and Application User Input (Not Scored)

Level: L1

The following steps can be taken to remediate SQL injection vulnerabilities:
 Review TSQL and application code for SQL Injection
 Only permit minimally privileged accounts to send user input to the server
 Minimize the risk of SQL injection attack by using parameterized commands and
stored procedures
 Reject user input containing binary data, escape sequences, and comment
characters
 Always validate user input and do not use it directly to build SQL statements

## 7.2 Set the 'CLR Assembly Permission Set' to SAFE_ACCESS for All CLR Assemblies (Scored)

Level: L1

```text
ALTER ASSEMBLY assembly_name WITH PERMISSION_SET = SAFE;
```
