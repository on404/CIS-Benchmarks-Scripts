-- CIS IBM DB2 10 Benchmark v1.1.0 (archived) - Level 1
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 6.1,6.2
-- There is no undo: save the current configuration first, and test on a test system.

-- === 6.1 | review | Restrict Access to SYSCAT.AUDITPOLICIES (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.AUDITPOLICIES FROM PUBLIC

-- === 6.2 | review | Restrict Access to SYSCAT.AUDITUSE (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.AUDITUSE FROM PUBLIC

-- === 6.3 | review | Restrict Access to SYSCAT.DBAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.DBAUTH FROM PUBLIC

-- === 6.4 | review | Restrict Access to SYSCAT.COLAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.COLAUTH FROM PUBLIC

-- === 6.7 | review | Restrict Access to SYSCAT.ROUTINES (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.ROUTINES FROM PUBLIC

-- === 6.9 | review | Restrict Access to SYSCAT.PACKAGEAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.PACKAGEAUTH FROM PUBLIC

-- === 6.10 | review | Restrict Access to SYSCAT.PACKAGES (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.PACKAGES FROM PUBLIC

-- === 6.11 | review | Restrict Access to SYSCAT.PASSTHRUAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.PASSTHRUAUTH FROM PUBLIC

-- === 6.12 | review | Restrict Access to SYSCAT.SECURITYPOLICIES (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT SYSCAT.SECURITYPOLICIES FROM PUBLIC

-- === 6.13 | review | Restrict Access to SYSCAT.SECURITYPOLICYEXEMPTIONS (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.SECURITYPOLICYEXEMPTIONS FROM PUBLIC

-- === 6.14 | review | Restrict Access to SYSCAT.SURROGATEAUTHIDS (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.SURROGATEAUTHIDS FROM PUBLIC

-- === 6.15 | review | Restrict Access to SYSCAT.ROLEAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.ROLEAUTH FROM PUBLIC

-- === 6.16 | review | Restrict Access to SYSCAT.ROLES (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.ROLES FROM PUBLIC

-- === 6.17 | review | Restrict Access to SYSCAT.ROUTINEAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.ROUTINEAUTH FROM PUBLIC

-- === 6.18 | review | Restrict Access to SYSCAT.SCHEMAAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.SCHEMAAUTH FROM PUBLIC

-- === 6.19 | review | Restrict Access to SYSCAT.SCHEMATA (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.SCHEMATA FROM PUBLIC

-- === 6.20 | review | Restrict Access to SYSCAT.SEQUENCEAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.SEQUENCEAUTH FROM PUBLIC

-- === 6.21 | review | Restrict Access to SYSCAT.STATEMENTS (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.STATEMENTS FROM PUBLIC

-- === 6.22 | review | Restrict Access to SYSCAT.TABAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.TABAUTH FROM PUBLIC

-- === 6.23 | review | Restrict Access to SYSCAT.TBSPACEAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.TBSPACEAUTH FROM PUBLIC

-- === 6.24 | review | Restrict Access to Tablespaces (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE USE OF TABLESPACE [$tablespace_name] FROM PUBLIC

-- === 7.5 | review | Secure SECADM Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SECADM ON DATABASE FROM USER <username>

-- === 7.6 | review | Secure DBADM Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DBADM ON DATABASE FROM USER <username>

-- === 7.7 | review | Secure SQLADM Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SQLADM ON DATABASE FROM USER <username>

-- === 7.8 | review | Secure DATAACCESS Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE DATAACCESS ON DATABASE FROM USER <username>

-- === 7.9 | review | Secure ACCESSCTRL Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ACCESSCTRL ON DATABASE FROM USER <username>

-- === 7.10 | review | Secure WLMADM authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE WLMADM ON DATABASE FROM USER <username>

-- === 7.11 | review | Secure CREATAB Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATAB ON DATABASE FROM USER <username>

-- === 7.12 | review | Secure BINDADD Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE BINDADD ON DATABASE FROM USER <username>

-- === 7.13 | review | Secure CONNECT Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CONNECT ON DATABASE FROM USER <username>

-- === 7.14 | review | Secure LOAD Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE LOAD ON DATABASE FROM USER <username>

-- === 7.15 | review | Secure EXTERNALROUTINE Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE CREATE_EXTERNAL_ROUTINE ON DATABASE FROM USER <username>

-- === 7.16 | review | Secure QUIESCECONNECT Authority (Scored)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE QUIESCE_CONNECT ON DATABASE FROM USER <username>
