-- CIS Oracle Database 11g R2 Benchmark v2.2.0 (archived) - Level 1
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 2.2.1,2.2.2
-- There is no undo: save the current configuration first, and test on a test system.

-- === 2.2.1 | review | Ensure 'AUDIT_SYS_OPERATIONS' Is Set to 'TRUE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET AUDIT_SYS_OPERATIONS = TRUE SCOPE=SPFILE;

-- === 2.2.2 | review | Ensure 'AUDIT_TRAIL' Is Set to 'OS', 'DB', 'XML', 'DB,EXTENDED', or 'XML,EXTENDED' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET AUDIT_TRAIL = DB SCOPE = SPFILE;
-- ALTER SYSTEM SET AUDIT_TRAIL = DB, EXTENDED SCOPE = SPFILE;
-- ALTER SYSTEM SET AUDIT_TRAIL = OS SCOPE = SPFILE;
-- ALTER SYSTEM SET AUDIT_TRAIL = XML SCOPE = SPFILE;
-- ALTER SYSTEM SET AUDIT_TRAIL = XML, EXTENDED SCOPE = SPFILE;

-- === 2.2.3 | review | Ensure 'GLOBAL_NAMES' Is Set to 'TRUE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET GLOBAL_NAMES = TRUE SCOPE = SPFILE;

-- === 2.2.4 | review | Ensure 'LOCAL_LISTENER' Is Set Appropriately (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET LOCAL_LISTENER='[description]' SCOPE = BOTH;
--
-- ALTER SYSTEM SET LOCAL_LISTENER='(DESCRIPTION=(ADDRESS=(PROTOCOL=IPC)(KEY=REGISTER)))' SCOPE=BOTH;

-- === 2.2.5 | review | Ensure 'O7_DICTIONARY_ACCESSIBILITY' Is Set to 'FALSE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET O7_DICTIONARY_ACCESSIBILITY=FALSE SCOPE = SPFILE;

-- === 2.2.6 | review | Ensure 'OS_ROLES' Is Set to 'FALSE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET OS_ROLES = FALSE SCOPE = SPFILE;

-- === 2.2.7 | review | Ensure 'REMOTE_LISTENER' Is Empty (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_LISTENER = '' SCOPE = SPFILE;

-- === 2.2.8 | review | Ensure 'REMOTE_LOGIN_PASSWORDFILE' Is Set to 'NONE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_LOGIN_PASSWORDFILE = 'NONE' SCOPE = SPFILE;

-- === 2.2.9 | review | Ensure 'REMOTE_OS_AUTHENT' Is Set to 'FALSE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_OS_AUTHENT = FALSE SCOPE = SPFILE;

-- === 2.2.10 | review | Ensure 'REMOTE_OS_ROLES' Is Set to 'FALSE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_OS_ROLES = FALSE SCOPE = SPFILE;

-- === 2.2.11 | review | Ensure 'UTIL_FILE_DIR' Is Empty (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET UTIL_FILE_DIR = '' SCOPE = SPFILE;

-- === 2.2.12 | review | Ensure 'SEC_CASE_SENSITIVE_LOGON' Is Set to 'TRUE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_CASE_SENSITIVE_LOGON = TRUE SCOPE = SPFILE;

-- === 2.2.13 | review | Ensure 'SEC_MAX_FAILED_LOGIN_ATTEMPTS' Is Set to '10' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_MAX_FAILED_LOGIN_ATTEMPTS = 10 SCOPE = SPFILE;

-- === 2.2.14 | review | Ensure 'SEC_PROTOCOL_ERROR_FURTHER_ACTION' Is Set to 'DELAY,3' or 'DROP,3' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = 'DELAY,3' SCOPE = SPFILE;
-- ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = 'DROP,3' SCOPE = SPFILE;

-- === 2.2.15 | review | Ensure 'SEC_PROTOCOL_ERROR_TRACE_ACTION' Is Set to 'LOG' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_PROTOCOL_ERROR_TRACE_ACTION=LOG SCOPE = SPFILE;

-- === 2.2.16 | review | Ensure 'SEC_RETURN_SERVER_RELEASE_BANNER' Is Set to 'FALSE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_RETURN_SERVER_RELEASE_BANNER = FALSE SCOPE = SPFILE;

-- === 2.2.17 | review | Ensure 'SQL92_SECURITY' Is Set to 'TRUE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SQL92_SECURITY = TRUE SCOPE = SPFILE;

-- === 2.2.18 | review | Ensure '_TRACE_FILES_PUBLIC' Is Set to 'FALSE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET "_trace_files_public" = FALSE SCOPE = SPFILE;

-- === 2.2.19 | review | Ensure 'RESOURCE_LIMIT' Is Set to 'TRUE' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET RESOURCE_LIMIT = TRUE SCOPE = SPFILE;

-- === 3.1 | review | Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less than or Equal to '5' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT FAILED_LOGIN_ATTEMPTS 5;

-- === 3.2 | review | Ensure 'PASSWORD_LOCK_TIME' Is Greater than or Equal to '1' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT PASSWORD_LOCK_TIME 1;

-- === 3.3 | review | Ensure 'PASSWORD_LIFE_TIME' Is Less than or Equal to '90' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT PASSWORD_LIFE_TIME 90;

-- === 3.4 | review | Ensure 'PASSWORD_REUSE_MAX' Is Greater than or Equal to '20' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT PASSWORD_REUSE_MAX 20;

-- === 3.5 | review | Ensure 'PASSWORD_REUSE_TIME' Is Greater than or Equal to '365' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT PASSWORD_REUSE_TIME 365;

-- === 3.6 | review | Ensure 'PASSWORD_GRACE_TIME' Is Less than or Equal to '5' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT PASSWORD_GRACE_TIME 5;

-- === 3.7 | review | Ensure 'DBA_USERS.PASSWORD' Is Not Set to 'EXTERNAL' for Any User (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <username> IDENTIFIED BY <password>;

-- === 3.9 | review | Ensure 'SESSIONS_PER_USER' Is Less than or Equal to '10' (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT SESSIONS_PER_USER 10;

-- === 3.10 | review | Ensure No Users Are Assigned the 'DEFAULT' Profile (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <username> PROFILE <appropriate_profile>

-- === 4.1.1 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_ADVISOR' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_ADVISOR FROM PUBLIC;

-- === 4.1.2 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_CRYPTO' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_CRYPTO FROM PUBLIC;

-- === 4.1.3 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_JAVA' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_JAVA FROM PUBLIC;

-- === 4.1.4 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_JAVA_TEST' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_JAVA_TEST FROM PUBLIC;

-- === 4.1.5 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_JOB' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_JOB FROM PUBLIC;

-- === 4.1.6 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_LDAP' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_LDAP FROM PUBLIC;

-- === 4.1.7 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_LOB' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_LOB FROM PUBLIC;

-- === 4.1.8 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_OBFUSCATION_TOOLKIT' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_OBFUSCATION_TOOLKIT FROM PUBLIC;

-- === 4.1.9 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_RANDOM' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_RANDOM FROM PUBLIC;

-- === 4.1.10 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_SCHEDULER' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_SCHEDULER FROM PUBLIC;

-- === 4.1.11 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_SQL' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_SQL FROM PUBLIC;

-- === 4.1.12 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_XMLGEN' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_XMLGEN FROM PUBLIC;

-- === 4.1.13 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_XMLQUERY' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_XMLQUERY FROM PUBLIC;

-- === 4.1.14 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_FILE' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON UTL_FILE FROM PUBLIC;

-- === 4.1.15 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_INADDR' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON UTL_INADDR FROM PUBLIC;

-- === 4.1.16 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_TCP' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON UTL_TCP FROM PUBLIC;

-- === 4.1.17 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_MAIL' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON UTL_MAIL FROM PUBLIC;

-- === 4.1.18 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_SMTP' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON UTL_SMTP FROM PUBLIC;

-- === 4.1.19 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_DBWS' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON UTL_DBWS FROM 'PUBLIC';

-- === 4.1.20 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_ORAMTS' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON UTL_ORAMTS FROM PUBLIC;

-- === 4.1.21 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'UTL_HTTP' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON UTL_HTTP FROM PUBLIC;

-- === 4.1.22 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'HTTPURITYPE' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON HTTPURITYPE FROM PUBLIC;

-- === 4.2.1 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_SYS_SQL' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_SYS_SQL FROM PUBLIC;

-- === 4.2.2 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_BACKUP_RESTORE' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_BACKUP_RESTORE FROM PUBLIC;

-- === 4.2.3 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_AQADM_SYSCALLS' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_AQADM_SYSCALLS FROM PUBLIC;

-- === 4.2.5 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'INITJVMAUX' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON INITJVMAUX FROM PUBLIC;

-- === 4.2.6 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_STREAMS_ADM_UTL' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_STREAMS_ADM_UTL FROM PUBLIC;

-- === 4.2.7 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_AQADM_SYS' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_AQADM_SYS FROM PUBLIC;

-- === 4.2.8 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_STREAMS_RPC' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_STREAMS_RPC FROM PUBLIC;

-- === 4.2.9 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_PRVTAQIM' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_PRVTAQIM FROM PUBLIC;

-- === 4.2.10 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'LTADM' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON LTADM FROM PUBLIC;

-- === 4.2.11 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'WWV_DBMS_SQL' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON WWV_DBMS_SQL FROM PUBLIC;

-- === 4.2.12 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'WWV_EXECUTE_IMMEDIATE' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON WWV_EXECUTE_IMMEDIATE FROM PUBLIC;

-- === 4.2.13 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_IJOB' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_IJOB FROM PUBLIC;

-- === 4.2.14 | review | Ensure 'EXECUTE' Is Revoked from 'PUBLIC' on 'DBMS_FILE_TRANSFER' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_FILE_TRANSFER FROM PUBLIC;

-- === 4.3.1 | review | Ensure 'SELECT_ANY_DICTIONARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SELECT_ANY_DICTIONARY FROM <grantee>;

-- === 4.3.2 | review | Ensure 'SELECT ANY TABLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SELECT ANY TABLE FROM <grantee>;

-- === 4.3.3 | review | Ensure 'AUDIT SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE AUDIT SYSTEM FROM <grantee>;

-- === 4.3.4 | review | Ensure 'EXEMPT ACCESS POLICY' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE EXEMPT ACCESS POLICY FROM <grantee>;

-- === 4.3.5 | review | Ensure 'BECOME USER' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE BECOME USER FROM <grantee>;

-- === 4.3.6 | review | Ensure 'CREATE_PROCEDURE' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE PROCEDURE FROM <grantee>;

-- === 4.3.7 | review | Ensure 'ALTER SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALTER SYSTEM FROM <grantee>;

-- === 4.3.8 | review | Ensure 'CREATE ANY LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE ANY LIBRARY FROM <grantee>;

-- === 4.3.9 | review | Ensure 'CREATE LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE LIBRARY FROM <grantee>;

-- === 4.3.10 | review | Ensure 'GRANT ANY OBJECT PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE GRANT ANY OBJECT PRIVILEGE FROM <grantee>;

-- === 4.3.11 | review | Ensure 'GRANT ANY ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE GRANT ANY ROLE FROM <grantee>;

-- === 4.3.12 | review | Ensure 'GRANT ANY PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE GRANT ANY PRIVILEGE FROM <grantee>;

-- === 4.4.1 | review | Ensure 'DELETE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DELETE_CATALOG_ROLE FROM <grantee>;

-- === 4.4.2 | review | Ensure 'SELECT_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SELECT_CATALOG_ROLE FROM <grantee>;

-- === 4.4.3 | review | Ensure 'EXECUTE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE EXECUTE_CATALOG_ROLE FROM <grantee>;

-- === 4.4.4 | review | Ensure 'DBA' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DBA FROM <grantee>;

-- === 4.5.1 | review | Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'AUD$' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON AUD$ FROM <grantee>;

-- === 4.5.2 | review | Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'USER_HISTORY$' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON USER_HISTORY$ FROM <grantee>;

-- === 4.5.3 | review | Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'LINK$' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON LINK$ FROM <grantee>;

-- === 4.5.4 | review | Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'SYS.USER$' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYS.USER$ FROM <username>;

-- === 4.5.5 | review | Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'DBA_%' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON DBA_ FROM <Non-DBA/SYS grantee>;

-- === 4.5.6 | review | Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'SYS.SCHEDULER$_CREDENTIAL' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYS.SCHEDULER$_CREDENTIAL FROM <username>;

-- === 4.5.7 | review | Ensure 'SYS.USER$MIG' Has Been Dropped (Scored)
-- why: it can change what users and applications are allowed to do
-- DROP TABLE SYS.USER$MIG;

-- === 4.6 | review | Ensure '%ANY%' Is Revoked from Unauthorized 'GRANTEE' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE '<ANY Privilege>' FROM <grantee>;

-- === 4.7 | review | Ensure 'DBA_SYS_PRIVS.%' Is Revoked from Unauthorized 'GRANTEE' with 'ADMIN_OPTION' Set to 'YES' (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE <privilege> FROM <grantee>;

-- === 4.8 | review | Ensure Proxy Users Have Only 'CONNECT' Privilege (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE [PRIVILEGE] FROM <proxy_user>;

-- === 4.9 | review | Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'OUTLN' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ANY PROCEDURE FROM OUTLN;

-- === 4.10 | review | Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'DBSNMP' (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ANY PROCEDURE FROM DBSNMP;

-- === 5.1 | review | Enable 'USER' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT USER;

-- === 5.2 | review | Enable 'ALTER USER' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT ALTER USER;

-- === 5.3 | review | Enable 'DROP USER' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT DROP USER;

-- === 5.4 | review | Enable 'ROLE' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT ROLE;

-- === 5.5 | review | Enable 'SYSTEM GRANT' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT SYSTEM GRANT;

-- === 5.6 | review | Enable 'PROFILE' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT PROFILE;

-- === 5.7 | review | Enable 'ALTER PROFILE' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT ALTER PROFILE;

-- === 5.8 | review | Enable 'DROP PROFILE' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT DROP PROFILE;

-- === 5.9 | review | Enable 'DATABASE LINK' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT DATABASE LINK;

-- === 5.10 | review | Enable 'PUBLIC DATABASE LINK' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT PUBLIC DATABASE LINK;

-- === 5.11 | review | Enable 'PUBLIC SYNONYM' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT PUBLIC SYNONYM;

-- === 5.12 | review | Enable 'SYNONYM' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT SYNONYM;

-- === 5.13 | review | Enable 'GRANT DIRECTORY' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT GRANT DIRECTORY;

-- === 5.14 | review | Enable 'SELECT ANY DICTIONARY' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT SELECT ANY DICTIONARY;

-- === 5.15 | review | Enable 'GRANT ANY OBJECT PRIVILEGE' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT GRANT ANY OBJECT PRIVILEGE;

-- === 5.16 | review | Enable 'GRANT ANY PRIVILEGE' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT GRANT ANY PRIVILEGE;

-- === 5.17 | review | Enable 'DROP ANY PROCEDURE' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT DROP ANY PROCEDURE;

-- === 5.18 | review | Enable 'ALL' Audit Option on 'SYS.AUD$' (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT ALL ON SYS.AUD$ BY ACCESS;

-- === 5.19 | review | Enable 'PROCEDURE' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT PROCEDURE;

-- === 5.20 | review | Enable 'ALTER SYSTEM' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT ALTER SYSTEM;

-- === 5.21 | review | Enable 'TRIGGER' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT TRIGGER;

-- === 5.22 | review | Enable 'CREATE SESSION' Audit Option (Scored)
-- why: it can change what users and applications are allowed to do
-- AUDIT SESSION;
