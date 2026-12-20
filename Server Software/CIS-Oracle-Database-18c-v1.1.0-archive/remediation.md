# Remediation steps - CIS Oracle Database 18c Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure the Appropriate Version/Patches for Oracle Software Is Installed (Manual)

Level: L1

Perform the following step for remediation:
Download and apply the latest quarterly Critical Patch Update patches.

## 2.1.1 Ensure 'SECURE_CONTROL_' Is Set In 'listener.ora' (Automated)

Level: L1

To remediate this recommendation:
Set the SECURE_CONTROL_\<listener_name\> for each defined listener in the listener.ora
file.

## 2.1.2 Ensure 'extproc' Is Not Present in 'listener.ora' (Automated)

Level: L1

To remediate this recommendation:
Remove extproc from the listener.ora file.

## 2.1.3 Ensure 'ADMIN_RESTRICTIONS_' Is Set to 'ON' (Automated)

Level: L1

To remediate this recommendation:
Use a text editor such as vi to set the admin_restrictions_\<listener_name\> to the
value ON.

## 2.1.4 Ensure 'SECURE_REGISTER_' Is Set to 'TCPS' or 'IPC' (Automated)

Level: L1

To remediate this recommendation:
Use a text editor such as vi to set SECURE_REGISTER_\<listener_name\> to the required
value for each listener found in $ORACLE_HOME/network/admin/listener.ora.

## 2.2.1 Ensure 'AUDIT_SYS_OPERATIONS' Is Set to 'TRUE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement and restart the instance.

```text
ALTER SYSTEM SET AUDIT_SYS_OPERATIONS = TRUE SCOPE=SPFILE;
```

## 2.2.2 Ensure 'AUDIT_TRAIL' Is Set to 'DB', 'XML', 'OS', 'DB,EXTENDED', or 'XML,EXTENDED' (Automated)

Level: L1

To remediate this setting, execute one of the following SQL statements and restart the
instance.

```text
ALTER SYSTEM SET AUDIT_TRAIL = DB, EXTENDED SCOPE = SPFILE;
ALTER SYSTEM SET AUDIT_TRAIL = OS SCOPE = SPFILE;
ALTER SYSTEM SET AUDIT_TRAIL = XML, EXTENDED SCOPE = SPFILE;
ALTER SYSTEM SET AUDIT_TRAIL = DB SCOPE = SPFILE;
ALTER SYSTEM SET AUDIT_TRAIL = XML SCOPE = SPFILE;
```

## 2.2.3 Ensure 'GLOBAL_NAMES' Is Set to 'TRUE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET GLOBAL_NAMES = TRUE SCOPE = SPFILE;
```

## 2.2.4 Ensure 'OS_ROLES' Is Set to 'FALSE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET OS_ROLES = FALSE SCOPE = SPFILE;
```

## 2.2.5 Ensure 'REMOTE_LISTENER' Is Empty (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_LISTENER = '' SCOPE = SPFILE;
```

## 2.2.6 Ensure 'REMOTE_LOGIN_PASSWORDFILE' Is Set to 'NONE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_LOGIN_PASSWORDFILE = 'NONE' SCOPE = SPFILE;
```

## 2.2.7 Ensure 'REMOTE_OS_AUTHENT' Is Set to 'FALSE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_OS_AUTHENT = FALSE SCOPE = SPFILE;
```

## 2.2.8 Ensure 'REMOTE_OS_ROLES' Is Set to 'FALSE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_OS_ROLES = FALSE SCOPE = SPFILE;
```

## 2.2.9 Ensure 'SEC_CASE_SENSITIVE_LOGON' Is Set to 'TRUE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_CASE_SENSITIVE_LOGON = TRUE SCOPE = SPFILE;
```

## 2.2.10 Ensure 'SEC_MAX_FAILED_LOGIN_ATTEMPTS' Is '3' or Less (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_MAX_FAILED_LOGIN_ATTEMPTS = 3 SCOPE = SPFILE;
```

## 2.2.11 Ensure 'SEC_PROTOCOL_ERROR_FURTHER_ACTION' Is Set to '(DROP,3)' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = '(DROP,3)' SCOPE = SPFILE;
```

Or

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = '(DROP, 3)' SCOPE = SPFILE;
```

## 2.2.12 Ensure 'SEC_PROTOCOL_ERROR_TRACE_ACTION' Is Set to 'LOG' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_TRACE_ACTION=LOG SCOPE = SPFILE;
```

## 2.2.13 Ensure 'SEC_RETURN_SERVER_RELEASE_BANNER' Is Set to 'FALSE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_RETURN_SERVER_RELEASE_BANNER = FALSE SCOPE = SPFILE;
```

## 2.2.14 Ensure 'SQL92_SECURITY' Is Set to 'TRUE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SQL92_SECURITY = TRUE SCOPE = SPFILE;
```

## 2.2.15 Ensure '_trace_files_public' Is Set to 'FALSE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET "_trace_files_public" = FALSE SCOPE = SPFILE;
```

## 2.2.16 Ensure 'RESOURCE_LIMIT' Is Set to 'TRUE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE SCOPE = SPFILE;
```

## 2.2.17 Ensure 'PDB_OS_CREDENTIAL' is NOT null (Automated)

Level: L1

Using the DBMS_CREDENTIAL package, ensure credentials are set for stand alone,
container and pluggable databases.

## 2.3.1 Ensure 'ENCRYPTION_SERVER' Is Set to 'REQUIRED' (Automated)

Level: L1

To remediate this recommendation:
Use a text editor such as vi to set the sqlnet.

```text
encryption_server = required
```

## 2.3.2 Ensure 'SQLNET.CRYPTO_CHECKSUM_SERVER' Is Set to 'REQUIRED' (Automated)

Level: L1

To remediate this recommendation:
Use a text editor such as vi to set:

```text
sqlnet.crypto_checksum_server = required
```

## 3.1 Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less than or Equal to '5' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT FAILED_LOGIN_ATTEMPTS 5;
```

## 3.2 Ensure 'PASSWORD_LOCK_TIME' Is Greater than or Equal to '1' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_LOCK_TIME 1;
```

## 3.3 Ensure 'PASSWORD_LIFE_TIME' Is Less than or Equal to '90' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_LIFE_TIME 90;
```

## 3.4 Ensure 'PASSWORD_REUSE_MAX' Is Greater than or Equal to '20' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_REUSE_MAX 20;
```

## 3.5 Ensure 'PASSWORD_REUSE_TIME' Is Greater than or Equal to '365' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_REUSE_TIME 365;
```

## 3.6 Ensure 'PASSWORD_GRACE_TIME' Is Less than or Equal to '5' (Automated)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_GRACE_TIME 5;
```

## 3.7 Ensure 'PASSWORD_VERIFY_FUNCTION' Is Set for All Profiles (Automated)

Level: L1

Create a custom password verification function which fulfills the password requirements
of the organization.

## 3.8 Ensure 'SESSIONS_PER_USER' Is Less than or Equal to '10' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT SESSIONS_PER_USER 10;
```

## 3.9 Ensure 'INACTIVE_ACCOUNT_TIME' Is Less than or Equal to '120' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT INACTIVE_ACCOUNT_TIME 120;
```

## 4.1 Ensure All Default Passwords Are Changed (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.
• Manually issue the following SQL statement for each USERNAME returned in the

## 4.2 Ensure All Sample Data And Users Have Been Removed (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
run the drop script.

```text
$ORACLE_HOME/demo/schema/drop_sch.sql
```

Then, execute the following SQL statement.

```text
DROP USER SCOTT CASCADE;
```

Note: The recyclebin is not set to OFF within the default drop script, which means that
the data will still be present in your environment until the recyclebin is emptied.

## 4.3 Ensure 'DBA_USERS.AUTHENTICATION_TYPE' Is Not Set to 'EXTERNAL' for Any User (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
ALTER USER <username> IDENTIFIED BY <password>;
```

## 4.4 Ensure No Users Are Assigned the 'DEFAULT' Profile (Automated)

Level: L1

To remediate this recommendation, execute the following SQL statement for each user
returned by the audit query using a functional-appropriate profile, keeping in mind if this
is granted in both container and pluggable database, you must connect to both places
to revoke.

```text
ALTER USER <username> PROFILE <appropriate_profile>;
```

## 4.5 Ensure 'SYS.USER$MIG' Has Been Dropped (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
DROP TABLE SYS.USER$MIG;
```

## 4.6 Ensure No Public Database Links Exist (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
DROP PUBLIC DATABASE LINK <DB_LINK>;
```

## 5.1.1.1 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Network" Packages (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_LDAP FROM PUBLIC;
REVOKE EXECUTE ON UTL_INADDR FROM PUBLIC;
REVOKE EXECUTE ON UTL_TCP FROM PUBLIC;
REVOKE EXECUTE ON UTL_MAIL FROM PUBLIC;
REVOKE EXECUTE ON UTL_SMTP FROM PUBLIC;
REVOKE EXECUTE ON UTL_DBWS FROM PUBLIC;
REVOKE EXECUTE ON UTL_ORAMTS FROM PUBLIC;
REVOKE EXECUTE ON UTL_HTTP FROM PUBLIC;
REVOKE EXECUTE ON HTTPURITYPE FROM PUBLIC;
```

## 5.1.1.2 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "File System" Packages (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_ADVISOR FROM PUBLIC;
REVOKE EXECUTE ON DBMS_LOB FROM PUBLIC;
REVOKE EXECUTE ON UTL_FILE FROM PUBLIC;
```

## 5.1.1.3 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Encryption" Packages (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_CRYPTO FROM PUBLIC;
REVOKE EXECUTE ON DBMS_OBFUSCATION_TOOLKIT FROM PUBLIC;
REVOKE EXECUTE ON DBMS_RANDOM FROM PUBLIC;
```

## 5.1.1.4 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Java" Packages (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_JAVA FROM PUBLIC;
REVOKE EXECUTE ON DBMS_JAVA_TEST FROM PUBLIC;
```

## 5.1.1.5 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Job Scheduler" Packages (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_JOB FROM PUBLIC;
REVOKE EXECUTE ON DBMS_SCHEDULER FROM PUBLIC;
```

## 5.1.1.6 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "SQL Injection Helper" Packages (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_SQL FROM PUBLIC;
REVOKE EXECUTE ON DBMS_XMLGEN FROM PUBLIC;
REVOKE EXECUTE ON DBMS_XMLQUERY FROM PUBLIC;
REVOKE EXECUTE ON DBMS_XMLSAVE FROM PUBLIC;
REVOKE EXECUTE ON DBMS_XMLSTORE FROM PUBLIC;
REVOKE EXECUTE ON DBMS_AW FROM PUBLIC;
REVOKE EXECUTE ON OWA_UTIL FROM PUBLIC;
REVOKE EXECUTE ON DBMS_REDACT FROM PUBLIC;
```

## 5.1.1.7 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "DBMS_CREDENTIAL" Package (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_CREDENTIAL FROM PUBLIC;
```

## 5.1.2.1 Ensure 'EXECUTE' is not granted to 'PUBLIC' on "Non- default" Packages (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_BACKUP_RESTORE FROM PUBLIC;
REVOKE EXECUTE ON DBMS_FILE_TRANSFER FROM PUBLIC;
REVOKE EXECUTE ON DBMS_SYS_SQL FROM PUBLIC;
REVOKE EXECUTE ON DBMS_REPCAT_SQL_UTL FROM PUBLIC;
REVOKE EXECUTE ON INITJVMAUX FROM PUBLIC;
REVOKE EXECUTE ON DBMS_AQADM_SYS FROM PUBLIC;
REVOKE EXECUTE ON DBMS_STREAMS_RPC FROM PUBLIC;
REVOKE EXECUTE ON DBMS_PRVTAQIM FROM PUBLIC;
REVOKE EXECUTE ON LTADM FROM PUBLIC;
REVOKE EXECUTE ON DBMS_IJOB FROM PUBLIC;
REVOKE EXECUTE ON DBMS_PDB_EXEC_SQL FROM PUBLIC;
```

## 5.1.3.1 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'AUD$' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE ALL ON AUD$ FROM <grantee>;
```

## 5.1.3.2 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'DBA_%' (Automated)

Level: L1

Replace \<Non-DBA/SYS grantee\> in the query below, with the Oracle login(s) or role(s)
returned from the associated audit procedure and execute, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke:

```text
REVOKE ALL ON <DBA_%> FROM <Non-DBA/SYS grantee>;
```

## 5.1.3.3 Ensure 'ALL' Is Revoked on 'Sensitive' Tables (Automated)

Level: L1

Execute applicable SQLs listed below to remediate:

```text
REVOKE ALL ON SYS.CDB_LOCAL_ADMINAUTH$ FROM <grantee>;
REVOKE ALL ON SYS.DEFAULT_PWD$ FROM <grantee>;
REVOKE ALL ON SYS.ENC$ FROM <grantee>;
REVOKE ALL ON SYS.HISTGRM$ FROM <grantee>;
REVOKE ALL ON SYS.HIST_HEAD$ FROM <grantee>;
REVOKE ALL ON SYS.LINK$ FROM <grantee>;
REVOKE ALL ON SYS.PDB_SYNC$ FROM <grantee>;
REVOKE ALL ON SYS.SCHEDULER$_CREDENTIAL FROM <grantee>;
REVOKE ALL ON SYS.USER$ FROM <grantee>;
REVOKE ALL ON SYS.USER_HISTORY$ FROM <grantee>;
REVOKE ALL ON SYS.XS$VERIFIERS FROM <grantee>;
```

## 5.2.1 Ensure '%ANY%' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE '<ANY Privilege>' FROM <grantee>;
```

## 5.2.2 Ensure 'DBA_SYS_PRIVS.%' Is Revoked from Unauthorized 'GRANTEE' with 'ADMIN_OPTION' Set to 'YES' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE <privilege> FROM <grantee>;
```

## 5.2.3 Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'OUTLN' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ANY PROCEDURE FROM OUTLN;
```

## 5.2.4 Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'DBSNMP' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ANY PROCEDURE FROM DBSNMP;
```

## 5.2.5 Ensure 'SELECT ANY DICTIONARY' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE SELECT ANY DICTIONARY FROM <grantee>;
```

## 5.2.6 Ensure 'SELECT ANY TABLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE SELECT ANY TABLE FROM <grantee>;
```

## 5.2.7 Ensure 'AUDIT SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE AUDIT SYSTEM FROM <grantee>;
```

## 5.2.8 Ensure 'EXEMPT ACCESS POLICY' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXEMPT ACCESS POLICY FROM <grantee>;
```

## 5.2.9 Ensure 'BECOME USER' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE BECOME USER FROM <grantee>;
```

## 5.2.10 Ensure 'CREATE PROCEDURE' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE CREATE PROCEDURE FROM <grantee>;
```

## 5.2.11 Ensure 'ALTER SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE ALTER SYSTEM FROM <grantee>;
```

## 5.2.12 Ensure 'CREATE ANY LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE CREATE ANY LIBRARY FROM <grantee>;
```

## 5.2.13 Ensure 'CREATE LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE CREATE LIBRARY FROM <grantee>;
```

## 5.2.14 Ensure 'GRANT ANY OBJECT PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE GRANT ANY OBJECT PRIVILEGE FROM <grantee>;
```

## 5.2.15 Ensure 'GRANT ANY ROLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE GRANT ANY ROLE FROM <grantee>;
```

## 5.2.16 Ensure 'GRANT ANY PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE GRANT ANY PRIVILEGE FROM <grantee>;
```

## 5.3.1 Ensure 'SELECT_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE SELECT_CATALOG_ROLE FROM <grantee>;
```

## 5.3.2 Ensure 'EXECUTE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE_CATALOG_ROLE FROM <grantee>;
```

## 5.3.3 Ensure 'DBA' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE DBA FROM <grantee>;
```

## 5.3.4 Ensure AUDIT_ADMIN' Is Revoked from Unauthorized 'GRANTEE' (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE AUDIT_ADMIN FROM <grantee>;
```

## 6.1.1 Ensure the 'USER' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT USER;
```

## 6.1.2 Ensure the 'ROLE' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT ROLE;
```

## 6.1.3 Ensure the 'SYSTEM GRANT' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT SYSTEM GRANT;
```

## 6.1.4 Ensure the 'PROFILE' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT PROFILE;
```

## 6.1.5 Ensure the 'DATABASE LINK' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT DATABASE LINK;
```

## 6.1.6 Ensure the 'PUBLIC DATABASE LINK' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT PUBLIC DATABASE LINK;
```

## 6.1.7 Ensure the 'PUBLIC SYNONYM' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT PUBLIC SYNONYM;
```

## 6.1.8 Ensure the 'SYNONYM' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT SYNONYM;
```

## 6.1.9 Ensure the 'DIRECTORY' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT DIRECTORY;
```

## 6.1.10 Ensure the 'SELECT ANY DICTIONARY' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT SELECT ANY DICTIONARY;
```

## 6.1.11 Ensure the 'GRANT ANY OBJECT PRIVILEGE' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this
needs to be done in both container and pluggable database, you must connect to both
places to do the audit statement.

```text
AUDIT GRANT ANY OBJECT PRIVILEGE;
```

## 6.1.12 Ensure the 'GRANT ANY PRIVILEGE' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT GRANT ANY PRIVILEGE;
```

## 6.1.13 Ensure the 'DROP ANY PROCEDURE' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT DROP ANY PROCEDURE;
```

## 6.1.14 Ensure the 'ALL' Audit Option on 'SYS.AUD$' Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT ALL ON SYS.AUD$ BY ACCESS;
```

## 6.1.15 Ensure the 'PROCEDURE' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT PROCEDURE;
```

## 6.1.16 Ensure the 'ALTER SYSTEM' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT ALTER SYSTEM;
```

## 6.1.17 Ensure the 'TRIGGER' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT TRIGGER;
```

## 6.1.18 Ensure the 'CREATE SESSION' Audit Option Is Enabled (Automated)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT SESSION;
```

## 6.2.1 Ensure the 'CREATE USER' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE USER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.2 Ensure the 'ALTER USER' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER USER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.3 Ensure the 'DROP USER' Audit Option Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP USER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.4 Ensure the 'CREATE ROLE' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE ROLE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.5 Ensure the 'ALTER ROLE' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER ROLE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.6 Ensure the 'DROP ROLE' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP ROLE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.7 Ensure the 'GRANT' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
GRANT;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.8 Ensure the 'REVOKE' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
REVOKE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.9 Ensure the 'CREATE PROFILE' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE PROFILE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.10 Ensure the 'ALTER PROFILE' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER PROFILE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.11 Ensure the 'DROP PROFILE' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP PROFILE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.12 Ensure the 'CREATE DATABASE LINK' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE DATABASE LINK;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.13 Ensure the 'ALTER DATABASE LINK' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER DATABASE LINK;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.14 Ensure the 'DROP DATABASE LINK' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP DATABASE LINK;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.15 Ensure the 'CREATE SYNONYM' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE SYNONYM;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.16 Ensure the 'ALTER SYNONYM' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER SYNONYM;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.17 Ensure the 'DROP SYNONYM' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP SYNONYM;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.18 Ensure the 'SELECT ANY DICTIONARY' Privilege Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
PRIVILEGES
SELECT ANY DICTIONARY;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.19 Ensure the 'AUDSYS.AUD$UNIFIED' Access Audit Is Enabled (Automated)

Level: L1

For Oracle 12.2 and above, execute the following SQL statement to remediate this
setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALL on AUDSYS.AUD$UNIFIED;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.20 Ensure the 'CREATE PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE PROCEDURE,
CREATE FUNCTION,
CREATE PACKAGE,
CREATE PACKAGE BODY;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.21 Ensure the 'ALTER PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER PROCEDURE,
ALTER FUNCTION,
ALTER PACKAGE,
ALTER PACKAGE BODY;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.22 Ensure the 'DROP PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP PROCEDURE,
DROP FUNCTION,
DROP PACKAGE,
DROP PACKAGE BODY;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.23 Ensure the 'ALTER SYSTEM' Action Audit is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER SYSTEM;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.24 Ensure the 'CREATE TRIGGER' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE TRIGGER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.25 Ensure the 'ALTER TRIGGER' Action Audit IS Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER TRIGGER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.26 Ensure the 'DROP TRIGGER' Action Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP TRIGGER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.

## 6.2.27 Ensure the 'LOGON' AND 'LOGOFF' Actions Audit Is Enabled (Automated)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
LOGON,
LOGOFF;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the
CREATE AUDIT POLICY statement.
