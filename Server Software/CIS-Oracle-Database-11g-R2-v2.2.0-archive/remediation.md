# Remediation steps - CIS Oracle Database 11g R2 Benchmark v2.2.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure the Appropriate Version/Patches for Oracle Software Is Installed (Scored)

Level: L1

Download and apply the latest quarterly Critical Patch Update patches.

## 1.2 Ensure All Default Passwords Are Changed (Scored)

Level: L1

To remediate this recommendation, you may perform either of the following actions.
• Manually issue the following SQL statement for each USERNAME returned in the

## 1.3 Ensure All Sample Data And Users Have Been Removed (Scored)

Level: L1

To remediate this setting, it is recommended that you execute the following SQL script.

```text
$ORACLE_HOME/demo/schema/drop_sch.sql
```

NOTE: The recyclebin is not set to OFF within the default drop script, which means that
the data will still be present in your environment until the recyclebin is emptied.

## 2.1.1 Ensure 'SECURE_CONTROL_<listener_name>' Is Set In 'listener.ora' (Scored)

Level: L1

Set the SECURE_CONTROL_\<listener_name\> for each defined listener in the listener.ora
file, according to the needs of the organization.

## 2.1.2 Ensure 'extproc' Is Not Present in 'listener.ora' (Scored)

Level: L1

Remove extproc from the listener.ora file.

## 2.1.3 Ensure 'ADMIN_RESTRICTIONS_<listener_name>' Is Set to 'ON' (Scored)

Level: L1

Use a text editor such as vi to set the ADMIN_RESTRICTIONS_\<listener_name\> to the value
ON.

## 2.1.4 Ensure 'SECURE_REGISTER_<listener_name>' Is Set to 'TCPS' or 'IPC' (Scored)

Level: L1

Use a text editor such as vi to set the SECURE_REGISTER_\<listener_name\>=TCPS or
SECURE_REGISTER_\<listener_name\>=IPC for each listener found in
$ORACLE_HOME/network/admin/listener.ora.

## 2.2.1 Ensure 'AUDIT_SYS_OPERATIONS' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET AUDIT_SYS_OPERATIONS = TRUE SCOPE=SPFILE;
```

## 2.2.2 Ensure 'AUDIT_TRAIL' Is Set to 'OS', 'DB', 'XML', 'DB,EXTENDED', or 'XML,EXTENDED' (Scored)

Level: L1

To remediate this setting execute one of the following SQL statements.

```text
ALTER SYSTEM SET AUDIT_TRAIL = DB SCOPE = SPFILE;
ALTER SYSTEM SET AUDIT_TRAIL = DB, EXTENDED SCOPE = SPFILE;
ALTER SYSTEM SET AUDIT_TRAIL = OS SCOPE = SPFILE;
ALTER SYSTEM SET AUDIT_TRAIL = XML SCOPE = SPFILE;
ALTER SYSTEM SET AUDIT_TRAIL = XML, EXTENDED SCOPE = SPFILE;
```

## 2.2.3 Ensure 'GLOBAL_NAMES' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET GLOBAL_NAMES = TRUE SCOPE = SPFILE;
```

## 2.2.4 Ensure 'LOCAL_LISTENER' Is Set Appropriately (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET LOCAL_LISTENER='[description]' SCOPE = BOTH;
```

Replace [description] with the appropriate description from your listener.ora file,
where that description sets the PROTOCOL parameter to IPC.  For example:

```text
ALTER SYSTEM SET LOCAL_LISTENER='(DESCRIPTION=(ADDRESS=(PROTOCOL=IPC)(KEY=REGISTER)))' SCOPE=BOTH;
```

## 2.2.5 Ensure 'O7_DICTIONARY_ACCESSIBILITY' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET O7_DICTIONARY_ACCESSIBILITY=FALSE SCOPE = SPFILE;
```

## 2.2.6 Ensure 'OS_ROLES' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET OS_ROLES = FALSE SCOPE = SPFILE;
```

## 2.2.7 Ensure 'REMOTE_LISTENER' Is Empty (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_LISTENER = '' SCOPE = SPFILE;
```

## 2.2.8 Ensure 'REMOTE_LOGIN_PASSWORDFILE' Is Set to 'NONE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_LOGIN_PASSWORDFILE = 'NONE' SCOPE = SPFILE;
```

## 2.2.9 Ensure 'REMOTE_OS_AUTHENT' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_OS_AUTHENT = FALSE SCOPE = SPFILE;
```

## 2.2.10 Ensure 'REMOTE_OS_ROLES' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET REMOTE_OS_ROLES = FALSE SCOPE = SPFILE;
```

## 2.2.11 Ensure 'UTIL_FILE_DIR' Is Empty (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET UTIL_FILE_DIR = '' SCOPE = SPFILE;
```

## 2.2.12 Ensure 'SEC_CASE_SENSITIVE_LOGON' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_CASE_SENSITIVE_LOGON = TRUE SCOPE = SPFILE;
```

## 2.2.13 Ensure 'SEC_MAX_FAILED_LOGIN_ATTEMPTS' Is Set to '10' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_MAX_FAILED_LOGIN_ATTEMPTS = 10 SCOPE = SPFILE;
```

## 2.2.14 Ensure 'SEC_PROTOCOL_ERROR_FURTHER_ACTION' Is Set to 'DELAY,3' or 'DROP,3' (Scored)

Level: L1

To remediate this setting execute one of the following SQL statements.

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = 'DELAY,3' SCOPE = SPFILE;
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = 'DROP,3' SCOPE = SPFILE;
```

## 2.2.15 Ensure 'SEC_PROTOCOL_ERROR_TRACE_ACTION' Is Set to 'LOG' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_PROTOCOL_ERROR_TRACE_ACTION=LOG SCOPE = SPFILE;
```

## 2.2.16 Ensure 'SEC_RETURN_SERVER_RELEASE_BANNER' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET SEC_RETURN_SERVER_RELEASE_BANNER = FALSE SCOPE = SPFILE;
```

## 2.2.17 Ensure 'SQL92_SECURITY' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET SQL92_SECURITY = TRUE SCOPE = SPFILE;
```

## 2.2.18 Ensure '_TRACE_FILES_PUBLIC' Is Set to 'FALSE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET "_trace_files_public" = FALSE SCOPE = SPFILE;
```

## 2.2.19 Ensure 'RESOURCE_LIMIT' Is Set to 'TRUE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE SCOPE = SPFILE;
```

## 3.1 Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less than or Equal to '5' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement.

```text
ALTER PROFILE DEFAULT LIMIT FAILED_LOGIN_ATTEMPTS 5;
```

## 3.2 Ensure 'PASSWORD_LOCK_TIME' Is Greater than or Equal to '1' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement.

```text
ALTER PROFILE DEFAULT LIMIT PASSWORD_LOCK_TIME 1;
```

## 3.3 Ensure 'PASSWORD_LIFE_TIME' Is Less than or Equal to '90' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement.

```text
ALTER PROFILE DEFAULT LIMIT PASSWORD_LIFE_TIME 90;
```

## 3.4 Ensure 'PASSWORD_REUSE_MAX' Is Greater than or Equal to '20' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement.

```text
ALTER PROFILE DEFAULT LIMIT PASSWORD_REUSE_MAX 20;
```

## 3.5 Ensure 'PASSWORD_REUSE_TIME' Is Greater than or Equal to '365' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement.

```text
ALTER PROFILE DEFAULT LIMIT PASSWORD_REUSE_TIME 365;
```

## 3.6 Ensure 'PASSWORD_GRACE_TIME' Is Less than or Equal to '5' (Scored)

Level: L1

Remediate this setting by executing the following SQL statement.

```text
ALTER PROFILE DEFAULT LIMIT PASSWORD_GRACE_TIME 5;
```

## 3.7 Ensure 'DBA_USERS.PASSWORD' Is Not Set to 'EXTERNAL' for Any User (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER USER <username> IDENTIFIED BY <password>;
```

## 3.8 Ensure 'PASSWORD_VERIFY_FUNCTION' Is Set for All Profiles (Scored)

Level: L1

Create a custom password verification function which fulfills the password requirements of
the organization.
From Oracle documentation: Oracle Database provides a sample password verification
function in the PL/SQL script UTLPWDMG.SQL (located in
ORACLE_BASE/ORACLE_HOME/RDBMS/ADMIN) that, when enabled, checks whether
users are correctly creating or modifying their passwords. The UTLPWDMG.SQL script
provides two password verification functions: one for previous releases of Oracle Database
and an updated version for Oracle Database Release 11g.
http://docs.oracle.com/cd/E25054_01/network.1111/e16543/authentication.htm

## 3.9 Ensure 'SESSIONS_PER_USER' Is Less than or Equal to '10' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
ALTER PROFILE DEFAULT LIMIT SESSIONS_PER_USER 10;
```

## 3.10 Ensure No Users Are Assigned the 'DEFAULT' Profile (Scored)

Level: L1

To remediate this recommendation execute the following SQL statement for each user
returned by the audit query using a functional-appropriate profile.

```text
ALTER USER <username> PROFILE <appropriate_profile>
```

4 Oracle User Access and Authorization Restrictions
The capability to use database resources at a given level, or user authorization rules, allows
for user manipulation of the various parts of the Oracle database.  These authorizations
must be structured to block unauthorized use and/or corruption of vital data and services
by setting restrictions on user capabilities, particularly those of the user PUBLIC. Such
security measures help to ensure that successful logins cannot be easily redirected.
IMPORTANT: Use caution when revoking privileges from PUBLIC. Oracle and third-party
products explicitly require default grants to PUBLIC for commonly used functions, objects,
and in view definitions. After revoking any privilege from PUBLIC, verify that applications
keep running properly. After revoking privileges from PUBLIC, recompile invalid database
objects. Specific grants to users and roles may be needed to make all objects valid.
Please see the following Oracle support document which provides further information and
SQL statements that can be used to determine dependencies that require explicit grants.
Be Cautious When Revoking Privileges Granted to PUBLIC (Doc ID 247093.1)
Always test database changes in Development and Test environments before making
changes to Production databases.
4.1 Default Public Privileges for Packages and Object Types
Revoke default public execute privileges from powerful packages and object types.

## 4.1.1 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_ADVISOR' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_ADVISOR FROM PUBLIC;
```

## 4.1.2 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_CRYPTO' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_CRYPTO FROM PUBLIC;
```

## 4.1.3 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_JAVA' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_JAVA FROM PUBLIC;
```

## 4.1.4 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_JAVA_TEST' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_JAVA_TEST FROM PUBLIC;
```

## 4.1.5 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_JOB' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_JOB FROM PUBLIC;
```

## 4.1.6 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_LDAP' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_LDAP FROM PUBLIC;
```

## 4.1.7 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_LOB' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_LOB FROM PUBLIC;
```

## 4.1.8 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_OBFUSCATION_TOOLKIT' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_OBFUSCATION_TOOLKIT FROM PUBLIC;
```

## 4.1.9 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_RANDOM' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_RANDOM FROM PUBLIC;
```

## 4.1.10 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_SCHEDULER' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_SCHEDULER FROM PUBLIC;
```

## 4.1.11 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_SQL' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_SQL FROM PUBLIC;
```

## 4.1.12 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_XMLGEN' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_XMLGEN FROM PUBLIC;
```

## 4.1.13 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_XMLQUERY' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_XMLQUERY FROM PUBLIC;
```

## 4.1.14 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_FILE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON UTL_FILE FROM PUBLIC;
```

## 4.1.15 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_INADDR' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON UTL_INADDR FROM PUBLIC;
```

## 4.1.16 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_TCP' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON UTL_TCP FROM PUBLIC;
```

## 4.1.17 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_MAIL' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON UTL_MAIL FROM PUBLIC;
```

## 4.1.18 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_SMTP' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON UTL_SMTP FROM PUBLIC;
```

## 4.1.19 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_DBWS' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON UTL_DBWS FROM 'PUBLIC';
```

## 4.1.20 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_ORAMTS' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON UTL_ORAMTS FROM PUBLIC;
```

## 4.1.21 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_HTTP' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON UTL_HTTP FROM PUBLIC;
```

## 4.1.22 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'HTTPURITYPE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON HTTPURITYPE FROM PUBLIC;
```

## 4.2.1 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_SYS_SQL' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_SYS_SQL FROM PUBLIC;
```

## 4.2.2 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_BACKUP_RESTORE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_BACKUP_RESTORE FROM PUBLIC;
```

## 4.2.3 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_AQADM_SYSCALLS' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_AQADM_SYSCALLS FROM PUBLIC;
```

## 4.2.4 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_REPCAT_SQL_UTL' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
revoke execute on DBMS_REPCAT_SQL_UTL FROM PUBLIC;
```

## 4.2.5 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'INITJVMAUX' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON INITJVMAUX FROM PUBLIC;
```

## 4.2.6 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_STREAMS_ADM_UTL' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_STREAMS_ADM_UTL FROM PUBLIC;
```

## 4.2.7 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_AQADM_SYS' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_AQADM_SYS FROM PUBLIC;
```

## 4.2.8 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_STREAMS_RPC' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_STREAMS_RPC FROM PUBLIC;
```

## 4.2.9 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_PRVTAQIM' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_PRVTAQIM FROM PUBLIC;
```

## 4.2.10 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'LTADM' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON LTADM FROM PUBLIC;
```

## 4.2.11 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'WWV_DBMS_SQL' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON WWV_DBMS_SQL FROM PUBLIC;
```

## 4.2.12 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'WWV_EXECUTE_IMMEDIATE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON WWV_EXECUTE_IMMEDIATE FROM PUBLIC;
```

## 4.2.13 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_IJOB' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_IJOB FROM PUBLIC;
```

## 4.2.14 Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_FILE_TRANSFER' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ON DBMS_FILE_TRANSFER FROM PUBLIC;
```

## 4.3.1 Ensure 'SELECT_ANY_DICTIONARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE SELECT_ANY_DICTIONARY FROM <grantee>;
```

## 4.3.2 Ensure 'SELECT ANY TABLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE SELECT ANY TABLE FROM <grantee>;
```

## 4.3.3 Ensure 'AUDIT SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE AUDIT SYSTEM FROM <grantee>;
```

## 4.3.4 Ensure 'EXEMPT ACCESS POLICY' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXEMPT ACCESS POLICY FROM <grantee>;
```

## 4.3.5 Ensure 'BECOME USER' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE BECOME USER FROM <grantee>;
```

## 4.3.6 Ensure 'CREATE_PROCEDURE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE CREATE PROCEDURE FROM <grantee>;
```

## 4.3.7 Ensure 'ALTER SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE ALTER SYSTEM FROM <grantee>;
```

## 4.3.8 Ensure 'CREATE ANY LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE CREATE ANY LIBRARY FROM <grantee>;
```

## 4.3.9 Ensure 'CREATE LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE CREATE LIBRARY FROM <grantee>;
```

## 4.3.10 Ensure 'GRANT ANY OBJECT PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE GRANT ANY OBJECT PRIVILEGE FROM <grantee>;
```

## 4.3.11 Ensure 'GRANT ANY ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE GRANT ANY ROLE FROM <grantee>;
```

## 4.3.12 Ensure 'GRANT ANY PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE GRANT ANY PRIVILEGE FROM <grantee>;
```

## 4.4.1 Ensure 'DELETE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE DELETE_CATALOG_ROLE FROM <grantee>;
```

## 4.4.2 Ensure 'SELECT_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE SELECT_CATALOG_ROLE FROM <grantee>;
```

## 4.4.3 Ensure 'EXECUTE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE_CATALOG_ROLE FROM <grantee>;
```

## 4.4.4 Ensure 'DBA' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE DBA FROM <grantee>;
```

## 4.5.1 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'AUD$' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE ALL ON AUD$ FROM <grantee>;
```

## 4.5.2 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'USER_HISTORY$' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE ALL ON USER_HISTORY$ FROM <grantee>;
```

## 4.5.3 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'LINK$' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE ALL ON LINK$ FROM <grantee>;
```

## 4.5.4 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'SYS.USER$' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE ALL ON SYS.USER$ FROM <username>;
```

## 4.5.5 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'DBA_%' (Scored)

Level: L1

Replace \<non-DBA/SYS grantee\>, in the query below, with the Oracle login(s) or role(s)
returned from the associated audit procedure and execute:

```text
REVOKE ALL ON DBA_ FROM <Non-DBA/SYS grantee>;
```

## 4.5.6 Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'SYS.SCHEDULER$_CREDENTIAL' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE ALL ON SYS.SCHEDULER$_CREDENTIAL FROM <username>;
```

## 4.5.7 Ensure 'SYS.USER$MIG' Has Been Dropped (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
DROP TABLE SYS.USER$MIG;
```

## 4.6 Ensure '%ANY%' Is Revoked from Unauthorized 'GRANTEE' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE '<ANY Privilege>' FROM <grantee>;
```

## 4.7 Ensure 'DBA_SYS_PRIVS.%' Is Revoked from Unauthorized 'GRANTEE' with 'ADMIN_OPTION' Set to 'YES' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE <privilege> FROM <grantee>;
```

## 4.8 Ensure Proxy Users Have Only 'CONNECT' Privilege (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE [PRIVILEGE] FROM <proxy_user>;
```

## 4.9 Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'OUTLN' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ANY PROCEDURE FROM OUTLN;
```

## 4.10 Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'DBSNMP' (Scored)

Level: L1

To remediate this setting execute the following SQL statement.

```text
REVOKE EXECUTE ANY PROCEDURE FROM DBSNMP;
```

5 Audit/Logging Policies and Procedures
The ability to audit database activities is among the most important of all database security
features. Decisions must be made regarding the scope of auditing since auditing has costs -
in storage for the audit trail and in performance impact on audited operations - and
perhaps even the database or system in general. There is also the additional cost to manage
(store, backup, secure) and review the data in audit trail.
Measures must be taken to protect the audit trail itself, for it may be targeted for alteration
or destruction to hide unauthorized activity. For an audit destination outside the database,
the recommendations are elsewhere in this document. Auditing recommendations for
potential database audit destinations is below.
Auditing "by session" typically creates fewer (until 11g) and slightly smaller audit records,
but is discouraged in most situations since there is some loss of fidelity (e.g. object privilege
GRANTEE). More detailed auditing creates larger audit records. The AUDIT_TRAIL
initialization parameter (for DB|XML, extended - or not) is the main determining factor for
the size of a given audit record - and a notable factor in the performance cost, although the
largest of the latter is DB versus OS or XML.
This section deals with standard Oracle auditing since auditing of privileged connections
(as sysdba or sysoper) is configured via the AUDIT_SYS_OPERATIONS initialization
parameter and is otherwise not configurable. The basic types of standard auditing are
object auditing, statement auditing and privilege auditing and each behaves differently.
Object auditing applies to specific objects for which it is invoked and always applies to all
users. This type of auditing is usually employed to audit application-specific sensitive
objects, but can be used to protect the audit trail in the database.
Privilege auditing audits the use of specific system privileges, but typically only if the user
actually possesses the audited privilege. Attempts that fail for lack of the audited privilege
are typically not audited. This is the main weakness of privilege auditing and why
statement auditing is usually preferred, if the option exists.
Statement auditing audits the issuance of certain types of statements, usually without
regard to privilege or lack thereof. Both privilege and statement audits may be specified for
specific users or all users (the default).

## 5.1 Enable 'USER' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT USER;
```

## 5.2 Enable 'ALTER USER' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT ALTER USER;
```

## 5.3 Enable 'DROP USER' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT DROP USER;
```

## 5.4 Enable 'ROLE' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting:

```text
AUDIT ROLE;
```

## 5.5 Enable 'SYSTEM GRANT' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT SYSTEM GRANT;
```

## 5.6 Enable 'PROFILE' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT PROFILE;
```

## 5.7 Enable 'ALTER PROFILE' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT ALTER PROFILE;
```

## 5.8 Enable 'DROP PROFILE' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT DROP PROFILE;
```

## 5.9 Enable 'DATABASE LINK' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT DATABASE LINK;
```

## 5.10 Enable 'PUBLIC DATABASE LINK' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT PUBLIC DATABASE LINK;
```

## 5.11 Enable 'PUBLIC SYNONYM' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT PUBLIC SYNONYM;
```

## 5.12 Enable 'SYNONYM' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT SYNONYM;
```

## 5.13 Enable 'GRANT DIRECTORY' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT GRANT DIRECTORY;
```

## 5.14 Enable 'SELECT ANY DICTIONARY' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT SELECT ANY DICTIONARY;
```

## 5.15 Enable 'GRANT ANY OBJECT PRIVILEGE' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT GRANT ANY OBJECT PRIVILEGE;
```

## 5.16 Enable 'GRANT ANY PRIVILEGE' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT GRANT ANY PRIVILEGE;
```

## 5.17 Enable 'DROP ANY PROCEDURE' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT DROP ANY PROCEDURE;
```

## 5.18 Enable 'ALL' Audit Option on 'SYS.AUD$' (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT ALL ON SYS.AUD$ BY ACCESS;
```

## 5.19 Enable 'PROCEDURE' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT PROCEDURE;
```

## 5.20 Enable 'ALTER SYSTEM' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT ALTER SYSTEM;
```

## 5.21 Enable 'TRIGGER' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT TRIGGER;
```

## 5.22 Enable 'CREATE SESSION' Audit Option (Scored)

Level: L1

Execute the following SQL statement to remediate this setting.

```text
AUDIT SESSION;
```
