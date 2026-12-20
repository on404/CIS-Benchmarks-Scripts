# Remediation steps - CIS Microsoft SQL Server 2022 Database STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 SQLD-22-000100 SQL Server must integrate with an organization-level authentication/access mechanism providing account management and automation for all users, groups, roles, and any other principals. (Manual)

Level: CAT I

If mixed mode is required, document the need and justification; describe the measures
taken to ensure the use of SQL Server authentication is kept to a minimum; describe
the measures taken to safeguard passwords; list or describe the SQL Logins used; and
obtain official approval.
If mixed mode is not required, disable it as follows:
In the SSMS Object Explorer, right-click on the server instance, select Properties \>\>
Security page. Click the radio button for "Windows Authentication Mode", and then click
"OK".
Restart the SQL Server instance.
OR
Run the statement:
USE [master]
EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE',
N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 2
GO
Restart the SQL Server instance.
For each account being managed by SQL Server but not requiring it, drop or disable the
SQL Database user. Replace it with an appropriately configured account, as needed.
To drop a User in the SSMS Object Explorer:
Navigate to Databases \>\> Security Users. Right-click on the username and then click
"Delete".
To drop a User via a query:
USE database_name;
DROP USER \<user_name\>;

## 1.2 SQLD-22-000300 SQL Server must enforce approved authorizations for logical access to information and system resources in accordance with applicable access control policies. (Manual)

Level: CAT I

Configure SQL Server settings and access controls to permit user access only to
objects and data that the user is authorized to view or interact with, and to prevent
access to all other objects and data.
Use GRANT, REVOKE, DENY, ALTER ROLE … ADD MEMBER … and/or ALTER
ROLE …. DROP MEMBER statements to add and remove permissions on database-
level securables, bringing them into line with the documented requirements.

## 1.3 SQLD-22-000500 SQL Server must protect against a user falsely repudiating by using system-versioned tables (Temporal Tables). (Manual)

Level: CAT II

Alter sensitive tables to use system versioning.

```text
--Alter non-temporal table to define periods for system versioning
ALTER TABLE <MyTableName>
ADD PERIOD FOR SYSTEM_TIME (SysStartTime, SysEndTime),
SysStartTime datetime2 GENERATED ALWAYS AS ROW START HIDDEN NOT NULL
    DEFAULT SYSUTCDATETIME(),
SysEndTime datetime2 GENERATED ALWAYS AS ROW END HIDDEN NOT NULL
    DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.99999999') ;
--Enable system versioning with 1 year retention for historical data
ALTER TABLE <MyTableName>
SET (SYSTEM_VERSIONING = ON (HISTORY_RETENTION_PERIOD = 1 YEAR)) ;
```

https://docs.microsoft.com/sql/t-sql/statements/alter-table-transact-sql?view=sql-server-
2022#system_versionin

## 1.4 SQLD-22-000600 SQL Server must protect against a user falsely repudiating by ensuring databases are not in a trust relationship. (Manual)

Level: CAT II

Disable trustworthy on the database.

```text
ALTER DATABASE [<database name>] SET TRUSTWORTHY OFF;
```

## 1.5 SQLD-22-000700 SQL Server must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)

Level: CAT II

Create a database role specifically for audit maintainers, and give it permission to
maintain audits without granting it unnecessary permissions. (The role name used
below is an example; other names may be used.)

```text
CREATE ROLE DATABASE_AUDIT_MAINTAINERS;
GO
GRANT ALTER ANY DATABASE AUDIT TO DATABASE_AUDIT_MAINTAINERS;
GO
Use REVOKE and/or DENY and/or ALTER ROLE ... DROP MEMBER ... statements to remove the ALTER ANY DATABASE AUDIT permission from all users. Then, for each authorized database user, run the statement:
ALTER ROLE DATABASE_AUDIT_MAINTAINERS ADD MEMBER;
GO
```

Use REVOKE and/or DENY and/or ALTER SERVER ROLE ... DROP MEMBER ...
statements to remove CONTROL DATABASE permission from logins that do not need
it.

## 1.6 SQLD-22-001200 SQL Server must limit privileges to change software modules, to include stored procedures, functions, and triggers, and links to software external to SQL Server. (Manual)

Level: CAT II

Transfer ownership of database schemas to authorized database principals.

```text
ALTER AUTHORIZATION ON SCHEMA::[<Schema Name>] TO [<Principal Name>]
```

## 1.7 SQLD-22-001300 Database objects (including but not limited to tables, indexes, storage, stored procedures, functions, triggers, links to software external to SQL Server, etc.) must be owned by database/DBMS principals authorized for ownership. (Manual)

Level: CAT II

Document and obtain approval for any account(s) authorized for object ownership. If
necessary, use the ALTER AUTHORIZATION command to change object ownership to
an authorized account.
Example provided below.

```text
ALTER AUTHORIZATION ON OBJECT::test.table TO AuthorizedUser;
```

https://docs.microsoft.com/en-us/sql/t-sql/statements/alter-authorization-transact-sql

## 1.8 SQLD-22-001400 The role(s)/group(s) used to modify database structure (including but not limited to tables, indexes, storage, etc.) and logic modules (stored procedures, functions, triggers, links to software external to SQL Server, etc.) must be restricted to authorized users. (Manual)

Level: CAT II

Document and obtain approval for any nonadministrative users who require the ability to
create, alter, or replace logic modules.
Revoke the ALTER permission from unauthorized users and roles:

```text
REVOKE ALTER ON [<Object Name>] FROM [<Principal Name>]
```

## 1.9 SQLD-22-001500 In the event of a system failure, hardware loss or disk failure, SQL Server must be able to restore necessary databases with least disruption to mission processes. (Manual)

Level: CAT II

Modify the system security plan to include whether the database is static, the correct
recovery model to be used, the backup schedule, and the plan for testing database
restoration.
In SQL Server Management Studio Object Explorer, right-click on the name of the
database; select Properties \>\> Options page. Set the Recovery Model field (near the
top of the page) to the correct value.
In Object Explorer, expand \>\> SQL Server Agent \>\> Jobs. Create, modify, and delete
jobs to implement the backup schedule. (Alternatively, this may be done using T-SQL
code or third-party backup software.)
Correct any issues that have been causing backups to fail.
Test the restoration of the database at least once a year; correct any issues that cause
it to fail. Maintain a record of these tests.

## 1.10 SQLD-22-001600 The Database Master Key encryption password must meet DOD password complexity requirements. (Manual)

Level: CAT II

Assign an encryption password to the Database Master Key that is a minimum of 15
characters with at least one uppercase character, one lowercase character, one special
character, one numeric character, and at least eight characters changed from the
previous password. To change the Database Master Key encryption password:

```text
USE [database name];
ALTER MASTER KEY REGENERATE WITH ENCRYPTION BY PASSWORD = 'new password';
```

Note: Do not change the Database Master Key encryption method until the effects are
thoroughly reviewed. Changing the master key encryption causes all encryption using
the Database Master Key to be decrypted and reencrypted. This action should not be
taken during a high-demand time.
Refer to the SQL Server documentation found here prior to reencrypting the Database
Master Key:
https://learn.microsoft.com/en-us/sql/relational-databases/security/encryption/create-a-
database-master-key?

## 1.11 SQLD-22-001700 The Database Master Key must be encrypted by the Service Master Key, where a Database Master Key is required and another encryption method has not been specified. (Manual)

Level: CAT II

Where possible, encrypt the Database Master Key with a password known only to the
application administrator.
Where not possible, configure additional audit events or alerts to detect unauthorized
access to the Database Master Key by users not authorized to view sensitive data.

## 1.12 SQLD-22-001800 The certificate used for encryption must be backed up and stored in a secure location that is not on the SQL Server. (Manual)

Level: CAT II

Document and implement procedures to safely back up and store the Certificate used
for encryption. Include in the procedures methods to establish evidence of backup and
storage, and careful, restricted access and restoration of the Certificate. Also, include
provisions to store the backup off-site.

```text
BACKUP CERTIFICATE 'CertificateName' TO FILE = 'path_to_file' WITH PRIVATE KEY (FILE = 'path_to_pvk', ENCRYPTION BY PASSWORD = 'password');
```

As this requires a password, ensure it is not exposed to unauthorized persons or stored
as plain text.

## 1.13 SQLD-22-001900 SQL Server must isolate security functions from nonsecurity functions. (Manual)

Level: CAT II

Check documentation and locate security-related database objects and code in a
separate database, schema, table, or other separate security domain from database
objects and code implementing application logic.
Schemas are analogous to separate namespaces or containers used to store database
objects. Security permissions apply to schemas, making them an important tool for
separating and protecting database objects based on access rights. Schemas reduce
the work required, and improve the flexibility, for security-related administration of a
database.
User-schema separation allows for more flexibility in managing database object
permissions. A schema is a named container for database objects, which allows the
user group objects into separate namespaces.
Where possible, locate security-related database objects and code in a separate
database, schema, or other separate security domain from database objects and code
implementing application logic. In all cases, use GRANT, REVOKE, DENY, ALTER
ROLE … ADD MEMBER … and/or ALTER ROLE …. DROP MEMBER statements to
add and remove permissions on server-level and database-level security-related objects
to provide effective isolation.
Consider submitting a request to the vendor for changes to a COTS database when
database structure does not isolate security functions and cannot be altered directly by
the database administrators without loss of official support.

## 1.14 SQLD-22-002000 Database contents must be protected from unauthorized and unintended information transfer by enforcement of a data transfer policy. (Manual)

Level: CAT II

Modify any code used for moving data from production to development/test systems to
comply with the organization-defined data transfer policy, and to ensure copies of
production data are not left in unsecured locations.

## 1.15 SQLD-22-002100 SQL Server must check the validity of all data inputs except those specifically identified by the organization. (Manual)

Level: CAT II

Use parameterized queries, constraints, foreign keys, etc., to validate data input. Modify
SQL Server to properly use the correct column data types as required in the database.
Consider submitting a request to the vendor for changes to a COTS database when
code is discovered that could create invalid inputs and cannot be altered directly by the
database administrators without loss of official support.

## 1.16 SQLD-22-002400 SQL Server must provide nonprivileged users with error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Manual)

Level: CAT II

Adjust database code to remove any information not required for explaining the error to
an end user.
Consider enabling trace flag 3625 to mask certain system-level error information
returned to nonadministrative users.
1. Launch SQL Server Configuration Manager \>\> SQL Services.
2. Open the instance properties.
3. Select the "Service Parameters" tab.
4. Enter "-T3625".
5. Click "Add" and then click "OK".
6. Restart SQL instance.

## 1.17 SQLD-22-002600 SQL Server must associate organization-defined types of security labels having organization-defined security label values with information in process, transit, or storage. (Manual)

Level: CAT II

Deploy SQL Server Row-Level Security (refer to link below) or a third-party software, or
add custom data structures, data elements, and application code, to provide reliable
security labeling of information.
https://msdn.microsoft.com/en-us/library/dn765131.aspx

## 1.18 SQLD-22-002800 SQL Server must enforce discretionary access control (DAC) policies, as defined by the data owner, over defined subjects and objects. (Manual)

Level: CAT II

To correct object ownership:

```text
ALTER AUTHORIZATION ON <Securable> TO <Principal>
```

To revoke any unauthorized permissions:

```text
REVOKE [Permission] ON <Securable> FROM <Principal>
```

## 1.19 SQLD-22-002900 Execution of stored procedures and functions that use execute as must be restricted to necessary cases only. (Manual)

Level: CAT II

Alter stored procedures and functions to remove the "EXECUTE AS" statement.

## 1.20 SQLD-22-003100 SQL Server must enforce access restrictions associated with changes to the configuration of the database(s). (Manual)

Level: CAT II

Remove unauthorized users from roles:

```text
ALTER ROLE DROP MEMBER user;
```

https://learn.microsoft.com/en-us/sql/t-sql/statements/alter-role-transact-sql?
Set the owner of the database to an authorized login:

```text
ALTER AUTHORIZATION ON database::DatabaseName TO login;
```

https://learn.microsoft.com/en-us/sql/t-sql/statements/alter-authorization-transact-sql?

## 1.21 SQLD-22-003200 SQL Server must use NSA-approved cryptography to protect classified information in accordance with the data owner’s requirements. (Manual)

Level: CAT I

Configure cryptographic functions to use NSA-approved cryptography compliant
algorithms.
Use DOD code-signing certificates to create asymmetric keys stored in the database
used to encrypt sensitive data stored in the database.
Run the following SQL script to create a certificate:

```text
USE
CREATE CERTIFICATE
 ENCRYPTION BY PASSWORD = <'password'>
 FROM FILE = <'path/file_name'>
 WITH SUBJECT = 'name of person creating key',
 EXPIRY_DATE = '<'expiration date: yyyymmdd'>'
```

Run the following SQL script to create a symmetric key and assign an existing
certificate:

```text
USE
CREATE SYMMETRIC KEY <'key name'>
 WITH ALGORITHM = AES_256
 ENCRYPTION BY CERTIFICATE
```

For Transparent Data Encryption (TDE):

```text
USE master;
CREATE MASTER KEY ENCRYPTION BY PASSWORD = '';
CREATE CERTIFICATE  . . .;
USE ;
CREATE DATABASE ENCRYPTION KEY
WITH ALGORITHM = AES_256
ENCRYPTION BY SERVER CERTIFICATE ;
ALTER DATABASE
SET ENCRYPTION ON;
```

## 1.22 SQLD-22-003300 SQL Server must implement cryptographic mechanisms to prevent unauthorized modification or disclosure of organization-defined information at rest (to include, at a minimum, PII and classified information) on organization-defined information system components. (Manual)

Level: CAT I

Where full-disk encryption is required, configure Windows and/or the storage system to
provide this.
Where TDE is required, create a master key, obtain a certificate protected by the master
key, create a database encryption key and protect it by the certificate, and then set the
database to use encryption. For guidance from MSDN on how to do this, refer to:
https://msdn.microsoft.com/en-us/library/bb934049.aspx.
Where table/column encryption is required, enable encryption on the tables/columns in
question. For guidance from the Microsoft Developer Network on how to do this with
Always Encrypted, refer to: https://msdn.microsoft.com/en-us/library/mt163865.aspx.
