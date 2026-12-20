# Remediation steps - CIS Oracle Database 12c Benchmark v3.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure the Appropriate Version/Patches for Oracle Software Is Installed (Not Scored)

Level: L1

Perform the following step for remediation:
Download and apply the latest quarterly Critical Patch Update patches.

## 2.1.1 Ensure 'SECURE_CONTROL_' Is Set In 'listener.ora' (Scored)

Level: L1

To remediate this recommendation:
Set the SECURE_CONTROL_\<listener_name\> for each defined listener in the listener.ora
file.

## 2.1.2 Ensure 'extproc' Is Not Present in 'listener.ora' (Scored)

Level: L1

To remediate this recommendation:
Remove extproc from the listener.ora file.

## 2.1.3 Ensure 'ADMIN_RESTRICTIONS_' Is Set to 'ON' (Scored)

Level: L1

To remediate this recommendation:
Use a text editor such as vi to set the admin_restrictions_\<listener_name\> to the value
ON.

## 2.1.4 Ensure 'SECURE_REGISTER_' Is Set to 'TCPS' or 'IPC' (Scored)

Level: L1

To remediate this recommendation:
Use a text editor such as vi to set the SECURE_REGISTER_\<listener_name\>=TCPS or
SECURE_REGISTER_\<listener_name\>=IPC for each listener found in
$ORACLE_HOME/network/admin/listener.ora.

## 2.2.1 Ensure 'AUDIT_SYS_OPERATIONS' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement and restart the instance.

```text
ALTER SYSTEM SET AUDIT_SYS_OPERATIONS = TRUE SCOPE=SPFILE;
```

## 2.2.2 Ensure 'AUDIT_TRAIL' Is Set to 'DB', 'XML', 'OS', 'DB,EXTENDED', or 'XML,EXTENDED' (Scored)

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

## 2.2.3 Ensure 'GLOBAL_NAMES' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET GLOBAL_NAMES = TRUE SCOPE = SPFILE;
```

## 2.2.4 Ensure 'O7_DICTIONARY_ACCESSIBILITY' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET O7_DICTIONARY_ACCESSIBILITY=FALSE SCOPE = SPFILE;
```

## 2.2.5 Ensure 'OS_ROLES' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET OS_ROLES = FALSE SCOPE = SPFILE;
```

## 2.2.6 Ensure 'REMOTE_LISTENER' Is Empty (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_LISTENER = '' SCOPE = SPFILE;
```

## 2.2.7 Ensure 'REMOTE_LOGIN_PASSWORDFILE' Is Set to 'NONE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_LOGIN_PASSWORDFILE = 'NONE' SCOPE = SPFILE;
```

## 2.2.8 Ensure 'REMOTE_OS_AUTHENT' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_OS_AUTHENT = FALSE SCOPE = SPFILE;
```

## 2.2.9 Ensure 'REMOTE_OS_ROLES' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_OS_ROLES = FALSE SCOPE = SPFILE;
```

## 2.2.10 Ensure 'UTL_FILE_DIR' Is Empty (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET UTL_FILE_DIR = '' SCOPE = SPFILE;
```

## 2.2.11 Ensure 'SEC_CASE_SENSITIVE_LOGON' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_CASE_SENSITIVE_LOGON = TRUE SCOPE = SPFILE;
```

## 2.2.12 Ensure 'SEC_MAX_FAILED_LOGIN_ATTEMPTS' Is '3' or Less (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_MAX_FAILED_LOGIN_ATTEMPTS = 3 SCOPE = SPFILE;
```

## 2.2.13 Ensure 'SEC_PROTOCOL_ERROR_FURTHER_ACTION' Is Set to 'DROP,3' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = 'DROP,3' SCOPE = SPFILE;
```

## 2.2.14 Ensure 'SEC_PROTOCOL_ERROR_TRACE_ACTION' Is Set to 'LOG' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_TRACE_ACTION=LOG SCOPE = SPFILE;
```

## 2.2.15 Ensure 'SEC_RETURN_SERVER_RELEASE_BANNER' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_RETURN_SERVER_RELEASE_BANNER = FALSE SCOPE = SPFILE;
```

## 2.2.16 Ensure 'SQL92_SECURITY' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET SQL92_SECURITY = TRUE SCOPE = SPFILE;
```

## 2.2.17 Ensure '_trace_files_public' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET "_trace_files_public" = FALSE SCOPE = SPFILE;
```

## 2.2.18 Ensure 'RESOURCE_LIMIT' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement.

```text
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE SCOPE = SPFILE;
```

## 3.1 Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less than or Equal to '5' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE returned
by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT FAILED_LOGIN_ATTEMPTS 5;
```

Notes:
Warning: One great concern with the above is the possibility of this setting being exploited
to craft a DDoS attack by using the row-locking delay between failed login attempts (see
Oracle Bug 7715339 – Logon failures causes “row cache lock” waits – Allow disable of logon
delay [ID 7715339.8], so the configuration of this setting depends on using the bug
workaround). Also, while the setting for the FAILED_LOGIN_ATTEMPTS value can also be set
in sqlnet.ora, this only applies to listed users. The similar setting used to block a DDoS,
the SEC_MAX_FAILED_LOGIN_ATTEMPTS initialization parameter, can be used to protect
unauthorized intruders from attacking the server processes for applications, but this
setting does not protect against unauthorized attempts via valid usernames.

## 3.2 Ensure 'PASSWORD_LOCK_TIME' Is Greater than or Equal to '1' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE returned
by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_LOCK_TIME 1;
```

## 3.3 Ensure 'PASSWORD_LIFE_TIME' Is Less than or Equal to '90' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE
returned by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_LIFE_TIME 90;
```

## 3.4 Ensure 'PASSWORD_REUSE_MAX' Is Greater than or Equal to '20' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE returned
by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_REUSE_MAX 20;
```

Notes:
The above restriction should be applied along with the PASSWORD_REUSE_TIME setting.

## 3.5 Ensure 'PASSWORD_REUSE_TIME' Is Greater than or Equal to '365' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE returned
by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_REUSE_TIME 365;
```

Notes:
The above restriction should be applied along with the PASSWORD_REUSE_MAX setting.

## 3.6 Ensure 'PASSWORD_GRACE_TIME' Is Less than or Equal to '5' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement for each PROFILE returned
by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT PASSWORD_GRACE_TIME 5;
```

## 3.7 Ensure 'PASSWORD_VERIFY_FUNCTION' Is Set for All Profiles (Scored)

Level: L1

Create a custom password verification function which fulfills the password requirements of
the organization.

## 3.8 Ensure 'SESSIONS_PER_USER' Is Less than or Equal to '10' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement for each PROFILE returned
by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT SESSIONS_PER_USER 10;
```

Notes:
The SESSIONS_PER_USER profile management capability was created to prevent resource(s)
exhaustion at a time when resource usage was very expensive. As current database design
may require much higher limits on this parameter if one "user" handles all processing for
specific types of batch/customer connections, this must be handled via a new user profile.

## 3.9 Ensure 'INACTIVE_ACCOUNT_TIME' Is Less than or Equal to '120' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement for each PROFILE returned
by the audit procedure.

```text
ALTER PROFILE <profile_name> LIMIT INACTIVE_ACCOUNT_TIME 10;
```

Notes:
The SESSIONS_PER_USER profile management capability was created to prevent resource(s)
exhaustion at a time when resource usage was very expensive. As current database design
may require much higher limits on this parameter if one "user" handles all processing for
specific types of batch/customer connections, this must be handled via a new user profile.

## 4.1 Ensure All Default Passwords Are Changed (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.
• Manually issue the following SQL statement for each USERNAME returned in the

## 4.2 Ensure All Sample Data And Users Have Been Removed (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to run
the drop script.

```text
$ORACLE_HOME/demo/schema/drop_sch.sql
```

Then, execute the following SQL statement.

```text
DROP USER SCOTT CASCADE;
```

Note: The recyclebin is not set to OFF within the default drop script, which means that the
data will still be present in your environment until the recyclebin is emptied.

## 4.3 Ensure 'DBA_USERS.AUTHENTICATION_TYPE' Is Not Set to 'EXTERNAL' for Any User (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
ALTER USER <username> IDENTIFIED BY <password>;
```

Notes:
The PASSWORD keyword (column) used in the SQL for prior Oracle versions has been
deprecated from version 11.2 onward in favor of the new AUTHENTICATION_TYPE keyword
(column) for the DBA_USERS table. However, the PASSWORD column has still been retained for
backward compatibility.

## 4.4 Ensure No Users Are Assigned the 'DEFAULT' Profile (Scored)

Level: L1

To remediate this recommendation, execute the following SQL statement for each user
returned by the audit query using a functional-appropriate profile, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
ALTER USER <username> PROFILE <appropriate_profile>;
```

## 4.5 Ensure 'SYS.USER$MIG' Has Been Dropped (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
DROP TABLE SYS.USER$MIG;
```

## 4.6 Ensure No Public Database Links Exist (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
DROP PUBLIC DATABASE LINK <DB_LINK>;
```

## 5.1.1.1 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Network" Packages (Scored)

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

## 5.1.1.2 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "File System" Packages (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_ADVISOR FROM PUBLIC;
REVOKE EXECUTE ON DBMS_LOB FROM PUBLIC;
REVOKE EXECUTE ON UTL_FILE FROM PUBLIC;
```

## 5.1.1.3 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Encryption" Packages (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_CRYPTO FROM PUBLIC;
REVOKE EXECUTE ON DBMS_OBFUSCATION_TOOLKIT FROM PUBLIC;
REVOKE EXECUTE ON DBMS_RANDOM FROM PUBLIC;
```

## 5.1.1.4 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Java" Packages (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_JAVA FROM PUBLIC;
REVOKE EXECUTE ON DBMS_JAVA_TEST FROM PUBLIC;
```

## 5.1.1.5 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Job Scheduler" Packages (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_JOB FROM PUBLIC;
REVOKE EXECUTE ON DBMS_SCHEDULER FROM PUBLIC;
```

## 5.1.1.6 Ensure 'EXECUTE' is revoked from 'PUBLIC' on "SQL Injection Helper" Packages (Scored)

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

## 5.1.2.1 Ensure 'EXECUTE' is not granted to 'PUBLIC' on "Non-default" Packages (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ON DBMS_BACKUP_RESTORE FROM PUBLIC;
REVOKE EXECUTE ON DBMS_FILE_TRANSFER FROM PUBLIC;
REVOKE EXECUTE ON DBMS_SYS_SQL FROM PUBLIC;
REVOKE EXECUTE ON DBMS_AQADM_SYSCALLS FROM PUBLIC;
REVOKE EXECUTE ON DBMS_REPCAT_SQL_UTL FROM PUBLIC;
REVOKE EXECUTE ON INITJVMAUX FROM PUBLIC;
REVOKE EXECUTE ON DBMS_STREAMS_ADM_UTL FROM PUBLIC;
REVOKE EXECUTE ON DBMS_AQADM_SYS FROM PUBLIC;
REVOKE EXECUTE ON DBMS_STREAMS_RPC FROM PUBLIC;
REVOKE EXECUTE ON DBMS_PRVTAQIM FROM PUBLIC;
REVOKE EXECUTE ON LTADM FROM PUBLIC;
REVOKE EXECUTE ON WWV_DBMS_SQL FROM PUBLIC;
REVOKE EXECUTE ON WWV_EXECUTE_IMMEDIATE FROM PUBLIC;
REVOKE EXECUTE ON DBMS_IJOB FROM PUBLIC;
REVOKE EXECUTE ON DBMS_PDB_EXEC_SQL FROM PUBLIC;
```

## 5.1.3.1 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'AUD$' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE ALL ON AUD$ FROM <grantee>;
```

## 5.1.3.2 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'DBA_%' (Scored)

Level: L1

Replace \<Non-DBA/SYS grantee\> in the query below, with the Oracle login(s) or role(s)
returned from the associated audit procedure and execute, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke:

```text
REVOKE ALL ON <DBA_%> FROM <Non-DBA/SYS grantee>;
```

## 5.1.3.3 Ensure 'ALL' Is Revoked on 'Sensitive' Tables (Scored)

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

## 5.2.1 Ensure '%ANY%' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE '<ANY Privilege>' FROM <grantee>;
```

## 5.2.2 Ensure 'DBA_SYS_PRIVS.%' Is Revoked from Unauthorized 'GRANTEE' with 'ADMIN_OPTION' Set to 'YES' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE <privilege> FROM <grantee>;
```

## 5.2.3 Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'OUTLN' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ANY PROCEDURE FROM OUTLN;
```

## 5.2.4 Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'DBSNMP' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE ANY PROCEDURE FROM DBSNMP;
```

## 5.2.5 Ensure 'SELECT ANY DICTIONARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE SELECT ANY DICTIONARY FROM <grantee>;
```

## 5.2.6 Ensure 'SELECT ANY TABLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE SELECT ANY TABLE FROM <grantee>;
```

## 5.2.7 Ensure 'AUDIT SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE AUDIT SYSTEM FROM <grantee>;
```

## 5.2.8 Ensure 'EXEMPT ACCESS POLICY' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXEMPT ACCESS POLICY FROM <grantee>;
```

## 5.2.9 Ensure 'BECOME USER' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE BECOME USER FROM <grantee>;
```

## 5.2.10 Ensure 'CREATE PROCEDURE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE CREATE PROCEDURE FROM <grantee>;
```

## 5.2.11 Ensure 'ALTER SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE ALTER SYSTEM FROM <grantee>;
```

## 5.2.12 Ensure 'CREATE ANY LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE CREATE ANY LIBRARY FROM <grantee>;
```

## 5.2.13 Ensure 'CREATE LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE CREATE LIBRARY FROM <grantee>;
```

## 5.2.14 Ensure 'GRANT ANY OBJECT PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE GRANT ANY OBJECT PRIVILEGE FROM <grantee>;
```

## 5.2.15 Ensure 'GRANT ANY ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE GRANT ANY ROLE FROM <grantee>;
```

## 5.2.16 Ensure 'GRANT ANY PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE GRANT ANY PRIVILEGE FROM <grantee>;
```

## 5.3.1 Ensure 'DELETE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE DELETE_CATALOG_ROLE FROM <grantee>;
```

## 5.3.2 Ensure 'SELECT_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE SELECT_CATALOG_ROLE FROM <grantee>;
```

## 5.3.3 Ensure 'EXECUTE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE EXECUTE_CATALOG_ROLE FROM <grantee>;
```

## 5.3.4 Ensure 'DBA' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this is
granted in both container and pluggable database, you must connect to both places to
revoke.

```text
REVOKE DBA FROM <grantee>;
```

## 6.1.1 Ensure the 'USER' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT USER;
```

## 6.1.2 Ensure the 'ROLE' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT ROLE;
```

Notes:
This option does not audit role grants and revokes.

## 6.1.3 Ensure the 'SYSTEM GRANT' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT SYSTEM GRANT;
```

## 6.1.4 Ensure the 'PROFILE' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT PROFILE;
```

Notes:
The statement auditing option audit PROFILE audits everything that the three privilege
audits audit CREATE PROFILE, audit DROP PROFILE and audit ALTER PROFILE do, but also
audits:
1. Attempts to create a profile by a user without the CREATE PROFILE system privilege.
2. Attempts to drop a profile by a user without the DROP PROFILE system privilege
3. Attempts to alter a profile by a user without the ALTER PROFILE system privilege.

## 6.1.5 Ensure the 'DATABASE LINK' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT DATABASE LINK;
```

## 6.1.6 Ensure the 'PUBLIC DATABASE LINK' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT PUBLIC DATABASE LINK;
```

## 6.1.7 Ensure the 'PUBLIC SYNONYM' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT PUBLIC SYNONYM;
```

## 6.1.8 Ensure the 'SYNONYM' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT SYNONYM;
```

## 6.1.9 Ensure the 'DIRECTORY' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT DIRECTORY;
```

## 6.1.10 Ensure the 'SELECT ANY DICTIONARY' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT SELECT ANY DICTIONARY;
```

## 6.1.11 Ensure the 'GRANT ANY OBJECT PRIVILEGE' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement, keeping in mind if this
needs to be done in both container and pluggable database, you must connect to both
places to do the audit statement.

```text
AUDIT GRANT ANY OBJECT PRIVILEGE;
```

Notes:
This does NOT audit all attempts to grant or revoke object privileges since this can also be
done by anyone who was granted an object privilege with the grant option. Also, this never
creates an audit record for anyone who does not hold the GRANT ANY OBJECT PRIVILEGE
system privilege. Therefore, many attempts, successful or not, to grant and revoke object
privileges are not audited by this.

## 6.1.12 Ensure the 'GRANT ANY PRIVILEGE' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT GRANT ANY PRIVILEGE;
```

Notes:
This does NOT audit all attempts to grant or revoke system privileges since this can also be
done by anyone who was granted a system privilege with the admin option. Also, this never
creates an audit record for anyone who does not hold the GRANT ANY PRIVILEGE system
privilege. Thus, many attempts, successful or not, to grant and revoke system privileges are
not audited by this.

## 6.1.13 Ensure the 'DROP ANY PROCEDURE' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT DROP ANY PROCEDURE;
```

## 6.1.14 Ensure the 'ALL' Audit Option on 'SYS.AUD$' Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT ALL ON SYS.AUD$ BY ACCESS;
```

## 6.1.15 Ensure the 'PROCEDURE' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT PROCEDURE;
```

Notes:
Not all auditing options work alike. In particular, the statement auditing option audit
PROCEDURE does indeed audit create and drop library as well as all types of procedures and
java schema objects. However, privilege audits do not work this way. So, for example, none
of audit CREATE ANY PROCEDURE, audit DROP ANY PROCEDURE, or audit CREATE
PROCEDURE will audit create or drop library activities. In statement auditing, PROCEDURE has
a larger scope than in privilege auditing, where it is specific to functions, packages and
procedures, but excludes libraries and perhaps other object types.
Audit PROCEDURE does not audit altering procedures, either in your own schema or in
another via the ALTER ANY PROCEDURE system privilege. There seems to be no statement
audit that is a better replacement for Audit ALTER ANY PROCEDURE, but beware that will
not create any audit records for users that do not have the privilege. Thus, attempts to alter
procedures in one's own schema are never audited, and attempts to alter procedures in
another's schema that fail for lack of the ALTER ANY PROCEDURE privilege are not audited.
This is simply a weakness in the current state of Oracle auditing. Fortunately, though, all
that the ALTER command can be used for regarding procedures, functions, packages and
libraries is compile options, so the inability to comprehensively audit alter procedure
activities and requests is not as bad as it would be for other object types (USER, PROFILE,
etc.)

## 6.1.16 Ensure the 'ALTER SYSTEM' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT ALTER SYSTEM;
```

## 6.1.17 Ensure the 'TRIGGER' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT TRIGGER;
```

Notes:
There is no current CIS recommendation to audit the use of the system privilege CREATE
TRIGGER, as there is for CREATE SYNONYM, CREATE PROCEDURE and some other types of
objects, so this is actually a scope escalation also - to audit such actions in one's own
schema. However, this is the only way to comprehensively audit things like attempts to
create, drop or alter triggers in another's schema if the user attempting to operation does
not hold the required ANY privilege - and these are exactly the sorts of things that should
raise a large red flag.
The statement auditing option audit TRIGGER audits almost everything that the three
privilege audits audit CREATE ANY TRIGGER, audit ALTER ANY TRIGGER and audit DROP
ANY TRIGGER do, but also audits:
1. Statements to create, drop, enable or disable a trigger in the user's own schema.
2. Attempts to create a trigger by a user without the CREATE TRIGGER system privilege.
3. Attempts to create a trigger in another schema by users without the CREATE ANY
TRIGGER privilege.
4. Attempts to drop a trigger in another schema by users without the DROP ANY
TRIGGER privilege.
5. Attempts to disable or enable a trigger in another schema by users without the
ALTER ANY TRIGGER privilege.
The one thing is audited by any of the three privilege audits that is not audited by this is
ALTER TRIGGER ...COMPILE if the trigger is in another's schema, which is audited by audit
ALTER ANY TRIGGER, but only if the user attempting the alteration actually holds the ALTER
ANY TRIGGER system privilege. Audit TRIGGER only audits ALTER TABLE or ALTER TRIGGER
statements used to enable or disable triggers. It does not audit ALTER TRIGGER or ALTER
TABLE statements used only with compile options.

## 6.1.18 Ensure the 'CREATE SESSION' Audit Option Is Enabled (Scored)

Level: L1

To remediate this setting, execute the following SQL statement in either the non multi-
tenant or container database, it does NOT need run in the pluggable.

```text
AUDIT SESSION;
```

Notes:
Although listed in the documentation as a privilege audit, audit CREATE SESSION actually
audits the CONNECT statement. This is evidenced by the undocumented audit CONNECT
which has the same result as audit SESSION or audit CREATE SESSION. There is no system
privilege named either SESSION or CONNECT (CONNECT is a role, not a system privilege). Also,
it behaves as statement auditing rather than privilege auditing in that it audits all attempts
to create a session, even if the user does not hold the CREATE SESSION system privilege.

## 6.2.1 Ensure the 'CREATE USER' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE USER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.2 Ensure the 'ALTER USER' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER USER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.3 Ensure the 'DROP USER' Audit Option Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP USER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.4 Ensure the 'CREATE ROLE' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE ROLE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.5 Ensure the 'ALTER ROLE' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER ROLE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.6 Ensure the 'DROP ROLE' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP ROLE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.7 Ensure the 'GRANT' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
GRANT;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.8 Ensure the 'REVOKE' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
REVOKE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.9 Ensure the 'CREATE PROFILE' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE PROFILE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.10 Ensure the 'ALTER PROFILE' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER PROFILE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.11 Ensure the 'DROP PROFILE' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP PROFILE;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.12 Ensure the 'CREATE DATABASE LINK' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE DATABASE LINK;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.13 Ensure the 'ALTER DATABASE LINK' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER DATABASE LINK;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.14 Ensure the 'DROP DATABASE LINK' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP DATABASE LINK;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.15 Ensure the 'CREATE SYNONYM' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE SYNONYM;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.16 Ensure the 'ALTER SYNONYM' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER SYNONYM;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.17 Ensure the 'DROP SYNONYM' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP SYNONYM;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.18 Ensure the 'SELECT ANY DICTIONARY' Privilege Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
PRIVILEGES
SELECT ANY DICTIONARY;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.19 Ensure the 'AUDSYS.AUD$UNIFIED' Access Audit Is Enabled (Scored)

Level: L1

For Oracle 12.2 and above, execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALL on AUDSYS.AUD$UNIFIED;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.20 Ensure the 'CREATE PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Scored)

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

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.21 Ensure the 'ALTER PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Scored)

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

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.22 Ensure the 'DROP PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Scored)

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

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.23 Ensure the 'ALTER SYSTEM' Privilege Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER SYSTEM;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.24 Ensure the 'CREATE TRIGGER' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
CREATE TRIGGER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.25 Ensure the 'ALTER TRIGGER' Action Audit IS Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
ALTER TRIGGER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.26 Ensure the 'DROP TRIGGER' Action Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
DROP TRIGGER;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.

## 6.2.27 Ensure the 'LOGON' AND 'LOGOFF' Actions Audit Is Enabled (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
ADD
ACTIONS
LOGON,
LOGOFF;
```

Note: If you do not have CIS_UNIFIED_AUDIT_POLICY, please create one using the CREATE
AUDIT POLICY statement.
