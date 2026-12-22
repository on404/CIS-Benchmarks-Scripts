-- CIS Oracle Database 18c Benchmark v1.1.0 (archived) - Level 1
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 2.2.1,2.2.2
-- There is no undo: save the current configuration first, and test on a test system.

-- === 2.2.1 | review | Ensure 'AUDIT_SYS_OPERATIONS' Is Set to 'TRUE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET AUDIT_SYS_OPERATIONS = TRUE SCOPE=SPFILE;

-- === 2.2.2 | review | Ensure 'AUDIT_TRAIL' Is Set to 'DB', 'XML', 'OS', 'DB,EXTENDED', or 'XML,EXTENDED' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET AUDIT_TRAIL = DB, EXTENDED SCOPE = SPFILE;
-- ALTER SYSTEM SET AUDIT_TRAIL = OS SCOPE = SPFILE;
-- ALTER SYSTEM SET AUDIT_TRAIL = XML, EXTENDED SCOPE = SPFILE;
-- ALTER SYSTEM SET AUDIT_TRAIL = DB SCOPE = SPFILE;
-- ALTER SYSTEM SET AUDIT_TRAIL = XML SCOPE = SPFILE;

-- === 2.2.3 | review | Ensure 'GLOBAL_NAMES' Is Set to 'TRUE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET GLOBAL_NAMES = TRUE SCOPE = SPFILE;

-- === 2.2.4 | review | Ensure 'OS_ROLES' Is Set to 'FALSE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET OS_ROLES = FALSE SCOPE = SPFILE;

-- === 2.2.5 | review | Ensure 'REMOTE_LISTENER' Is Empty (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_LISTENER = '' SCOPE = SPFILE;

-- === 2.2.6 | review | Ensure 'REMOTE_LOGIN_PASSWORDFILE' Is Set to 'NONE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_LOGIN_PASSWORDFILE = 'NONE' SCOPE = SPFILE;

-- === 2.2.7 | review | Ensure 'REMOTE_OS_AUTHENT' Is Set to 'FALSE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_OS_AUTHENT = FALSE SCOPE = SPFILE;

-- === 2.2.8 | review | Ensure 'REMOTE_OS_ROLES' Is Set to 'FALSE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_OS_ROLES = FALSE SCOPE = SPFILE;

-- === 2.2.9 | review | Ensure 'SEC_CASE_SENSITIVE_LOGON' Is Set to 'TRUE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_CASE_SENSITIVE_LOGON = TRUE SCOPE = SPFILE;

-- === 2.2.10 | review | Ensure 'SEC_MAX_FAILED_LOGIN_ATTEMPTS' Is '3' or Less (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_MAX_FAILED_LOGIN_ATTEMPTS = 3 SCOPE = SPFILE;

-- === 2.2.11 | review | Ensure 'SEC_PROTOCOL_ERROR_FURTHER_ACTION' Is Set to '(DROP,3)' (Automated)
-- why: it has alternatives: use only one; it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = '(DROP,3)' SCOPE = SPFILE;
--
-- ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = '(DROP, 3)' SCOPE = SPFILE;

-- === 2.2.12 | review | Ensure 'SEC_PROTOCOL_ERROR_TRACE_ACTION' Is Set to 'LOG' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_PROTOCOL_ERROR_TRACE_ACTION=LOG SCOPE = SPFILE;

-- === 2.2.13 | review | Ensure 'SEC_RETURN_SERVER_RELEASE_BANNER' Is Set to 'FALSE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_RETURN_SERVER_RELEASE_BANNER = FALSE SCOPE = SPFILE;

-- === 2.2.14 | review | Ensure 'SQL92_SECURITY' Is Set to 'TRUE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SQL92_SECURITY = TRUE SCOPE = SPFILE;

-- === 2.2.15 | review | Ensure '_trace_files_public' Is Set to 'FALSE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET "_trace_files_public" = FALSE SCOPE = SPFILE;

-- === 2.2.16 | review | Ensure 'RESOURCE_LIMIT' Is Set to 'TRUE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET RESOURCE_LIMIT = TRUE SCOPE = SPFILE;

-- === 3.1 | review | Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less than or Equal to '5' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT FAILED_LOGIN_ATTEMPTS 5;

-- === 3.2 | review | Ensure 'PASSWORD_LOCK_TIME' Is Greater than or Equal to '1' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_LOCK_TIME 1;

-- === 3.3 | review | Ensure 'PASSWORD_LIFE_TIME' Is Less than or Equal to '90' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_LIFE_TIME 90;

-- === 3.4 | review | Ensure 'PASSWORD_REUSE_MAX' Is Greater than or Equal to '20' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_REUSE_MAX 20;

-- === 3.5 | review | Ensure 'PASSWORD_REUSE_TIME' Is Greater than or Equal to '365' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_REUSE_TIME 365;

-- === 3.6 | review | Ensure 'PASSWORD_GRACE_TIME' Is Less than or Equal to '5' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_GRACE_TIME 5;

-- === 3.8 | review | Ensure 'SESSIONS_PER_USER' Is Less than or Equal to '10' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT SESSIONS_PER_USER 10;

-- === 3.9 | review | Ensure 'INACTIVE_ACCOUNT_TIME' Is Less than or Equal to '120' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT INACTIVE_ACCOUNT_TIME 120;

-- === 4.2 | review | Ensure All Sample Data And Users Have Been Removed (Automated)
-- why: it can change what users and applications are allowed to do
-- DROP USER SCOTT CASCADE;

-- === 4.3 | review | Ensure 'DBA_USERS.AUTHENTICATION_TYPE' Is Not Set to 'EXTERNAL' for Any User (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <username> IDENTIFIED BY <password>;

-- === 4.4 | review | Ensure No Users Are Assigned the 'DEFAULT' Profile (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <username> PROFILE <appropriate_profile>;

-- === 4.5 | review | Ensure 'SYS.USER$MIG' Has Been Dropped (Automated)
-- why: it can change what users and applications are allowed to do
-- DROP TABLE SYS.USER$MIG;

-- === 4.6 | review | Ensure No Public Database Links Exist (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- DROP PUBLIC DATABASE LINK <DB_LINK>;

-- === 5.1.1.1 | review | Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Network" Packages (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_LDAP FROM PUBLIC;
-- REVOKE EXECUTE ON UTL_INADDR FROM PUBLIC;
-- REVOKE EXECUTE ON UTL_TCP FROM PUBLIC;
-- REVOKE EXECUTE ON UTL_MAIL FROM PUBLIC;
-- REVOKE EXECUTE ON UTL_SMTP FROM PUBLIC;
-- REVOKE EXECUTE ON UTL_DBWS FROM PUBLIC;
-- REVOKE EXECUTE ON UTL_ORAMTS FROM PUBLIC;
-- REVOKE EXECUTE ON UTL_HTTP FROM PUBLIC;
-- REVOKE EXECUTE ON HTTPURITYPE FROM PUBLIC;

-- === 5.1.1.2 | review | Ensure 'EXECUTE' is revoked from 'PUBLIC' on "File System" Packages (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_ADVISOR FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_LOB FROM PUBLIC;
-- REVOKE EXECUTE ON UTL_FILE FROM PUBLIC;

-- === 5.1.1.3 | review | Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Encryption" Packages (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_CRYPTO FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_OBFUSCATION_TOOLKIT FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_RANDOM FROM PUBLIC;

-- === 5.1.1.4 | review | Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Java" Packages (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_JAVA FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_JAVA_TEST FROM PUBLIC;

-- === 5.1.1.5 | review | Ensure 'EXECUTE' is revoked from 'PUBLIC' on "Job Scheduler" Packages (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_JOB FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_SCHEDULER FROM PUBLIC;

-- === 5.1.1.6 | review | Ensure 'EXECUTE' is revoked from 'PUBLIC' on "SQL Injection Helper" Packages (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_SQL FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_XMLGEN FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_XMLQUERY FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_XMLSAVE FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_XMLSTORE FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_AW FROM PUBLIC;
-- REVOKE EXECUTE ON OWA_UTIL FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_REDACT FROM PUBLIC;

-- === 5.1.1.7 | review | Ensure 'EXECUTE' is revoked from 'PUBLIC' on "DBMS_CREDENTIAL" Package (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_CREDENTIAL FROM PUBLIC;

-- === 5.1.2.1 | review | Ensure 'EXECUTE' is not granted to 'PUBLIC' on "Non- default" Packages (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ON DBMS_BACKUP_RESTORE FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_FILE_TRANSFER FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_SYS_SQL FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_REPCAT_SQL_UTL FROM PUBLIC;
-- REVOKE EXECUTE ON INITJVMAUX FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_AQADM_SYS FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_STREAMS_RPC FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_PRVTAQIM FROM PUBLIC;
-- REVOKE EXECUTE ON LTADM FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_IJOB FROM PUBLIC;
-- REVOKE EXECUTE ON DBMS_PDB_EXEC_SQL FROM PUBLIC;

-- === 5.1.3.1 | review | Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'AUD$' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON AUD$ FROM <grantee>;

-- === 5.1.3.2 | review | Ensure 'ALL' Is Revoked from Unauthorized 'GRANTEE' on 'DBA_%' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON <DBA_%> FROM <Non-DBA/SYS grantee>;

-- === 5.1.3.3 | review | Ensure 'ALL' Is Revoked on 'Sensitive' Tables (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYS.CDB_LOCAL_ADMINAUTH$ FROM <grantee>;
-- REVOKE ALL ON SYS.DEFAULT_PWD$ FROM <grantee>;
-- REVOKE ALL ON SYS.ENC$ FROM <grantee>;
-- REVOKE ALL ON SYS.HISTGRM$ FROM <grantee>;
-- REVOKE ALL ON SYS.HIST_HEAD$ FROM <grantee>;
-- REVOKE ALL ON SYS.LINK$ FROM <grantee>;
-- REVOKE ALL ON SYS.PDB_SYNC$ FROM <grantee>;
-- REVOKE ALL ON SYS.SCHEDULER$_CREDENTIAL FROM <grantee>;
-- REVOKE ALL ON SYS.USER$ FROM <grantee>;
-- REVOKE ALL ON SYS.USER_HISTORY$ FROM <grantee>;
-- REVOKE ALL ON SYS.XS$VERIFIERS FROM <grantee>;

-- === 5.2.1 | review | Ensure '%ANY%' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE '<ANY Privilege>' FROM <grantee>;

-- === 5.2.2 | review | Ensure 'DBA_SYS_PRIVS.%' Is Revoked from Unauthorized 'GRANTEE' with 'ADMIN_OPTION' Set to 'YES' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE <privilege> FROM <grantee>;

-- === 5.2.3 | review | Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'OUTLN' (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ANY PROCEDURE FROM OUTLN;

-- === 5.2.4 | review | Ensure 'EXECUTE ANY PROCEDURE' Is Revoked from 'DBSNMP' (Automated)
-- why: it can change what users and applications are allowed to do
-- REVOKE EXECUTE ANY PROCEDURE FROM DBSNMP;

-- === 5.2.5 | review | Ensure 'SELECT ANY DICTIONARY' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SELECT ANY DICTIONARY FROM <grantee>;

-- === 5.2.6 | review | Ensure 'SELECT ANY TABLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SELECT ANY TABLE FROM <grantee>;

-- === 5.2.7 | review | Ensure 'AUDIT SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE AUDIT SYSTEM FROM <grantee>;

-- === 5.2.8 | review | Ensure 'EXEMPT ACCESS POLICY' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE EXEMPT ACCESS POLICY FROM <grantee>;

-- === 5.2.9 | review | Ensure 'BECOME USER' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE BECOME USER FROM <grantee>;

-- === 5.2.10 | review | Ensure 'CREATE PROCEDURE' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE PROCEDURE FROM <grantee>;

-- === 5.2.11 | review | Ensure 'ALTER SYSTEM' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALTER SYSTEM FROM <grantee>;

-- === 5.2.12 | review | Ensure 'CREATE ANY LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE ANY LIBRARY FROM <grantee>;

-- === 5.2.13 | review | Ensure 'CREATE LIBRARY' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE LIBRARY FROM <grantee>;

-- === 5.2.14 | review | Ensure 'GRANT ANY OBJECT PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE GRANT ANY OBJECT PRIVILEGE FROM <grantee>;

-- === 5.2.15 | review | Ensure 'GRANT ANY ROLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE GRANT ANY ROLE FROM <grantee>;

-- === 5.2.16 | review | Ensure 'GRANT ANY PRIVILEGE' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE GRANT ANY PRIVILEGE FROM <grantee>;

-- === 5.3.1 | review | Ensure 'SELECT_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SELECT_CATALOG_ROLE FROM <grantee>;

-- === 5.3.2 | review | Ensure 'EXECUTE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE EXECUTE_CATALOG_ROLE FROM <grantee>;

-- === 5.3.3 | review | Ensure 'DBA' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DBA FROM <grantee>;

-- === 5.3.4 | review | Ensure AUDIT_ADMIN' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE AUDIT_ADMIN FROM <grantee>;

-- === 6.1.1 | review | Ensure the 'USER' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT USER;

-- === 6.1.2 | review | Ensure the 'ROLE' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT ROLE;

-- === 6.1.3 | review | Ensure the 'SYSTEM GRANT' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT SYSTEM GRANT;

-- === 6.1.4 | review | Ensure the 'PROFILE' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT PROFILE;

-- === 6.1.5 | review | Ensure the 'DATABASE LINK' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT DATABASE LINK;

-- === 6.1.6 | review | Ensure the 'PUBLIC DATABASE LINK' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT PUBLIC DATABASE LINK;

-- === 6.1.7 | review | Ensure the 'PUBLIC SYNONYM' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT PUBLIC SYNONYM;

-- === 6.1.8 | review | Ensure the 'SYNONYM' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT SYNONYM;

-- === 6.1.9 | review | Ensure the 'DIRECTORY' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT DIRECTORY;

-- === 6.1.10 | review | Ensure the 'SELECT ANY DICTIONARY' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT SELECT ANY DICTIONARY;

-- === 6.1.11 | review | Ensure the 'GRANT ANY OBJECT PRIVILEGE' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT GRANT ANY OBJECT PRIVILEGE;

-- === 6.1.12 | review | Ensure the 'GRANT ANY PRIVILEGE' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT GRANT ANY PRIVILEGE;

-- === 6.1.13 | review | Ensure the 'DROP ANY PROCEDURE' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT DROP ANY PROCEDURE;

-- === 6.1.14 | review | Ensure the 'ALL' Audit Option on 'SYS.AUD$' Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT ALL ON SYS.AUD$ BY ACCESS;

-- === 6.1.15 | review | Ensure the 'PROCEDURE' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT PROCEDURE;

-- === 6.1.16 | review | Ensure the 'ALTER SYSTEM' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT ALTER SYSTEM;

-- === 6.1.17 | review | Ensure the 'TRIGGER' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT TRIGGER;

-- === 6.1.18 | review | Ensure the 'CREATE SESSION' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- AUDIT SESSION;

-- === 6.2.1 | review | Ensure the 'CREATE USER' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- CREATE USER;

-- === 6.2.2 | review | Ensure the 'ALTER USER' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALTER USER;

-- === 6.2.3 | review | Ensure the 'DROP USER' Audit Option Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- DROP USER;

-- === 6.2.4 | review | Ensure the 'CREATE ROLE' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- CREATE ROLE;

-- === 6.2.5 | review | Ensure the 'ALTER ROLE' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALTER ROLE;

-- === 6.2.6 | review | Ensure the 'DROP ROLE' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- DROP ROLE;

-- === 6.2.7 | review | Ensure the 'GRANT' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- GRANT;

-- === 6.2.8 | review | Ensure the 'REVOKE' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- REVOKE;

-- === 6.2.9 | review | Ensure the 'CREATE PROFILE' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- CREATE PROFILE;

-- === 6.2.10 | review | Ensure the 'ALTER PROFILE' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALTER PROFILE;

-- === 6.2.11 | review | Ensure the 'DROP PROFILE' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- DROP PROFILE;

-- === 6.2.12 | review | Ensure the 'CREATE DATABASE LINK' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- CREATE DATABASE LINK;

-- === 6.2.13 | review | Ensure the 'ALTER DATABASE LINK' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALTER DATABASE LINK;

-- === 6.2.14 | review | Ensure the 'DROP DATABASE LINK' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- DROP DATABASE LINK;

-- === 6.2.15 | review | Ensure the 'CREATE SYNONYM' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- CREATE SYNONYM;

-- === 6.2.16 | review | Ensure the 'ALTER SYNONYM' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALTER SYNONYM;

-- === 6.2.17 | review | Ensure the 'DROP SYNONYM' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- DROP SYNONYM;

-- === 6.2.18 | review | Ensure the 'SELECT ANY DICTIONARY' Privilege Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- PRIVILEGES
-- SELECT ANY DICTIONARY;

-- === 6.2.19 | review | Ensure the 'AUDSYS.AUD$UNIFIED' Access Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALL on AUDSYS.AUD$UNIFIED;

-- === 6.2.20 | review | Ensure the 'CREATE PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- CREATE PROCEDURE,
-- CREATE FUNCTION,
-- CREATE PACKAGE,
-- CREATE PACKAGE BODY;

-- === 6.2.21 | review | Ensure the 'ALTER PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALTER PROCEDURE,
-- ALTER FUNCTION,
-- ALTER PACKAGE,
-- ALTER PACKAGE BODY;

-- === 6.2.22 | review | Ensure the 'DROP PROCEDURE/FUNCTION/PACKAGE/PACKAGE BODY' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- DROP PROCEDURE,
-- DROP FUNCTION,
-- DROP PACKAGE,
-- DROP PACKAGE BODY;

-- === 6.2.23 | review | Ensure the 'ALTER SYSTEM' Action Audit is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALTER SYSTEM;

-- === 6.2.24 | review | Ensure the 'CREATE TRIGGER' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- CREATE TRIGGER;

-- === 6.2.25 | review | Ensure the 'ALTER TRIGGER' Action Audit IS Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- ALTER TRIGGER;

-- === 6.2.26 | review | Ensure the 'DROP TRIGGER' Action Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- DROP TRIGGER;

-- === 6.2.27 | review | Ensure the 'LOGON' AND 'LOGOFF' Actions Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_UNIFIED_AUDIT_POLICY
-- ADD
-- ACTIONS
-- LOGON,
-- LOGOFF;
