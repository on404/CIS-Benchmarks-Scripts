# Remediation steps - CIS Microsoft SQL Server 2022 Instance STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 SQLI-22-003600 SQL Server must limit the number of concurrent sessions to an organization-defined number per user for all accounts and/or account types. (Manual)

Level: CAT II

If a trigger consumes too much CPU, an example alternative method for limiting the
concurrent users is setting the max connection limit on SQL Server.
In SQL Server Management Studio's Object Explorer tree, right-click on the Server
Name \>\> Properties \>\> Connections Tab \>\> Set the Maximum Number of Concurrent
Connections to a value other than 0 (0 = unlimited), and document it.
OR
Run the query:

```text
EXEC sys.sp_configure N'user connections','5000' /* this is an example max limit */
GO
RECONFIGURE WITH OVERRIDE
GO
```

Restart SQL Server for the setting to take effect.
Reference: https://learn.microsoft.com/en-us/sql/database-engine/configure-
windows/configure-the-user-connections-server-configuration-option?
Otherwise, establish the limit(s) appropriate to the type(s) of user account accessing the
SQL Server instance, and record them in the system documentation. Implement one or
more logon triggers to enforce the limit(s), without exposing the dynamic management
views to general users.
Example script:

```text
CREATE TRIGGER SQL_STIG_Connection_Limit
ON ALL SERVER WITH EXECUTE AS 'renamed_sa' /*Make sure to use the renamed SA account here*/
FOR LOGON
AS
BEGIN
If (Select COUNT(1) from sys.dm_exec_sessions WHERE is_user_process = 1 AND original_login_name = ORIGINAL_LOGIN() ) >
  (CASE ORIGINAL_LOGIN()
              WHEN 'domain/ima.dba' THEN 150    /*this is a busy DBA's domain account */
              WHEN 'application1_login' THEN 6  /* this is a SQL login for an application */
              WHEN 'application2_login' THEN 20 /* this is a SQL login for another application */
              …
              ELSE 1 /* All unspecified users are restricted to a single login */
  END)
              BEGIN
                             PRINT 'The login [' + ORIGINAL_LOGIN() + '] has exceeded its concurrent session limit.'
                             ROLLBACK;
              END
END;
```

Reference: https://msdn.microsoft.com/en-us/library/ms189799.aspx

## 1.2 SQLI-22-003700 SQL Server must integrate with an organization-level authentication/access mechanism providing account management and automation for all users, groups, roles, and any other principals. (Automated)

Level: CAT I

If mixed mode is required, document the need and justification; describe the measures
taken to ensure the use of SQL Server authentication is kept to a minimum; describe
the measures taken to safeguard passwords; and list or describe the SQL Logins used.
Documentation must be approved by the ISSO/ISSM.
If mixed mode is not required, disable it as follows:
1. In the SSMS Object Explorer, right-click on the server instance.
2. Select Properties \>\> Security page.
3. Click the radio button for "Windows Authentication Mode".
4. Click "OK".
5. Restart the SQL Server instance.
OR
Run the statement:

```text
USE [master]
EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 2
GO
```

Restart the SQL Server instance.
For each account being managed by SQL Server but not requiring it, drop or disable the
SQL Login. Replace it with an appropriately configured account, as needed.
To drop or disable a login in the SSMS Object Explorer, navigate to "Security Logins".
Right-click on the login name and click "Delete" or "Disable".
To drop or disable a login by using a query:

```text
USE master;
DROP LOGIN login_name;
ALTER LOGIN login_name DISABLE;
```

Dropping a login does not delete the equivalent database user(s). There may be more
than one database containing a user mapped to the login. Drop the user(s) unless still
needed.
To drop a user in the SSMS Object Explorer: Navigate to Databases \>\> Security Users.
Right-click on the username. Click "Delete".
To drop a user via a query:

```text
USE database_name;
DROP USER <user_name>;
```

## 1.3 SQLI-22-003800 SQL Server must be configured to use the most-secure authentication method available. (Manual)

Level: CAT I

Ensure Service Principal Names (SPNs) are properly registered for the SQL Server
instance.
Use the Microsoft Kerberos Configuration Manager to review Kerberos configuration
issues for a given SQL Server instance.
https://www.microsoft.com/en-us/download/details.aspx?id=39046
Alternatively, SPNs for SQL Server can be manually registered.
For other connections that support Kerberos the SPN is registered in the format
MSSQLSvc/\<FQDN\>/\<instancename\> for a named instance. The format for registering
the default instance is MSSQLSvc/\<FQDN\>.
Using an account with permissions to register SPNs, issue the following commands
from a command-prompt:
setspn -S MSSQLSvc/\<Fully Qualified Domain Name\> \<Service Account\> setspn -S
MSSQLSvc/\<Fully Qualified Domain Name\>:\<TCP Port\> \<Service Account\> For a
named instance, use: setspn -S MSSQLSvc/\<FQDN\>:\<instancename\> \<Service
Account\> setspn -S MSSQLSvc/\<FQDN\>:\<TCP Port\> \<Service Account\>
Restart the SQL Server instance.
More information regarding this process is available at https://docs.microsoft.com/en-
us/sql/database-engine/configure-windows/register-a-service-principal-name-for-
kerberos-connections#Manual.

## 1.4 SQLI-22-003900 SQL Server must enforce approved authorizations for logical access to information and system resources in accordance with applicable access control policies. (Manual)

Level: CAT I

Use GRANT, REVOKE, DENY, ALTER SERVER ROLE … ADD MEMBER … and/or
ALTER SERVER ROLE …. DROP MEMBER statements to add and remove
permissions on server-level securables, bringing them into line with the documented
requirements.

## 1.5 SQLI-22-004000 SQL Server must protect against a user falsely repudiating by ensuring all accounts are individual, unique, and not shared. (Manual)

Level: CAT II

Remove user-accessible shared accounts and use individual user IDs.
Build/configure applications to ensure successful individual authentication prior to
shared account access.
Ensure each user's identity is received and used in audit data in all relevant
circumstances.
Design, develop, and implement a method to log use of any account to which more than
one person has access. Restrict interactive access to shared accounts to the fewest
persons possible.

## 1.6 SQLI-22-004100 SQL Server must protect against a user falsely repudiating by ensuring the NT AUTHORITY SYSTEM account is not used for administration. (Manual)

Level: CAT II

Remove permissions that were identified as not allowed in the check content.

```text
USE Master;
REVOKE <Permission> TO [NT AUTHORITY\SYSTEM]
GO
```

To grant permissions to services or applications, use the Service SID of the service or a
domain service account.

## 1.7 SQLI-22-004200 SQL Server must protect against a user falsely repudiating by ensuring only clearly unique Active Directory user accounts can connect to the instance. (Manual)

Level: CAT II

Remove all logins that were returned in the check content.

## 1.8 SQLI-22-004250 SQL Server must protect against a user falsely repudiating by ensuring that only clearly unique Active Directory user accounts can connect to the database. (Manual)

Level: CAT II

Ensure all logins are uniquely identifiable and authenticate all users who log on to the
system. This likely would be done via a combination of Active Directory with unique
accounts and the SQL Server by ensuring mapping to individual accounts. Verify server
documentation to ensure accounts are documented and unique.
Remove any undocumented accounts or shared accounts that cannot be individually
authenticated.

## 1.9 SQLI-22-004300 SQL Server must be configured to generate audit records for DOD-defined auditable events within all DBMS/database components. (Manual)

Level: CAT II

Add all required audit events to the STIG-compliant audit specification server
documentation.

## 1.10 SQLI-22-004400 SQL Server must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)

Level: CAT II

Create a server role specifically for audit maintainers and give it permission to maintain
audits without granting it unnecessary permissions (the role name used here is an
example; other names may be used):

```text
CREATE SERVER ROLE SERVER_AUDIT_MAINTAINERS;
GO
GRANT ALTER ANY SERVER AUDIT TO SERVER_AUDIT_MAINTAINERS;
GO
```

Use REVOKE and/or DENY and/or ALTER SERVER ROLE ... DROP MEMBER ...
statements to remove the ALTER ANY SERVER AUDIT permission from all logins.
Then, for each authorized login, run the statement:

```text
ALTER SERVER ROLE SERVER_AUDIT_MAINTAINERS ADD MEMBER;
GO
```

Use REVOKE and/or DENY and/or ALTER SERVER ROLE ... DROP MEMBER ...
statements to remove CONTROL SERVER, ALTER ANY DATABASE and CREATE
ANY DATABASE permissions from logins that do not need them.

## 1.11 SQLI-22-004600 SQL Server must generate audit records when attempts to access privileges, categorized information, and security objects occur. (Manual)

Level: CAT II

Deploy an audit to log when attempts to access privileges, categorized information,
security objects, and any other specific objects occur.
Refer to the supplemental file "SQL 2022 Audit.sql".

## 1.12 SQLI-22-004700 SQL Server must initiate session auditing upon startup. (Automated)

Level: CAT II

Configure the SQL audit(s) to automatically start during system startup.

```text
ALTER SERVER AUDIT [<Server Audit Name>] WITH STATE = ON
```

Execute the following:

```text
SELECT name AS 'Audit Name',
  status_desc AS 'Audit Status',
  audit_file_path AS 'Current Audit File'
FROM sys.dm_server_audit_status
WHERE status_desc = 'STARTED'
```

Ensure the SQL STIG Audit is configured to initiate session auditing upon startup.

## 1.13 SQLI-22-005500 SQL Server must include additional, more detailed, organization-defined information in the audit records for audit events identified by type, location, or subject. (Manual)

Level: CAT II

Design and deploy an audit that captures all auditable events and data items. In the
event a third-party tool is used for auditing, it must contain all the required information,
including but not limited to, events, type, location, subject, date and time, and by whom
the change occurred.
Implement additional custom audits to capture the additional organizational required
information.

## 1.14 SQLI-22-005900 The audit information produced by SQL Server must be protected from unauthorized access, modification, and deletion. (Manual)

Level: CAT II

Modify audit file permissions to meet the requirement to protect against unauthorized
access.
Application event log and security log permissions are covered in the Windows Server
STIGs. Reference these depending on the OS in use.
Navigate to audit folder location(s) using a command prompt or Windows Explorer.
Right-click the file and click "Properties".
On the Security tab, modify the security permissions to:
Administrator (read)
Users (none)
Audit Administrator(Full Control)
Auditors group (Read)
SQL Server Service SID OR Service Account (Full Control) [Notes 1, 2]
SQL Server SQL Agent Service SID OR Service Account, if SQL Server Agent is in use.
(Read, Execute, Write) [Notes 1, 2]
Note 1: It is highly advisable to use a separate account for each service. When installing
SQL Server in single-server mode, users can opt to have these provisioned for them.
These automatically generated accounts are referred to as virtual accounts. Each virtual
account has an equivalent Service SID with the same name. The installer also creates
an equivalent SQL Server login, also with the same name. Applying folder and file
permissions to Service SIDs rather than to domain accounts or local computer accounts
provides tighter control, because these permissions are available only to the specific
service when it is running and not in any other context. However, when using failover
clustering, a domain account must be specified at installation, rather than a virtual
account. For more on this topic, refer to http://msdn.microsoft.com/en-
us/library/ms143504(v=sql.130).aspx.
Note 2: Tips for adding a service SID/virtual account to a folder's permission list:
1. In Windows Explorer, right-click the folder and select "Properties".
2. Select the "Security" tab.
3. Click "Edit".
4. Click "Add".
5. Click "Locations".
6. Select the computer name.
7. Search for the name.
7.a. SQL Server Service
7.a.i. Type "NT SERVICE\MSSQL" and click "Check Names". (This is the first 16
characters of the name. At least one character must follow "NT SERVICE"; this
will present with a list of all matches. If the full, correct name was typed, step
7.a.ii is bypassed.)
7.a.ii. Select the "MSSQL$" user and click "OK". 7.b. SQL Agent Service
7.b.i. Type "NT SERVICE\SQL" and click "Check Names". 7.b.ii. Select the
"SQLAgent$" user and click "OK".
8. Click "OK".
9. Permission like a normal user from here.

## 1.15 SQLI-22-006300 SQL Server must protect its audit configuration from authorized and unauthorized access and modification. (Manual)

Level: CAT II

Remove audit-related permissions from individuals and roles not authorized to have
them.

```text
USE master;
DENY [ALTER ANY SERVER AUDIT] TO [User];
GO
```

## 1.16 SQLI-22-006500 SQL Server must limit privileges to change software modules and links to software external to SQL Server. (Manual)

Level: CAT II

Change the ownership of all shared software libraries on disk to the authorized account.
Remove any modify permissions granted to unauthorized users or groups.

## 1.17 SQLI-22-006600 SQL Server must limit privileges to change software modules, to include stored procedures, functions and triggers, and links to software external to SQL Server. (Manual)

Level: CAT II

Implement and document a process by which changes made to software libraries are
monitored and alerted. A PowerShell based hashing solution is one such process. The
Get-FileHash command can be used to compute the SHA-2 hash of one or more files.
For more information, refer to the following link: https://msdn.microsoft.com/en-
us/powershell/reference/5.1/microsoft.powershell.utility/get-filehash
Using the Export-Clixml command, a baseline can be established and exported to a file:
https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/export-
clixml?view=powershell-7.5
Using the Compare-Object command, a comparison of the latest baseline versus the
original baseline can expose the differences: https://learn.microsoft.com/en-us/previous-
versions/windows/it-pro/windows-powershell-
1.0/ee156812(v=technet.10)?redirectedfrom=MSDN

## 1.18 SQLI-22-006700 SQL Server software installation account must be restricted to authorized users. (Manual)

Level: CAT I

From a command prompt, open lusrmgr.msc. Navigate to "Users" and right-click
"Individual User". Select "Properties", then "Member Of".
Configure SQL Server and OS settings and access controls to restrict user access to
objects and data that the user is authorized to view/use.

## 1.19 SQLI-22-006800 Database software, including DBMS configuration files, must be stored in dedicated directories, separate from the host OS and other applications. (Manual)

Level: CAT II

Reinstall SQL Server application components using dedicated directories that are
separate from the operating system.
Relocate or reinstall other application software that currently shares directories with
SQL Server components separate from the operating system and/or temporary storage.

## 1.20 SQLI-22-006900 Default demonstration and sample databases, database objects, and applications must be removed. (Manual)

Level: CAT II

Remove all demonstration or sample databases from production instances.

## 1.21 SQLI-22-007000 Unused database components, DBMS software, and database objects must be removed. (Manual)

Level: CAT II

Remove all features that are not required.

## 1.22 SQLI-22-007200 Access to xp_cmdshell must be disabled unless specifically required and approved. (Manual)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not approved.
To disable the use of xp_cmdshell, from the query prompt:

```text
EXEC SP_CONFIGURE 'show advanced options', 1;
RECONFIGURE WITH OVERRIDE;
EXEC SP_CONFIGURE 'xp_cmdshell', 0;
RECONFIGURE WITH OVERRIDE;
EXEC SP_CONFIGURE 'show advanced options', 0;
RECONFIGURE WITH OVERRIDE;
```

## 1.23 SQLI-22-007300 Access to common language runtime (CLR) code must be disabled or restricted unless specifically required and approved. (Automated)

Level: CAT II

Disable use of or remove any CLR code that is not authorized.
To disable the use of CLR, from the query prompt:

```text
EXEC SP_CONFIGURE 'clr enabled', 0;
RECONFIGURE WITH OVERRIDE;
```

For any approved CLR code with Unsafe or External permissions, use the ALTER
ASSEMBLY to change the permission set for the assembly and ensure a certificate is
configured.

## 1.24 SQLI-22-007400 Access to nonstandard, extended stored procedures must be disabled or restricted, unless specifically required and approved. (Manual)

Level: CAT II

Remove any nonstandard extended stored procedures that are not documented and
approved using the following:

```text
sp_dropextendedproc 'proc name'
```

## 1.25 SQLI-22-007500 Access to linked servers must be disabled or restricted, unless specifically required and approved. (Automated)

Level: CAT II

Remove any linked servers and all associated logins that are not authorized.
To remove a linked server and all associated logins run the following:

```text
sp_dropserver 'LinkedServerName', 'droplogins';
```

To remove a login from a linked server run the following:

```text
EXEC sp_droplinkedsrvlogin 'LoginName', NULL;
```

## 1.26 SQLI-22-007600 SQL Server must be configured to prohibit or restrict the use of organization-defined protocols as defined in the Ports, Protocols, and Services Management (PPSM) Category Assurance List (CAL) and vulnerability assessments. (Manual)

Level: CAT II

Navigate to SQL Server Configuration Manager \>\> SQL Server Network Configuration
\>\> Protocols, then right-click on each listed protocol that is enabled but not authorized
and select "Disable".

## 1.27 SQLI-22-007700 SQL Server must be configured to prohibit or restrict the use of organization-defined ports, as defined in the Ports, Protocols, and Services Management (PPSM) Category Assurance List (CAL) and vulnerability assessments. (Manual)

Level: CAT II

Use SQL Server Configuration to change the ports used by SQL Server to comply with
PPSM guidance, or document the need for other ports, and obtain written approval.
Close ports no longer needed.

## 1.28 SQLI-22-007800 SQL Server must uniquely identify and authenticate users (or processes acting on behalf of organizational users). (Manual)

Level: CAT II

Remove all shared accounts and computer accounts.
To remove users, run the following command for each user:

```text
DROP USER [ IF EXISTS ] <user_name>;
```

## 1.29 SQLI-22-007900 If DBMS authentication using passwords is employed, SQL Server must enforce the DOD standards for password complexity and lifetime. (Automated)

Level: CAT I

Ensure check of policy and expiration are enforced when SQL logins are created.
Use the command below to set CHECK_EXPIRATION and CHECK_POLICY for any
login found to be noncompliant:

```text
ALTER LOGIN [LoginnameHere] WITH CHECK_EXPIRATION=ON;
ALTER LOGIN [LoginNameHere] WITH CHECK_POLICY=ON;
```

New SQL authenticated logins must be created with CHECK_EXPIRATION and
CHECK_POLICY set to ON.

```text
CREATE LOGIN [LoginNameHere]  WITH PASSWORD = 'ComplexPasswordHere', CHECK_EXPIRATION = ON, CHECK_POLICY = ON;
```

## 1.30 SQLI-22-008000 Contained databases must use Windows principals. (Manual)

Level: CAT I

Configure SQL Server contained databases to have users originating from Microsoft
Entra (Azure Active Directory) principals. Remove any users not created from Microsoft
Entra principals.
Reference Contained Databases: https://learn.microsoft.com/en-us/sql/relational-
databases/databases/contained-databases?

## 1.31 SQLI-22-008200 If passwords are used for authentication, SQL Server must transmit only encrypted representations of passwords. (Manual)

Level: CAT I

Configure SQL Server to encrypt authentication data for remote connections using
DOD-approved cryptography.
Deploy encryption to the SQL Server Network Connections.
From the search bar, open SQL Server Configuration Manager by typing "SQL Server
2022 Configuration Manager" and pressing "ENTER".
Navigate to SQL Server Configuration Manager \>\> SQL Server Network Configuration.
Right-click on "Protocols for", where there is a placeholder for the SQL Server instance
name, and click on "Properties".
In the "Protocols for Properties" dialog box, on the "Certificate" tab, select the DOD
certificate from the drop down for the Certificate box, and then click "OK". On the
"Flags" tab, in the "ForceEncryption" box, select "Yes", and then click "OK" to close the
dialog box. Then restart the SQL Server service.
For clustered instances install the certificate after setting "Force Encryption" to "Yes" in
SQL Server Configuration Manager.
1. Navigate to the certificate store where the FQDN certificate is stored, by typing
"Manage computer certificates" in the search bar and pressing "ENTER".
2. On the "Properties" page for the certificate, go to the "Details" tab and copy the
"thumbprint" value of the certificate to a "Notepad" window.
3. Remove the spaces between the hex characters in the "thumbprint" value in
Notepad.
4. Start regedit, navigate to the following registry key, and copy the value from step
2: HKLM\SOFTWARE\Microsoft\Microsoft SQL
Server\<instance\>\MSSQLServer\SuperSocketNetLib\Certificate.
5. If the SQL virtual server is currently on this node, failover to another node in the
cluster, and then reboot the node where the registry change occurred.
6. Repeat this procedure on all the nodes. Configure SQL Server to encrypt
authentication data for remote connections using DOD-approved cryptography.
Deploy encryption to the SQL Server Network Connections.

## 1.32 SQLI-22-008300 Confidentiality of information during transmission must be controlled through the use of an approved TLS version. (Manual)

Level: CAT I

Important Note: Incorrectly modifying the Windows Registry can result in serious system
errors. Before making any modifications, ensure there is a recent backup of the system
and registry settings.
Access the SQL Server. Access an administrator command prompt. Type "regedit" to
launch the Registry Editor.
Enable TLS 1.2:
1. Navigate to the path
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Proto
cols.
a. If the "TLS 1.2" key does not exist, right-click "Protocols". b. Click "New". c.
Click "Key". d. Type the name "TLS 1.2".
2. Navigate to the "TLS 1.2" subkey.
a. If the subkey "Client" does not exist, right-click "TLS 1.2". b. Click "New". c.
Click "Key". d. Type the name "Client". e. Repeat steps A-D for the "Server"
subkey.
3. Navigate to the "Client" subkey.
a. If the value "Enabled" does not exist, right-click on "Client". b. Click "New". c.
Click "DWORD". d. Enter "Enabled" as the name. e. Repeat steps A-D for the
value "DisabledByDefault".
4. Double-click "Enabled".
5. In Value Data, enter "1".
6. Click "OK".
7. Double-click "DisabledByDefault".
8. In Value Data, enter "0".
9. Click "OK".
10. Repeat steps 3-9 for the "Server" subkey.
Disable unwanted SSL/TLS protocol versions:
1. Navigate to the path
HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Proto
cols.
a. If the "TLS 1.0" key does not exist, right-click "Protocols". b. Click "New". c.
Click "Key". d. Type the name "TLS 1.0".
2. Navigate to the "TLS 1.0" subkey.
a. If the subkey "Client" does not exist, right-click "TLS 1.0". b. Click "New". c.
Click "Key". d. Type the name "Client". e. Repeat steps A-D for the "Server"
subkey.
3. Navigate to the "Client" subkey.
a. If the value "Enabled" does not exist, right-click on "Client". b. Click "New". c.
Click "DWORD". d. Enter "Enabled" as the name. e. Repeat steps A-D for the
value "DisabledByDefault".
4. Double-click "Enabled".
5. In Value Data, enter "0".
6. Click "OK".
7. Double-click "DisabledByDefault".
8. In Value Data, enter "1".
9. Click "OK".
10. Repeat steps 3-9 for the "Server" subkey.
11. Repeat steps 1-10 for "TLS 1.1", "SSL 2.0", and "SSL 3.0".

## 1.33 SQLI-22-008700 SQL Server must use NIST FIPS 140-2 or 140-3 validated cryptographic operations for encryption, hashing, and signing. (Manual)

Level: CAT I

Configure Windows to require the use of FIPS compliant algorithms for the unclassified
information that requires it.
1. Click "Start".
2. Type "Local Security Policy".
3. Press "Enter".
4. Expand "Local Policies".
5. Select "Security Options".
6. Locate "System Cryptography: Use FIPS compliant algorithms for encryption,
hashing, and signing".
7. Change the Setting option to "Enabled".
8. Restart Windows.

## 1.34 SQLI-22-009500 SQL Server must protect the confidentiality and integrity of all information at rest. (Automated)

Level: CAT I

Apply appropriate controls to protect the confidentiality and integrity of data on a
secondary device. Where encryption is required, this can be done by full-disk encryption
or by database encryption.
To enable database encryption, create a master key, create a database encryption key,
protect it by using mechanisms tied to the master key, and then turn encryption on.
Implement physical security measures, operating system access control lists, and
organizational controls appropriate to the sensitivity level of the data in the database(s).

## 1.35 SQLI-22-009600 The Service Master Key must be backed up and stored in a secure location that is not on the SQL Server. (Manual)

Level: CAT I

Document and implement procedures to safely back up and store the Service Master
Key in a secure location that is not on the SQL Server. In the procedures, include
methods to establish evidence of backup and storage, and careful, restricted access
and restoration of the Service Master Key.

```text
BACKUP SERVICE MASTER KEY TO FILE = 'path_to_file'
ENCRYPTION BY PASSWORD = 'password';
```

As this requires a password, take care to ensure it is not exposed to unauthorized
persons or stored as plain text.

## 1.36 SQLI-22-009700 The Master Key must be backed up and stored in a secure location that is not on the SQL Server. (Manual)

Level: CAT I

Document and implement procedures to safely back up and store the Master Key in a
secure location that is not on the SQL Server. Include in the procedures methods to
establish evidence of backup and storage, and careful, restricted access and restoration
of the Master Key.

```text
BACKUP MASTER KEY TO FILE = 'path_to_file'
ENCRYPTION BY PASSWORD = 'password';
```

As this requires a password, take care to ensure it is not exposed to unauthorized
persons or stored as plain text.

## 1.37 SQLI-22-009800 SQL Server must prevent unauthorized and unintended information transfer via shared system resources. (Automated)

Level: CAT II

Configure SQL Server to effectively protect the private resources of one process or user
from unauthorized access by another process or user.
To enable the use of [Common Criteria Compliance], from the query prompt:

```text
EXEC SP_CONFIGURE 'show advanced options', 1;
RECONFIGURE WITH OVERRIDE;
EXEC SP_CONFIGURE 'common criteria compliance enabled', 1;
RECONFIGURE WITH OVERRIDE;
EXEC SP_CONFIGURE 'show advanced options', 0;
RECONFIGURE WITH OVERRIDE;
```

## 1.38 SQLI-22-009900 SQL Server must prevent unauthorized and unintended information transfer via Instant File Initialization (IFI). (Manual)

Level: CAT II

If IFI is not documented as being required, disable instant file initialization for the
instance of SQL Server by removing the SQL Service SID and/or service account from
the "Perform volume maintenance tasks" local rights assignment.
To grant an account the "Perform volume maintenance tasks" permission:
1. On the computer where the data file will be created, open the Local Security
Policy application (secpol.msc).
2. In the left pane, expand "Local Policies" then select "User Rights Assignment".
3. In the right pane, double-click "Perform volume maintenance tasks".
4. Select "Add User or Group" and add the SQL Server service account.
5. Select "Apply", then close all Local Security Policy dialog boxes.
6. Restart the SQL Server service.
7. Check the SQL Server error log at startup.

## 1.39 SQLI-22-010000 Access to database files must be limited to relevant processes and to authorized, administrative users. (Manual)

Level: CAT II

Remove any unauthorized permission grants from SQL Server data, log, and backup
directories.
1. On the "Security" tab, highlight the user entry.
2. Click "Remove".

## 1.40 SQLI-22-010010 SQL Server and associated applications must reserve the use of dynamic code execution for situations that require it. (Manual)

Level: CAT II

Where dynamic code execution is employed in circumstances where the objective could
practically be satisfied by static execution with strongly typed parameters, modify the
code to do so.

## 1.41 SQLI-22-010020 SQL Server and associated applications, when making use of dynamic code execution, must scan input data for invalid values that may indicate a code injection attack. (Manual)

Level: CAT II

Where dynamic code execution is used, modify the code to implement protections
against code injection.

## 1.42 SQLI-22-010100 SQL Server must reveal detailed error messages only to documented and approved individuals or roles. (Manual)

Level: CAT II

Configure audit logging, tracing, and/or custom code in the database or application to
record detailed error messages generated by SQL Server for review by authorized
personnel.
If any nonauthorized users have access to the SQL Server Error Log in SQL Server
Management Studio, use the REVOKE or DENY commands to remove them from the
security admin or sysadmin roles.
If any nonauthorized users have access to the SQL Server Error Log located at
Program Files\Microsoft SQL Server\MSSQL.n\MSSQL\LOG, remove their permissions.
Consider enabling trace flag 3625 to mask certain system-level error information
returned to nonadministrative users.
Configure audit logging, tracing and/or custom code in the database or application to
record detailed error messages generated by SQL Server, for review by authorized
personnel.
If any nonauthorized users have access to the SQL Server Error Log in SQL Server
Management Studio, use the REVOKE or DENY commands to remove them from the
security admin or sysadmin roles.
If any nonauthorized users have access to the SQL Server Error Log located at
Program Files\Microsoft SQL Server\MSSQL.n\MSSQL\LOG, remove their permissions.
Enable trace flag 3625 to mask certain system-level error information returned to
nonadministrative users.
To launch SQL Server Configuration Manager, select SQL Server Services, select the
SQL Server, then right-click and select "Properties". Select the "Startup Parameters"
tab, enter "-T3625", and then click "Add". Click "OK", then restart SQL instance.

## 1.43 SQLI-22-010400 SQL Server must prevent nonprivileged users from executing privileged functions, to include disabling, circumventing, or altering implemented security safeguards/countermeasures. (Manual)

Level: CAT II

Restrict the granting of permissions to server-level securables to only those authorized,
most notably: members of sysadmin and securityadmin built-in instance-level roles,
CONTROL SERVER permission, and use of the GRANT with GRANT permission.

## 1.44 SQLI-22-010500 Use of credentials and proxies must be restricted to necessary cases only. (Automated)

Level: CAT II

Remove any SQL Agent Proxy accounts and credentials that are not authorized.

```text
DROP CREDENTIAL <Credential Name>
GO
USE [msdb]
EXEC sp_delete_proxy @proxy_name = '<Proxy Name>'
GO
```

## 1.45 SQLI-22-010900 SQL Server must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

Review the SQL Audit file location; ensure the destination has enough space available
to accommodate the maximum total size of all files that could be written.
Configure the maximum number of audit log files that are to be generated, staying
within the number of logs the system was sized to support.
Update the "max_files" or "max_rollover_files" parameter of the audits to ensure the
correct number of files is defined.
If writing to application event logs or security logs, space considerations are covered in
the Windows Server STIGs. Be sure to reference these depending on the OS in use.

## 1.46 SQLI-22-011000 SQL Server must provide a warning to appropriate support staff when allocated audit record storage volume reaches 75 percent of maximum audit record storage capacity. (Manual)

Level: CAT II

Use operating system alerting mechanisms, SQL Agent, Operations Management tools,
and/or third-party tools to configure the system to notify appropriate support staff
immediately upon storage volume utilization reaching 75 percent.

## 1.47 SQLI-22-011100 SQL Server must provide an immediate real-time alert to appropriate support staff of all audit log failures. (Manual)

Level: CAT II

Configure the system to provide immediate real-time alerts to appropriate support staff
when an audit log failure occurs.

## 1.48 SQLI-22-011200 SQL Server must record time stamps in audit records and application data that can be mapped to Coordinated Universal Time (UTC), formerly Greenwich Mean Time (GMT). (Manual)

Level: CAT II

Where possible, configure the operating system to automatic synchronize with an
official time server, using NTP.
Where there is reason not to implement automatic synchronization with an official time
server, using NTP, document the reason, and the procedure for maintaining the correct
time, and obtain AO approval. Enforce the procedure.

## 1.49 SQLI-22-011400 SQL Server must enforce access restrictions associated with changes to the configuration of the instance. (Manual)

Level: CAT II

Revoke unauthorized permissions from principals.
https://learn.microsoft.com/en-us/sql/t-sql/statements/revoke-server-permissions-
transact-sql?
Remove unauthorized logins from roles.

```text
ALTER SERVER ROLE DROP MEMBER login;
```

https://learn.microsoft.com/en-us/sql/t-sql/statements/alter-server-role-transact-sql?

## 1.50 SQLI-22-011500 Windows must enforce access restrictions associated with changes to the configuration of the SQL Server instance. (Manual)

Level: CAT II

Remove users from the local Administrators group who are not authorized.

## 1.51 SQLI-22-011800 SQL Server must produce audit records when attempts to modify SQL Server configuration and privileges occur within the database(s). (Manual)

Level: CAT II

Add the required events to the server audit specification to audit denied actions.
Refer to the supplemental file "SQL2022Audit.sql" script.
Reference: https://learn.microsoft.com/en-us/sql/relational-
databases/security/auditing/sql-server-audit-database-engine?

## 1.52 SQLI-22-012300 SQL Server must maintain a separate execution domain for each executing process. (Automated)

Level: CAT II

Disable use of or remove any CLR code that is not authorized.
To disable the use of CLR, from the query prompt:

```text
EXEC SP_CONFIGURE 'clr enabled', 0;
RECONFIGURE WITH OVERRIDE;
```

## 1.53 SQLI-22-012400 SQL Server services must be configured to run under unique dedicated user accounts. (Manual)

Level: CAT II

Configure SQL Server services to have a documented, dedicated account.
For nondomain servers, consider using virtual service accounts (VSAs). For more
information, refer to: https://learn.microsoft.com/en-us/sql/database-engine/configure-
windows/configure-windows-service-accounts-and-permissions?
For standalone domain-joined servers, consider using managed service accounts. For
more information, refer to: https://learn.microsoft.com/en-us/sql/database-
engine/configure-windows/configure-windows-service-accounts-and-permissions?
For clustered instances, consider using group managed service accounts. For more
information, refer to: https://learn.microsoft.com/en-us/sql/database-engine/configure-
windows/configure-windows-service-accounts-and-permissions? or
https://learn.microsoft.com/en-us/archive/blogs/markweberblog/group-managed-service-
accounts-gmsa-and-sql-server-2016

## 1.54 SQLI-22-012600 When invalid inputs are received, the SQL Server must behave in a predictable and documented manner that reflects organizational and system objectives. (Manual)

Level: CAT II

Use parameterized queries, stored procedures, constraints and foreign keys to validate
data input.
Modify SQL Server to properly use the correct column data types as required in the
database.

## 1.55 SQLI-22-012800 Security-relevant software updates to SQL Server must be installed within the time period directed by an authoritative source (e.g., IAVM, CTOs, DTMs, and STIGs). (Manual)

Level: CAT II

Upgrade SQL Server to the Microsoft-supported version. Institute and adhere to policies
and procedures to ensure that patches are consistently applied to SQL Server within the
time allowed.

## 1.56 SQLI-22-013800 SQL Server must generate audit records when successful and unsuccessful attempts to modify or delete security objects occur. (Manual)

Level: CAT II

Add the required events to the server audit specification to audit denied actions.
Refer to the supplemental file "SQL2022Audit.sql" script.
Reference: https://learn.microsoft.com/en-us/sql/relational-
databases/security/auditing/sql-server-audit-database-engine?

## 1.57 SQLI-22-014800 SQL Server must generate audit records when successful and unsuccessful logons or connection attempts occur. (Manual)

Level: CAT II

Add the required events to the server audit specification to audit denied actions.
Refer to the supplemental file "SQL2022Audit.sql" script.
Reference: https://learn.microsoft.com/en-us/sql/relational-
databases/security/auditing/sql-server-audit-database-engine?
Alternatively, enable "Both failed and successful logins".
1. In SQL Management Studio, right-click on the instance.
2. Select "Properties".
3. Select "Security" on the left side.
4. Select "Both failed and successful logins".
5. Click "OK".

## 1.58 SQLI-22-015500 SQL Server must generate audit records for all direct access to the database(s). (Manual)

Level: CAT II

Check the system documentation for required SQL Server Audits. Remove any Audit
filters that exclude or reduce required auditing. Update filters to ensure direct access is
not excluded.

## 1.59 SQLI-22-015900 The system SQL Server must off-load audit data to a separate log management facility; this must be continuous and in near real time for systems with a network connection to the storage facility and weekly or more often for stand-alone systems. (Manual)

Level: CAT II

Configure the system or deploy and configure software tools to transfer audit records to
a centralized log management system, continuously and in near-real time where a
continuous network connection to the log management system exists, or at least weekly
in the absence of such a connection.

## 1.60 SQLI-22-016000 SQL Server must configure Customer Feedback and Error Reporting. (Manual)

Level: CAT II

To disable participation in the CEIP program, change the value of the following registry
keys to "0".
To enable participation in the CEIP program, change the value of the following registry
keys to "1".
HKEY_LOCAL_MACHINE\Software\Microsoft\Microsoft SQL
Server[InstanceId]\CPE\CustomerFeedback
HKEY_LOCAL_MACHINE\Software\Microsoft\Microsoft SQL
Server[InstanceId]\CPE\EnableErrorReporting
HKEY_LOCAL_MACHINE\Software\Microsoft\Microsoft SQL
Server\160\CustomerFeedback HKEY_LOCAL_MACHINE\Software\Microsoft\Microsoft
SQL Server\160\EnableErrorReporting
Or in PowerShell, run:
Set-ItemProperty -Path "HKLM:\Software\Microsoft\Microsoft SQL
Server[InstanceId]\CPE" -Name CustomerFeedback -Value 0 Set-ItemProperty -Path
"HKLM:\Software\Microsoft\Microsoft SQL Server[InstanceId]\CPE" -Name
EnableErrorReporting -Value 0 Set-ItemProperty -Path
"HKLM:\Software\Microsoft\Microsoft SQL Server\160" -Name CustomerFeedback -
Value 0 Set-ItemProperty -Path "HKLM:\Software\Microsoft\Microsoft SQL Server\160" -
Name EnableErrorReporting -Value 0

## 1.61 SQLI-22-016100 SQL Server must configure SQL Server Usage and Error Reporting Auditing. (Manual)

Level: CAT II

Configure the instance to audit telemetry data. More information about auditing
telemetry data can be found at https://msdn.microsoft.com/en-us/library/mt743085.aspx.
Create a folder to store the telemetry audit data in.
Grant the SQLTELEMETRY service the following permissions on the folder:
• List folder contents
• Read
• Write
Create and configure the following registry key: Note: InstanceId refers to the type and
instance of the feature. (e.g., MSSQL16.SqlInstance, MSAS16.SSASInstance,
MSRS16.SSRSInstance)
HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Microsoft SQL
Server[InstanceId]\CPE\UserRequestedLocalAuditDirectory [string]
Set the "UserRequestedLocalAuditDirectory" key value to the path of the telemetry audit
folder.
Set the telemetry service to start automatically. Restart the service.
• For Database Engine, use SQL Server CEIP service (\<INSTANCENAME\>).
• For Analysis Services, use SQL Server Analysis Services CEIP
(\<INSTANCENAME\>).

## 1.62 SQLI-22-016200 The SQL Server default account [sa] must be disabled. (Automated)

Level: CAT II

Modify the enabled flag of SQL Server's [sa] (system administrator) account by running
the following script:

```text
USE master;
GO
ALTER LOGIN [sa] DISABLE;
GO
```

## 1.63 SQLI-22-016300 The SQL Server default account [sa] must have its name changed. (Automated)

Level: CAT II

Modify the SQL Server's [sa] (system administrator) account by running the following
script:

```text
USE master;
GO
ALTER LOGIN [sa] WITH NAME = <new name>
GO
```

## 1.64 SQLI-22-016400 Execution of startup stored procedures must be restricted to necessary cases only. (Manual)

Level: CAT II

To disable startup stored procedure(s), run the following in Master for each
undocumented procedure:

```text
sp_procoption @procname = '<procedure name>', @OptionName = 'Startup', @optionValue = 'Off'
```

## 1.65 SQLI-22-016500 The SQL Server Mirroring endpoint must use AES encryption. (Manual)

Level: CAT II

Run the following to enable encryption on the mirroring endpoint:

```text
ALTER ENDPOINT <Endpoint Name>
FOR DATABASE_MIRRORING
(ENCRYPTION = REQUIRED ALGORITHM AES)
```

## 1.66 SQLI-22-016600 The SQL Server Service Broker endpoint must use AES encryption. (Manual)

Level: CAT II

Run the following to enable encryption on the Service Broker endpoint:

```text
ALTER ENDPOINT <EndpointName>
FOR SERVICE_BROKER
(ENCRYPTION = REQUIRED ALGORITHM AES)
```

## 1.67 SQLI-22-016700 SQL Server execute permissions to access the registry must be revoked unless specifically required and approved. (Manual)

Level: CAT II

Remove execute permissions to any registry extended stored procedure from all users
(other than dbo):

```text
USE master
GO
REVOKE EXECUTE ON [<procedureName>] FROM [<principal>]
GO
```

## 1.68 SQLI-22-016800 Filestream must be disabled unless specifically required and approved. (Manual)

Level: CAT II

Disable the use of Filestream.
1. Delete all FILESTREAM columns from all tables. ALTER TABLE \<name\> DROP
COLUMN \<column name\>
2. Disassociate tables from the FILESTREAM filegroups. ALTER TABLE \<name\>
SET (FILESTREAM_ON = 'NULL'
3. Remove all FILESTREAM data containers. ALTER DATABASE \<name\>
REMOVE FILE \<file name\>
4. Remove all FILESTREAM filegroups. ALTER DATABASE \<name\> REMOVE
FILEGROUP \<file name\>
5. Disable FILESTREAM.
EXEC sp_configure filestream_access_level, 0 RECONFIGURE
6. Restart the SQL Service.

## 1.69 SQLI-22-017000 The Ole Automation Procedures feature must be disabled unless specifically required and approved. (Manual)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not authorized. To disable the use of "Ole Automation Procedures" option, from the
query prompt:

```text
sp_configure 'show advanced options', 1;
GO
RECONFIGURE;
GO
sp_configure 'Ole Automation Procedures', 0;
GO
RECONFIGURE;
GO
```

## 1.70 SQLI-22-017100 The SQL Server User Options feature must be disabled unless specifically required and approved. (Manual)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not authorized. To disable the use of the "User Options" option, from the query prompt:

```text
sp_configure 'show advanced options', 1;
GO
RECONFIGURE;
GO
sp_configure 'user options', 0;
GO
RECONFIGURE;
GO
```

## 1.71 SQLI-22-017200 The "Remote Access" feature must be disabled unless specifically required and approved. (Automated)

Level: CAT II

Disable use of [Remote Access] if it is not authorized.
To disable the use of [Remote Access], from the query prompt:

```text
EXEC SP_CONFIGURE 'remote access', 0;
RECONFIGURE WITH OVERRIDE;
```

## 1.72 SQLI-22-017400 The "Hadoop Connectivity" feature must be disabled unless specifically required and approved. (Automated)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not approved.
To disable the use of [Hadoop Connectivity] option, from the query prompt:

```text
EXEC SP_CONFIGURE  'hadoop connectivity', 0;
RECONFIGURE WITH OVERRIDE;
```

## 1.73 SQLI-22-017500 The "Allow Polybase Export" feature must be disabled, unless specifically required and approved. (Automated)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not approved.
To disable the use of [Allow Polybase Export] option, from the query prompt:

```text
EXEC SP_CONFIGURE 'Allow Polybase Export', 0;
RECONFIGURE WITH OVERRIDE;
```

## 1.74 SQLI-22-017600 The remote Data Archive feature must be disabled unless specifically required and approved. (Automated)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not approved.
To disable the use of [Remote Data Archive] option, from the query prompt:

```text
EXEC SP_CONFIGURE 'Remote Data Archive', 0;
RECONFIGURE WITH OVERRIDE;
```

## 1.75 SQLI-22-017700 The SQL Server External Scripts Enabled feature must be disabled, unless specifically required and approved. (Automated)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not approved.
To disable the use of [External Scripts Enabled] option, from the query prompt:

```text
EXEC SP_CONFIGURE 'External Scripts Enabled', 0;
RECONFIGURE WITH OVERRIDE;
```

## 1.76 SQLI-22-017800 The SQL Server Browser service must be disabled unless specifically required and approved. (Manual)

Level: CAT II

If SQL Server Browser is needed, document the justification and obtain the appropriate
authorization.
Where SQL Server Browser is judged unnecessary, the Service can be disabled.
To disable, in the Services tool, double-click "SQL Server Browser". Set "Startup Type"
to "Disabled". If "Service Status" is "Running", click "Stop" and then click "OK".

## 1.77 SQLI-22-017900 The SQL Server Replication Xps feature must be disabled unless specifically required and approved. (Automated)

Level: CAT II

Disable use of or remove any external application executable object definitions that are
not approved.
To disable the use of [Replication Xps] option, from the query prompt:

```text
EXEC SP_CONFIGURE 'show advanced options', 1;
RECONFIGURE WITH OVERRIDE;
EXEC SP_CONFIGURE 'replication xps', 0;
RECONFIGURE WITH OVERRIDE;
EXEC SP_CONFIGURE 'show advanced options', 0;
RECONFIGURE WITH OVERRIDE;
GO
RECONFIGURE;
GO
```

## 1.78 SQLI-22-018100 When using command-line tools such as SQLCMD in a mixed-mode authentication environment, users must use a logon method that does not expose the password. (Manual)

Level: CAT I

Where possible, change the login mode to Windows-only:

```text
USE [master]
GO
EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 1; GO
```

If mixed-mode authentication is necessary, then for SQLCMD, which cannot be
configured not to accept a plain-text password when mixed-mode authentication is
enabled, and any other essential tool with the same limitation:
1. Document the need for it, who uses it, and any relevant mitigations, and obtain
AO approval.
2. Train all users of the tool in the importance of not using the plain-text password
option and in how to keep the password hidden.

## 1.79 SQLI-22-018300 Microsoft SQL Server products must be a version supported by the vendor. (Manual)

Level: CAT I

Remove or decommission all unsupported software products.
Upgrade unsupported DBMS or unsupported components to a supported version of the
product.

## 1.80 SQLI-22-019500 SQL Server must, for password-based authentication, require immediate selection of a new password upon account recovery. (Automated)

Level: CAT II

Configure the DBMS to require immediate selection of a new password for accounts
using SQL login upon account recovery.
Ensure all scripts, functions, triggers, and stored procedures used to create a user or
reset a user's password for SQL logins include a line similar to the following
password_option:
MUST_CHANGE
If MUST_CHANGE is specified, CHECK_EXPIRATION and CHECK_POLICY must be
set to ON. Otherwise, the statement will fail.
More information can be found at https://learn.microsoft.com/en-us/sql/t-
sql/statements/alter-login-transact-sql?view=sql-server-ver16.
