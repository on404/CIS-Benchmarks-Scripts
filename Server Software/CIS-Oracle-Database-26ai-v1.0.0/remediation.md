# Remediation steps - CIS Oracle Database 26ai Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure That Appropriate Version/Patches For Oracle Software Are Installed (Manual)

Level: L1

Download and apply the latest quarterly Critical Patch Update patches.

## 2.1.1 Ensure 'extproc' Is Not Present In 'listener.ora' (Automated)

Level: L1

To remediate this recommendation, remove extproc from the listener.ora file.
Instead of relying on the EXTPROC feature in Oracle to access external libraries, you can
use a database directory to directly access the library files stored within the
database server's file system, allowing you to execute code from those libraries within
your PL/SQL code without going through a separate external process.

## 2.1.2 Ensure 'ACCEPT_MD5_CERTS' Is Configured Correctly (Automated)

Level: L1

To remediate this recommendation, remove ACCEPT_MD5_CERTS from listener.ora or
set ACCEPT_MD5_CERTS to the value FALSE.
In addition to listener.ora, this parameter must also be set in sqlnet.ora.

## 2.1.3 Ensure 'ACCEPT_SHA1_CERTS' Is Configured Correctly (Automated)

Level: L1

To remediate this recommendation, remove ACCEPT_SHA1_CERTS from listener.ora,
or set the ACCEPT_SHA1_CERTS to the value FALSE.
In addition to listener.ora, this parameter must also be set to FALSE in sqlnet.ora.

## 2.1.4 Ensure 'ALLOWED_WEAK_CERT_ALGORITHMS’ Is NOT Set. (Automated)

Level: L1

To remediate this recommendation, set the ALLOWED_WEAK_CERT_ALGORITHMS
parameter to NONE.

## 2.2.1 Ensure 'ACCEPT_MD5_CERTS' Is NOT SET (Automated)

Level: L1

To remediate this recommendation, set the ACCEPT_MD5_CERTS to the value FALSE or
remove ACCEPT_MD5_CERTS from sqlnet.ora.
In addition to sqlnet.ora, this parameter must also be set to FALSE in listener.ora.

## 2.2.2 Ensure 'ACCEPT_SHA1_CERTS' Is NOT Set (Automated)

Level: L1

To remediate this recommendation, set the ACCEPT_SHA1_CERTS to the value FALSE or
remove ACCEPT_SHA1_CERTS from sqlnet.ora.
In addition to sqlnet.ora, this parameter must also be set to FALSE in listener.ora.

## 2.2.3 Ensure 'ALLOWED_WEAK_CERT_ALGORITHMS' Is NOT Set (Automated)

Level: L1

To remediate this recommendation, set the ALLOWED_WEAK_CERT_ALGORITHMS
parameter to NONE.

## 2.2.4 Ensure 'SQLNET.ALLOWED_LOGON_VERSION_CLIENT' Is Set To 12a (Automated)

Level: L1

To remediate this recommendation, set SQLNET.ALLOWED_LOGON_VERSION_CLIENT to
12a.

## 2.2.5 Ensure 'SQLNET.ALLOWED_LOGON_VERSION_SERVER' Is Set To 12a (Automated)

Level: L1

To remediate this recommendation, set SQLNET.ALLOWED_LOGON_VERSION_SERVER to
12a.

## 2.2.6 Ensure 'SQLNET.ENCRYPTION_CLIENT Is Set To 'REQUIRED' (Automated)

Level: L1

To remediate this recommendation, set SQLNET.ENCRYPTION_CLIENT to REQUIRED.

## 2.2.7 Ensure 'SQLNET.ENCRYPTION_SERVER' Is Set To 'REQUIRED' (Automated)

Level: L1

To remediate this recommendation, set SQLNET.ENCRYPTION_SERVER to REQUIRED.

## 2.2.8 Ensure 'SQLNET.ENCRYPTION_TYPES_CLIENT' Is Set To 'AES256' (Automated)

Level: L1

To remediate this recommendation, set SQLNET.ENCRYPTION_TYPES_CLIENT to
AES256.

```text
SQLNET.ENCRYPTION_TYPES_CLIENT=(AES256)
```

## 2.2.9 Ensure 'SQLNET.ENCRYPTION_TYPES_SERVER' Is Set To AES256 (Manual)

Level: L1

To remediate this recommendation, set SQLNET.ENCRYPTION_TYPES_SERVER to
AES256.

```text
SQLNET.ENCRYPTION_TYPES_SERVER=(AES256)
```

## 2.2.10 Ensure 'SQLNET.CRYPTO_CHECKSUM_CLIENT' Is Set To 'REQUIRED' (Automated)

Level: L1

To remediate this recommendation, set SQLNET.CRYPTO_CHECKSUM_CLIENT to
REQUIRED.

```text
SQLNET.CRYPTO_CHECKSUM_CLIENT=REQUIRED
```

## 2.2.11 Ensure 'SQLNET.CRYPTO_CHECKSUM_SERVER' Is Set To 'REQUIRED' (Automated)

Level: L1

To remediate this recommendation, set SQLNET.CRYPTO_CHECKSUM_SERVER to
REQUIRED.

```text
SQLNET.CRYPTO_CHECKSUM_SERVER=REQUIRED
```

## 2.2.12 Ensure 'SSL_CERT_REVOCATION' Is Set To 'REQUIRED' (Automated)

Level: L1

To remediate this recommendation, set SSL_CERT_REVOCATION to required.

```text
SQLNET.SSL_CERT_REVOCATION=REQUIRED
```

## 2.3.1 Ensure 'BACKGROUND_CORE_DUMP' Is Not Set To 'Full' (Automated)

Level: L1

To remediate this recommendation, execute the following SQL statement.

```text
ALTER SYSTEM SET BACKGROUND_CORE_DUMP='partial' SCOPE=BOTH;
```

Note: This parameter is not modifiable at the PDB level. You must modify this
parameter at the CDB level.

## 2.3.2 Ensure 'SHADOW_CORE_DUMP' Is Not Set To 'Full' (Automated)

Level: L1

To remediate this recommendation, execute the following SQL statement.

```text
ALTER SYSTEM SET SHADOW_CORE_DUMP='partial' SCOPE=BOTH;
```

Or

```text
ALTER SYSTEM SET SHADOW_CORE_DUMP='none' SCOPE=BOTH;
```

## 2.3.3 Ensure 'MLE_PROG_LANGUAGES' Is Set To 'OFF' (Automated)

Level: L1

To remediate this recommendation, execute the following SQL statement.

```text
ALTER SYSTEM SET MLE_PROG_LANGUAGES='OFF' SCOPE=BOTH;
```

## 2.3.4 Ensure 'ALLOW_GROUP_ACCESS_TO_SGA' Is Set To `FALSE` (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET ALLOW_GROUP_ACCESS_TO_SGA='FALSE' SCOPE=SPFILE;
```

Note: This parameter is not modifiable at the PDB level. You must modify this
parameter at the CDB level.

## 2.3.5 Review Undocumented (Underscore) Parameters Not Set To 'DEFAULT' Values (Manual)

Level: L1

To remediate this setting, execute the following SQL statement and restart the instance
if required.

```text
ALTER SYSTEM SET <undocumented_parameter>=<Default value> SCOPE=SPFILE;
```

## 2.3.6 Ensure 'OS_ROLES' Is Set To 'FALSE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement and restart the instance.

```text
ALTER SYSTEM SET OS_ROLES = FALSE SCOPE = SPFILE;
```

Note: This parameter is not modifiable at the PDB level. You must modify this
parameter at the CDB level.

## 2.3.7 Ensure 'REMOTE_OS_ROLES' Is Set To 'FALSE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement and restart the instance.

```text
ALTER SYSTEM SET REMOTE_OS_ROLES = FALSE SCOPE = SPFILE;
```

Note: This parameter is not modifiable at the PDB level. You must modify this
parameter at the CDB level.

## 2.3.8 Ensure 'SEC_MAX_FAILED_LOGIN_ATTEMPTS' Is Set To '3' Or Less (Automated)

Level: L1

To remediate this setting, execute the following SQL statement and restart the instance.

```text
ALTER SYSTEM SET SEC_MAX_FAILED_LOGIN_ATTEMPTS = 3 SCOPE = SPFILE;
```

Note: This parameter is not modifiable at the PDB level. You must modify this
parameter at the CDB level.

## 2.3.9 Ensure 'SEC_PROTOCOL_ERROR_FURTHER_ACTION' Is Set To '(DROP,3)' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = '(DROP,3)' SCOPE=BOTH;
```

## 2.3.10 Ensure 'SEC_PROTOCOL_ERROR_TRACE_ACTION' Is Set To 'LOG' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_TRACE_ACTION=LOG SCOPE = BOTH;
```

Note: This parameter is not modifiable at the PDB level. You must modify this
parameter at the CDB level.

## 2.3.11 Ensure 'SEC_RETURN_SERVER_RELEASE_BANNER' Is Set To 'FALSE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement and restart the instance.

```text
ALTER SYSTEM SET SEC_RETURN_SERVER_RELEASE_BANNER = FALSE SCOPE = SPFILE;
```

Note: This parameter is not modifiable at the PDB level. You must modify this
parameter at the CDB level.

## 2.3.12 Ensure 'REMOTE_LOGIN_PASSWORDFILE' Is Set To 'NONE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement and restart the instance.

```text
ALTER SYSTEM SET REMOTE_LOGIN_PASSWORDFILE = 'NONE' SCOPE = SPFILE;
```

## 2.3.13 Ensure 'REMOTE_LISTENER' Is Empty (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_LISTENER = '' SCOPE = BOTH;
```

## 2.3.14 Ensure 'RESOURCE_LIMIT' Is Set To 'TRUE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE SCOPE = BOTH;
```

## 3.1 Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less Than Or Equal To '5' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT FAILED_LOGIN_ATTEMPTS 5;
```

## 3.2 Ensure 'PASSWORD_LOCK_TIME' Is Greater Than Or Equal To '1' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_LOCK_TIME 1;
```

## 3.3 Ensure 'PASSWORD_LIFE_TIME + PASSWORD_GRACE_TIME' Is Less Than Or Equal To '365' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_LIFE_TIME 365;
OR
ALTER PROFILE <profile_name> LIMIT PASSWORD_GRACE_TIME <NEW_VALUE>;
```

## 3.4 Ensure 'PASSWORD_REUSE_MAX' Is Set To 'UNLIMITED' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_REUSE_MAX 'UNLIMITED';
```

## 3.5 Ensure 'PASSWORD_VERIFY_FUNCTION' Is Set For All Profiles (Automated)

Level: L1

Use the password verification function, or create a custom password verification
function which fulfills the password requirements of the organization.
Oracle supplies two password verification functions with the database
ora12c_verify_function and ora12c_strong_verify_function. You may also
create your own function if your organization's standards are different from the functions
Oracle supplies. For a sample of a password verification function that you can
customize to meet your needs, see $ORACLE_HOME/rdbms/admin/catpvf.sql. In most
cases, we recommend that ora12c_strong_verify_function be used.

## 3.6 Ensure 'PASSWORD_VERIFY_FUNCTION' Is Configured Correctly (Manual)

Level: L1

If you discover profiles using verification functions that do not meet your organization's
standards, you may remediate this setting by executing the following SQL statement for
each PROFILE returned by the audit procedure. This will cause accounts assigned those
profiles to use the ora12c_strong_verify_function. The next time that account's
password is changed, the new function will validate that they meet standards.

```text
ALTER PROFILE <profile_name> LIMIT
 PASSWORD_VERIFY_FUNCTION ORA12C_STRONG_VERIFY_FUNCTION;
```

## 3.7 Ensure 'PASSWORD_ROLLOVER_TIME' Is set to '0' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE DEFAULT LIMIT PASSWORD_ROLLOVER_TIME 0;
```

## 3.8 Ensure 'INACTIVE_ACCOUNT_TIME' Is Less than or Equal to '120' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE DEFAULT LIMIT INACTIVE_ACCOUNT_TIME 120
```

## 4.1 Ensure All Default Passwords Are Changed (Automated)

Level: L1

To reset the account with NO AUTHENTICATION, execute the following SQL statement in
CDB:

```text
ALTER USER <USERNAME> NO AUTHENTICATION;
```

Notes:
• As per Oracle Support Document 2173962.1, newly created database may list
SYS and SYSTEM in CBA_USERS_WITH_DEFPWD even if they were set with non-
default passwords. Running ALTER USER with the same password will correctly
recognize these accounts as non-default.
• If remote_password_file is set to NONE, changing the SYS password via ALTER
USER is not possible. In this case, update remote_password_file to EXCLUSIVE
before modifying the SYS password.

## 4.2 Ensure No Custom 'ORACLE_MAINTAINED' Users Exist (Automated)

Level: L1

To remediate this setting, perform the following steps:

```text
<Export the User>
DROP USER <USERNAME>;
<Recreate the user as non-Oracle-maintained user using import utilities>
```

## 4.3 Review The Users Created Through Real Application Security (Manual)

Level: L1

Remove RAS-Users that are not needed.

```text
BEGIN
   SYS.XS_PRINCIPAL.DELETE_PRINCIPAL('<rasuser>');
END;
```

## 4.4 Ensure Old Password Versions Are Not Used (Automated)

Level: L1

Follow the process "Finding and Resetting User Passwords That Use the 10G
Password Version" as outlined in the Oracle Database Upgrade Guide to reset affected
user passwords and enforce 12c password versioning.
• Identify users with old password versions.
• Ensure that SQLNET.ALLOWED_LOGON_VERSION_SERVER is set to 12a.
• Reset their passwords using the ALTER USER command.

## 4.5 Ensure The Latest Version of The Password File Is Used (Automated)

Level: L1

To update the password file to the latest format (12.2), follow these steps:
• Ensure that all users in the password file have passwords meeting 12.2
complexity requirements.
• Use the orapwd utility to create a new password file in 12.2 format:

```text
orapwd file=orapwd122 FORMAT=12.2
```

• If the password file name or location has recently changed and the changes are
not reflected, refresh the metadata cache:

```text
ALTER SYSTEM FLUSH PASSWORDFILE_METADATA_CACHE;
```

• Validate the password file format using the audit query again.

## 4.6 Ensure That Users In Different RAC Instances Are Identical In PW Files (Automated)

Level: L1

After changes to the password file, all nodes should be synchronized.

## 4.7 Ensure No Public Database Links Exist (Automated)

Level: L1

To remove a public database link, execute the following SQL command:

```text
DROP PUBLIC DATABASE LINK <DB_LINK>;
```

## 4.8 Ensure That Database Link Passwords Are Using The Latest Encryption (Automated)

Level: L1

After upgrading to Oracle 26ai, drop and recreate the database link to ensure that
passwords are encrypted using the latest method.

## 5.1 Ensure All Auditable System Actions Commands Are Audited (Automated)

Level: L1

Execute the following SQL statement to remediate this recommendation:

```text
ALTER AUDIT POLICY CIS_LOCAL_SYSTEM_ACTIONS
ADD
ACTIONS
<DDL>;
```

or

```text
ALTER AUDIT POLICY CIS_LOCAL_SYSTEM_ACTIONS
ADD
PRIVILEGES
<DDL>;
```

Note: If you do not have CIS_CDB_DDL_ACTIONS or CIS_PDB_DDL_ACTIONS policy,
please create one using the CREATE AUDIT POLICY statement. Refer to Section 8.1
where a PL/SQL block is provided to help create or modify the audit policy to remediate
this item in both container and pluggable database.

## 5.2 Ensure the 'LOGON' AND 'LOGOFF' Actions Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.
Run the following query in the CDB and in each PDB:

```text
CREATE AUDIT POLICY CIS_CDB_LOGON_LOGOFF
ACTIONS
LOGON, LOGOFF
ACTIONS
COMPONENT=PROTOCOL HTTP, FTP, AUTHENTICATION;
AUDIT POLICY CIS_CDB_LOGON_LOGOFF;
```

Note: If you do not have CIS_CDB_LOGON_LOGOFF, please create one using the CREATE
AUDIT POLICY statement. Refer to Section 8.2 where a PL/SQL block is provided to
help create or modify the audit policy to remediate this item in both container and
pluggable database.

## 5.3 Ensure Critical Packages Are Audited (Automated)

Level: L1

Execute the following SQL statement to remediate this recommendation:

```text
CREATE AUDIT POLICY CIS_CDB_CRITICAL_PACKAGES
ACTIONS
EXECUTE ON SYS.DBMS_AW,
EXECUTE ON SYS.DBMS_CRYPTO,
EXECUTE ON SYS.DBMS_FGA,
EXECUTE ON SYS.DBMS_JAVA_TEST,
EXECUTE ON SYS.DBMS_JOB,
EXECUTE ON SYS.DBMS_LOGMNR,
EXECUTE ON SYS.DBMS_NETWORK_ACL_ADMIN,
EXECUTE ON SYS.DBMS_REDACT,
EXECUTE ON SYS.DBMS_REDEFINITION,
EXECUTE ON SYS.DBMS_RLS,
EXECUTE ON SYS.DBMS_SCHEDULER,
EXECUTE ON SYS.DBMS_SQL_TRANSLATOR,
EXECUTE ON SYS.DBMS_SYS_SQL,
EXECUTE ON SYS.DBMS_TSDP_MANAGE,
EXECUTE ON SYS.DBMS_TSDP_PROTECT,
EXECUTE ON SYS.DBMS_XMLGEN,
EXECUTE ON SYS.DBMS_XMLSTORE,
EXECUTE ON SYS.OWA_UTIL
ONLY TOPLEVEL;
AUDIT POLICY CIS_CDB_CRITICAL_PACKAGES;
```

Note: If you do not have CIS_CDB_CRITICAL_PACKAGES, please create one using the
CREATE AUDIT POLICY statement. Refer to Section 8.3 where a PL/SQL block is
provided to help create or modify the audit policy to remediate this item in both
container and pluggable database.

## 5.4 Ensure All Export Activities Are Audited (Automated)

Level: L1

Execute the following SQL statement in the CDB and in each PDB to remediate this
recommendation:

```text
ALTER AUDIT POLICY CIS_CDB_EXPORT
ADD
ACTIONS
COMPONENT=datapump
EXPORT;
```

Note: If you do not have CIS_CDB_EXPORT, please create one using the CREATE AUDIT
POLICY statement. Refer to Section 8.4 where a PL/SQL block is provided to help
create or modify the audit policy to remediate this item in both container and pluggable
database.

## 5.5 Ensure The Use Of SYS* Privileges Is Audited (Automated)

Level: L1

Execute the following SQL statement in the CDB and in each PDB to remediate this
recommendation:

```text
CREATE AUDIT POLICY CIS_CDB_ALL_ACTIONS_BY_PRIVILEGED_USERS
ACTIONS ALL
WHEN q'! (SYS_CONTEXT('USERENV','CLIENT_PROGRAM_NAME') NOT IN ('emagent') AND INSTR(UPPER(SYS_CONTEXT('USERENV','CLIENT_PROGRAM_NAME')),'PERL') = 0  AND INSTR(UPPER(SYS_CONTEXT('USERENV','CLIENT_PROGRAM_NAME')),'RMAN') = 0  AND INSTR(UPPER(SYS_CONTEXT('USERENV','CLIENT_PROGRAM_NAME')),'OMS') = 0)!' EVALUATE PER SESSION
ONLY TOPLEVEL;
AUDIT POLICY CIS_CDB_ALL_ACTIONS_BY_PRIVILEGED_USERS BY SYS, SYSKM, SYSBACKUP, SYSRAC, SYSDG, PUBLIC;
```

Note: If you do not have CIS_CDB_ALL_ACTIONS_BY_PRIVILEGED_USERS, please
create one using the CREATE AUDIT POLICY statement. Refer to Section 8.5 where a
PL/SQL block is provided to help create or modify the audit policy to remediate this item
in both container and pluggable database.
For legacy reasons the SYSOPER privilege is using the name PUBLIC. The used privilege
in the unified audit log is SYSOPR. Emagent, OMS, RMAN and Perl have been excluded to
prevent an excessive number of events and issues with spillover files.

## 6.1.1 Ensure '%ANY%' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE <ANY Privilege> FROM <grantee>;
```

In the case of a grant via a role :

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.2 Ensure Admin Privileges Are Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE <SYSTEM PRIVILEGE> FROM <grantee>;
```

If needed, grant the privilege to user without admin option:

```text
GRANT <SYSTEM PRIVILEGE> TO <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.3 Ensure 'IMPORT' And 'EXPORT' 'FULL DATABASE' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE IMPORT FULL DATABASE FROM <grantee>;
REVOKE EXPORT FULL DATABASE FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.4 Ensure 'CREATE EXTERNAL JOB' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE CREATE EXTERNAL JOB FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.5 Ensure 'BECOME USER' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE BECOME USER FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.6 Ensure 'TEXT DATASTORE ACCESS' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE TEXT DATASTORE ACCESS FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.7 Ensure 'CREATE', 'ALTER', And 'DROP' 'PUBLIC DATABASE LINK' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE CREATE PUBLIC DATABASE LINK FROM <grantee>;
REVOKE ALTER PUBLIC DATABASE LINK FROM <grantee>;
REVOKE DROP PUBLIC DATABASE LINK FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.8 Ensure 'LOGMINING' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE LOGMINING FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.9 Ensure 'ALTER SYSTEM' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE ALTER SYSTEM FROM <grantee>;
```

## 6.1.10 Ensure 'CREATE LIBRARY' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE CREATE LIBRARY FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.1.11 Ensure All `SYSTEM` Privileges Are Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE <SYSTEM PRIVILEGE> FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.1 Ensure 'DBA' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE DBA FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.2 Ensure 'EXP_FULL_DATABASE' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE EXP_FULL_DATABASE FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.3 Ensure 'IMP_FULL_DATABASE' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE IMP_FULL_DATABASE FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.4 Ensure 'DATAPUMP_EXP_FULL_DATABASE' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE DATAPUMP_EXP_FULL_DATABASE FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.5 Ensure 'DATAPUMP_IMP_FULL_DATABASE' is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE DATAPUMP_IMP_FULL_DATABASE FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.6 Ensure 'DV_ADMIN’ Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE DV_ADMIN FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.7 Ensure 'DV_AUDIT_CLEANUP’ Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE DV_AUDIT_CLEANUP FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.8 Ensure 'OLAP_DBA' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE OLAP_DBA FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.9 Ensure 'LBAC_DBA' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE LBAC_DBA FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.10 Ensure 'JAVA_ADMIN' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE JAVA_ADMIN FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.11 Ensure 'JAVASYSPRIVS' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE JAVAUSERPRIV FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.12 Ensure 'LOGSTDBY_ADMINISTRATOR' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE LOGSTDBY_ADMINISTRATOR FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.13 Ensure 'SQL_FIREWALL_ADMIN' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE SQL_FIREWALL_ADMIN FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.14 Ensure 'MAINTPLAN_APP' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE MAINTPLAN_APP FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.15 Ensure 'JAVADEBUGPRIV' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE JAVADEBUGPRIV FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.16 Ensure 'DV_PATCH_ADMIN' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE DV_PATCH_ADMIN FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.17 Ensure 'DV_POLICY_OWNER' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE DV_POLICY_OWNER FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.18 Ensure AUDIT_ADMIN' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE AUDIT_ADMIN FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.19 Ensure 'AUDIT_VIEWER' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE AUDIT_VIEWER FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.20 Ensure 'PDB_DBA' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE PDB_DBA FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.21 Ensure 'SELECT_CATALOG_ROLE' Is Revoked From Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE SELECT_CATALOG_ROLE FROM <grantee>
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.2.22 Ensure 'EXECUTE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke. Please ensure proper impact analysis is done before revoking the privilege from
a role.

```text
REVOKE EXECUTE_CATALOG_ROLE FROM <grantee>;
```

In the case of a grant via a role:

```text
REVOKE <rolename> FROM <grantee>;
```

## 6.3.1 Ensure 'CDB_SCHEMA_PRIVS' Does Not Have Unauthorized Privileges (Manual)

Level: L1

To remediate this recommendation, revoke privileges that are no longer required by
executing the following SQL statement.

```text
REVOKE <SCHEMA_PRIVILEGE> ON SCHEMA <USERNAME> FROM <GRANTEE>;
```

## 6.4.1 Ensure 'ALL' Is Revoked On 'Sensitive' Tables (Automated)

Level: L1

To remediate this recommendation, revoke privileges that are no longer required by
executing the following SQL statement.

```text
REVOKE <privilege> ON <table> <directory_name>;
```

## 6.5.1 Ensure ‘DBA_COL_PRIVS’ Is Revoked from Unauthorized 'GRANTEE' (Manual)

Level: L1

To remediate this recommendation, execute the following SQL statement.

```text
REVOKE UPDATE ON <TABLE> FROM <GRANTEE>;
```

## 6.6.1 Ensure Proxy User Privileges Are Revoked from Unauthorized 'GRANTEE' (Manual)

Level: L1

To remediate this recommendation, execute the following SQL statement.

```text
ALTER USER <CLIENT_USER> REVOKE CONNECT THROUGH <PROXY_USER>;
```

## 6.7.1 Ensure Custom Java Privileges Are Revoked from Unauthorized 'GRANTEE' (Manual)

Level: L1

To remediate this recommendation, execute the following SQL statement.

```text
begin
  DBMS_JAVA.disable_permission(<number>);
  DBMS_JAVA.delete_permission(<number>);
end;
```

Note: Custom Java Privileges can be revoked via the SEQ(uence) number.

## 6.8.1 Ensure Directory Object Access Is Revoked From Unauthorized ‘GRANTEE’ (Manual)

Level: L1

To remediate this recommendation, execute the following SQL statement to delete
directories which are no longer required.

```text
DROP DIRECTORY <DIRECTORY_NAME>;
```

## 6.8.2 Review Directory Objects Privileges (Manual)

Level: L1

Delete directories that are no longer required

```text
DROP DIRECTORY <DIRECTORY_NAME>;
```

## 6.8.3 Review External Tables With Preprocessor (Manual)

Level: L1

Delete directories that are no longer required

```text
DROP DIRECTORY <DIRECTORY_NAME>;
```

## 6.8.4 Review External Tables (Manual)

Level: L1

Delete directories that are no longer required

```text
DROP DIRECTORY <DIRECTORY_NAME>;
```
