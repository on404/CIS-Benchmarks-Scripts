-- CIS Oracle Database 26ai Benchmark v1.0.0 - Level 1
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 2.3.1,2.3.2
-- There is no undo: save the current configuration first, and test on a test system.

-- === 2.3.1 | review | Ensure 'BACKGROUND_CORE_DUMP' Is Not Set To 'Full' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET BACKGROUND_CORE_DUMP='partial' SCOPE=BOTH;

-- === 2.3.2 | review | Ensure 'SHADOW_CORE_DUMP' Is Not Set To 'Full' (Automated)
-- why: it has alternatives: use only one; it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SHADOW_CORE_DUMP='partial' SCOPE=BOTH;
--
-- ALTER SYSTEM SET SHADOW_CORE_DUMP='none' SCOPE=BOTH;

-- === 2.3.3 | review | Ensure 'MLE_PROG_LANGUAGES' Is Set To 'OFF' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET MLE_PROG_LANGUAGES='OFF' SCOPE=BOTH;

-- === 2.3.4 | review | Ensure 'ALLOW_GROUP_ACCESS_TO_SGA' Is Set To `FALSE` (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET ALLOW_GROUP_ACCESS_TO_SGA='FALSE' SCOPE=SPFILE;

-- === 2.3.5 | review | Review Undocumented (Underscore) Parameters Not Set To 'DEFAULT' Values (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER SYSTEM SET <undocumented_parameter>=<Default value> SCOPE=SPFILE;

-- === 2.3.6 | review | Ensure 'OS_ROLES' Is Set To 'FALSE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET OS_ROLES = FALSE SCOPE = SPFILE;

-- === 2.3.7 | review | Ensure 'REMOTE_OS_ROLES' Is Set To 'FALSE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_OS_ROLES = FALSE SCOPE = SPFILE;

-- === 2.3.8 | review | Ensure 'SEC_MAX_FAILED_LOGIN_ATTEMPTS' Is Set To '3' Or Less (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_MAX_FAILED_LOGIN_ATTEMPTS = 3 SCOPE = SPFILE;

-- === 2.3.9 | review | Ensure 'SEC_PROTOCOL_ERROR_FURTHER_ACTION' Is Set To '(DROP,3)' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_PROTOCOL_ERROR_FURTHER_ACTION = '(DROP,3)' SCOPE=BOTH;

-- === 2.3.10 | review | Ensure 'SEC_PROTOCOL_ERROR_TRACE_ACTION' Is Set To 'LOG' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_PROTOCOL_ERROR_TRACE_ACTION=LOG SCOPE = BOTH;

-- === 2.3.11 | review | Ensure 'SEC_RETURN_SERVER_RELEASE_BANNER' Is Set To 'FALSE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET SEC_RETURN_SERVER_RELEASE_BANNER = FALSE SCOPE = SPFILE;

-- === 2.3.12 | review | Ensure 'REMOTE_LOGIN_PASSWORDFILE' Is Set To 'NONE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_LOGIN_PASSWORDFILE = 'NONE' SCOPE = SPFILE;

-- === 2.3.13 | review | Ensure 'REMOTE_LISTENER' Is Empty (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET REMOTE_LISTENER = '' SCOPE = BOTH;

-- === 2.3.14 | review | Ensure 'RESOURCE_LIMIT' Is Set To 'TRUE' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM SET RESOURCE_LIMIT = TRUE SCOPE = BOTH;

-- === 3.1 | review | Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less Than Or Equal To '5' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT FAILED_LOGIN_ATTEMPTS 5;

-- === 3.2 | review | Ensure 'PASSWORD_LOCK_TIME' Is Greater Than Or Equal To '1' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_LOCK_TIME 1;

-- === 3.3 | review | Ensure 'PASSWORD_LIFE_TIME + PASSWORD_GRACE_TIME' Is Less Than Or Equal To '365' (Automated)
-- why: it has a value to fill in; it has alternatives: use only one; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_LIFE_TIME 365;
-- OR
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_GRACE_TIME <NEW_VALUE>;

-- === 3.4 | review | Ensure 'PASSWORD_REUSE_MAX' Is Set To 'UNLIMITED' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT PASSWORD_REUSE_MAX 'UNLIMITED';

-- === 3.6 | review | Ensure 'PASSWORD_VERIFY_FUNCTION' Is Configured Correctly (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER PROFILE <profile_name> LIMIT
--  PASSWORD_VERIFY_FUNCTION ORA12C_STRONG_VERIFY_FUNCTION;

-- === 3.7 | review | Ensure 'PASSWORD_ROLLOVER_TIME' Is set to '0' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT PASSWORD_ROLLOVER_TIME 0;

-- === 3.8 | review | Ensure 'INACTIVE_ACCOUNT_TIME' Is Less than or Equal to '120' (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER PROFILE DEFAULT LIMIT INACTIVE_ACCOUNT_TIME 120

-- === 4.1 | review | Ensure All Default Passwords Are Changed (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <USERNAME> NO AUTHENTICATION;

-- === 4.2 | review | Ensure No Custom 'ORACLE_MAINTAINED' Users Exist (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- <Export the User>
-- DROP USER <USERNAME>;
-- <Recreate the user as non-Oracle-maintained user using import utilities>

-- === 4.5 | review | Ensure The Latest Version of The Password File Is Used (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER SYSTEM FLUSH PASSWORDFILE_METADATA_CACHE;

-- === 4.7 | review | Ensure No Public Database Links Exist (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- DROP PUBLIC DATABASE LINK <DB_LINK>;

-- === 5.1 | review | Ensure All Auditable System Actions Commands Are Audited (Automated)
-- why: it has a value to fill in; it has alternatives: use only one; it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_LOCAL_SYSTEM_ACTIONS
-- ADD
-- ACTIONS
-- <DDL>;
--
-- ALTER AUDIT POLICY CIS_LOCAL_SYSTEM_ACTIONS
-- ADD
-- PRIVILEGES
-- <DDL>;

-- === 5.2 | review | Ensure the 'LOGON' AND 'LOGOFF' Actions Audit Is Enabled (Automated)
-- why: it can change what users and applications are allowed to do
-- CREATE AUDIT POLICY CIS_CDB_LOGON_LOGOFF
-- ACTIONS
-- LOGON, LOGOFF
-- ACTIONS
-- COMPONENT=PROTOCOL HTTP, FTP, AUTHENTICATION;
-- AUDIT POLICY CIS_CDB_LOGON_LOGOFF;

-- === 5.3 | review | Ensure Critical Packages Are Audited (Automated)
-- why: it can change what users and applications are allowed to do
-- CREATE AUDIT POLICY CIS_CDB_CRITICAL_PACKAGES
-- ACTIONS
-- EXECUTE ON SYS.DBMS_AW,
-- EXECUTE ON SYS.DBMS_CRYPTO,
-- EXECUTE ON SYS.DBMS_FGA,
-- EXECUTE ON SYS.DBMS_JAVA_TEST,
-- EXECUTE ON SYS.DBMS_JOB,
-- EXECUTE ON SYS.DBMS_LOGMNR,
-- EXECUTE ON SYS.DBMS_NETWORK_ACL_ADMIN,
-- EXECUTE ON SYS.DBMS_REDACT,
-- EXECUTE ON SYS.DBMS_REDEFINITION,
-- EXECUTE ON SYS.DBMS_RLS,
-- EXECUTE ON SYS.DBMS_SCHEDULER,
-- EXECUTE ON SYS.DBMS_SQL_TRANSLATOR,
-- EXECUTE ON SYS.DBMS_SYS_SQL,
-- EXECUTE ON SYS.DBMS_TSDP_MANAGE,
-- EXECUTE ON SYS.DBMS_TSDP_PROTECT,
-- EXECUTE ON SYS.DBMS_XMLGEN,
-- EXECUTE ON SYS.DBMS_XMLSTORE,
-- EXECUTE ON SYS.OWA_UTIL
-- ONLY TOPLEVEL;
-- AUDIT POLICY CIS_CDB_CRITICAL_PACKAGES;

-- === 5.4 | review | Ensure All Export Activities Are Audited (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER AUDIT POLICY CIS_CDB_EXPORT
-- ADD
-- ACTIONS
-- COMPONENT=datapump
-- EXPORT;

-- === 5.5 | review | Ensure The Use Of SYS* Privileges Is Audited (Automated)
-- why: it can change what users and applications are allowed to do
-- CREATE AUDIT POLICY CIS_CDB_ALL_ACTIONS_BY_PRIVILEGED_USERS
-- ACTIONS ALL
-- WHEN q'! (SYS_CONTEXT('USERENV','CLIENT_PROGRAM_NAME') NOT IN ('emagent') AND INSTR(UPPER(SYS_CONTEXT('USERENV','CLIENT_PROGRAM_NAME')),'PERL') = 0  AND INSTR(UPPER(SYS_CONTEXT('USERENV','CLIENT_PROGRAM_NAME')),'RMAN') = 0  AND INSTR(UPPER(SYS_CONTEXT('USERENV','CLIENT_PROGRAM_NAME')),'OMS') = 0)!' EVALUATE PER SESSION
-- ONLY TOPLEVEL;
-- AUDIT POLICY CIS_CDB_ALL_ACTIONS_BY_PRIVILEGED_USERS BY SYS, SYSKM, SYSBACKUP, SYSRAC, SYSDG, PUBLIC;

-- === 6.1.1 | review | Ensure '%ANY%' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE <ANY Privilege> FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.2 | review | Ensure Admin Privileges Are Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE <SYSTEM PRIVILEGE> FROM <grantee>;
--
-- GRANT <SYSTEM PRIVILEGE> TO <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.3 | review | Ensure 'IMPORT' And 'EXPORT' 'FULL DATABASE' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE IMPORT FULL DATABASE FROM <grantee>;
-- REVOKE EXPORT FULL DATABASE FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.4 | review | Ensure 'CREATE EXTERNAL JOB' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE EXTERNAL JOB FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.5 | review | Ensure 'BECOME USER' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE BECOME USER FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.6 | review | Ensure 'TEXT DATASTORE ACCESS' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE TEXT DATASTORE ACCESS FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.7 | review | Ensure 'CREATE', 'ALTER', And 'DROP' 'PUBLIC DATABASE LINK' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE PUBLIC DATABASE LINK FROM <grantee>;
-- REVOKE ALTER PUBLIC DATABASE LINK FROM <grantee>;
-- REVOKE DROP PUBLIC DATABASE LINK FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.8 | review | Ensure 'LOGMINING' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE LOGMINING FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.9 | review | Ensure 'ALTER SYSTEM' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ALTER SYSTEM FROM <grantee>;

-- === 6.1.10 | review | Ensure 'CREATE LIBRARY' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE LIBRARY FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.1.11 | review | Ensure All `SYSTEM` Privileges Are Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE <SYSTEM PRIVILEGE> FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.1 | review | Ensure 'DBA' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DBA FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.2 | review | Ensure 'EXP_FULL_DATABASE' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE EXP_FULL_DATABASE FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.3 | review | Ensure 'IMP_FULL_DATABASE' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE IMP_FULL_DATABASE FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.4 | review | Ensure 'DATAPUMP_EXP_FULL_DATABASE' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DATAPUMP_EXP_FULL_DATABASE FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.5 | review | Ensure 'DATAPUMP_IMP_FULL_DATABASE' is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DATAPUMP_IMP_FULL_DATABASE FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.6 | review | Ensure 'DV_ADMIN’ Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DV_ADMIN FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.7 | review | Ensure 'DV_AUDIT_CLEANUP’ Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DV_AUDIT_CLEANUP FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.8 | review | Ensure 'OLAP_DBA' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE OLAP_DBA FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.9 | review | Ensure 'LBAC_DBA' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE LBAC_DBA FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.10 | review | Ensure 'JAVA_ADMIN' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE JAVA_ADMIN FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.11 | review | Ensure 'JAVASYSPRIVS' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE JAVAUSERPRIV FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.12 | review | Ensure 'LOGSTDBY_ADMINISTRATOR' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE LOGSTDBY_ADMINISTRATOR FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.13 | review | Ensure 'SQL_FIREWALL_ADMIN' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SQL_FIREWALL_ADMIN FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.14 | review | Ensure 'MAINTPLAN_APP' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE MAINTPLAN_APP FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.15 | review | Ensure 'JAVADEBUGPRIV' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE JAVADEBUGPRIV FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.16 | review | Ensure 'DV_PATCH_ADMIN' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DV_PATCH_ADMIN FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.17 | review | Ensure 'DV_POLICY_OWNER' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DV_POLICY_OWNER FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.18 | review | Ensure AUDIT_ADMIN' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE AUDIT_ADMIN FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.19 | review | Ensure 'AUDIT_VIEWER' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE AUDIT_VIEWER FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.20 | review | Ensure 'PDB_DBA' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE PDB_DBA FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.21 | review | Ensure 'SELECT_CATALOG_ROLE' Is Revoked From Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SELECT_CATALOG_ROLE FROM <grantee>
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.2.22 | review | Ensure 'EXECUTE_CATALOG_ROLE' Is Revoked from Unauthorized 'GRANTEE' (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE EXECUTE_CATALOG_ROLE FROM <grantee>;
--
-- REVOKE <rolename> FROM <grantee>;

-- === 6.3.1 | review | Ensure 'CDB_SCHEMA_PRIVS' Does Not Have Unauthorized Privileges (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE <SCHEMA_PRIVILEGE> ON SCHEMA <USERNAME> FROM <GRANTEE>;

-- === 6.4.1 | review | Ensure 'ALL' Is Revoked On 'Sensitive' Tables (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE <privilege> ON <table> <directory_name>;

-- === 6.5.1 | review | Ensure ‘DBA_COL_PRIVS’ Is Revoked from Unauthorized 'GRANTEE' (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE UPDATE ON <TABLE> FROM <GRANTEE>;

-- === 6.6.1 | review | Ensure Proxy User Privileges Are Revoked from Unauthorized 'GRANTEE' (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <CLIENT_USER> REVOKE CONNECT THROUGH <PROXY_USER>;

-- === 6.8.1 | review | Ensure Directory Object Access Is Revoked From Unauthorized ‘GRANTEE’ (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- DROP DIRECTORY <DIRECTORY_NAME>;

-- === 6.8.2 | review | Review Directory Objects Privileges (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- DROP DIRECTORY <DIRECTORY_NAME>;

-- === 6.8.3 | review | Review External Tables With Preprocessor (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- DROP DIRECTORY <DIRECTORY_NAME>;

-- === 6.8.4 | review | Review External Tables (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- DROP DIRECTORY <DIRECTORY_NAME>;
