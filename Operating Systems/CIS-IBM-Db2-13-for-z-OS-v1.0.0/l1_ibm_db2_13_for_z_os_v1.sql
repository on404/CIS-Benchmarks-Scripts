-- CIS IBM Db2 13 for z OS Benchmark v1.0.0 - Level 1
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 2.2.2,2.2.3
-- There is no undo: save the current configuration first, and test on a test system.

-- === 2.2.2 | review | Ensure that access to SYSIBM.SYSAUDITPOLICIES is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSAUDITPOLICIES FROM PUBLIC;

-- === 2.2.3 | review | Ensure that access to SYSIBM.SYSCOLAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSCOLAUTH FROM PUBLIC;

-- === 2.2.4 | review | Ensure that access to SYSIBM.SYSCOLUMNS is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSCOLUMNS FROM PUBLIC;

-- === 2.2.6 | review | Ensure that access to SYSIBM.SYSCONTROLS is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSCONTROLS FROM PUBLIC;

-- === 2.2.7 | review | Ensure that access to SYSIBM.SYSDATABASE is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSDATABASE FROM PUBLIC;

-- === 2.2.8 | review | Ensure that access to SYSIBM.SYSDBAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSDBAUTH FROM PUBLIC;

-- === 2.2.10 | review | Ensure that access to SYSIBM.SYSINDEXES is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSINDEXES FROM PUBLIC;

-- === 2.2.11 | review | Ensure that access to SYSIBM.SYSOBJROLEDEP is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSOBJROLEDEP FROM PUBLIC;

-- === 2.2.13 | review | Ensure that access to SYSIBM.SYSPACKAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSPACKAUTH FROM PUBLIC;

-- === 2.2.14 | review | Ensure that access to SYSIBM.SYSPARMS is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSPARMS FROM PUBLIC;

-- === 2.2.15 | review | Ensure that access to SYSIBM.SYSPLAN is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSPLAN FROM PUBLIC;

-- === 2.2.16 | review | Ensure that access to SYSIBM.SYSPLANAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSPLANAUTH FROM PUBLIC;

-- === 2.2.17 | review | Ensure that access to SYSIBM.SYSQUERY is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSQUERY FROM PUBLIC;

-- === 2.2.18 | review | Ensure that access to SYSIBM.SYSRESAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSRESAUTH FROM PUBLIC;

-- === 2.2.19 | review | Ensure that access to SYSIBM.SYSROLES is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSROLES FROM PUBLIC;

-- === 2.2.20 | review | Ensure that access to SYSIBM.SYSROUTINEAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSROUTINEAUTH FROM PUBLIC;

-- === 2.2.21 | review | Ensure that access to SYSIBM.SYSROUTINES is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSROUTINES FROM PUBLIC;

-- === 2.2.22 | review | Ensure that access to SYSIBM.SYSROUTINESTEXT is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSROUTINESTEXT FROM PUBLIC;

-- === 2.2.23 | review | Ensure that access to SYSIBM.SYSSCHEMAAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSSCHEMAAUTH FROM PUBLIC;

-- === 2.2.24 | review | Ensure that access to SYSIBM.SYSSEQUENCEAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSSEQUENCEAUTH FROM PUBLIC;

-- === 2.2.25 | review | Ensure that access to SYSIBM.SYSSEQUENCES is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSSEQUENCES FROM PUBLIC;

-- === 2.2.26 | review | Ensure that access to SYSIBM.SYSSTMT is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSSTMT FROM PUBLIC;

-- === 2.2.27 | review | Ensure that access to SYSIBM.SYSSTOGROUP is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSSTOGROUP FROM PUBLIC;

-- === 2.2.28 | review | Ensure that access to SYSIBM.SYSTABAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSTABAUTH FROM PUBLIC;

-- === 2.2.29 | review | Ensure that access to SYSIBM.SYSTABLES is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSTABLES FROM PUBLIC;

-- === 2.2.30 | review | Ensure that access to SYSIBM.SYSTABLESPACE is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSTABLESPACE FROM PUBLIC;

-- === 2.2.31 | review | Ensure that access to SYSIBM.SYSTRIGGERS is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSTRIGGERS FROM PUBLIC;

-- === 2.2.32 | review | Ensure that access to SYSIBM.SYSUSERAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSUSERAUTH FROM PUBLIC;

-- === 2.2.34 | review | Ensure that access to SYSIBM.SYSVARIABLEAUTH is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSVARIABLEAUTH FROM PUBLIC;

-- === 2.2.35 | review | Ensure that access to SYSIBM.SYSVIEWS is restricted (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE ALL ON SYSIBM.SYSVIEWS FROM PUBLIC;

-- === 2.4.1 | review | Secure SYSADM authority access (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE SYSADM FROM PUBLIC;

-- === 2.4.2 | review | Secure SYSCTRL authority access (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE SYSCTRL FROM PUBLIC;

-- === 2.4.3 | review | Secure SYSOPR authority access (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE SYSOPR FROM PUBLIC;

-- === 2.4.7 | review | Secure PACKADM authority access (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE PACKADM FROM PUBLIC;

-- === 2.4.8 | review | Secure SQLADM authority access (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE SQLADM FROM PUBLIC;

-- === 2.4.9 | review | Secure database DBADM authority access (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE DBADM FROM PUBLIC;

-- === 2.4.10 | review | Secure database DBCTRL authority access (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE DBCTRL FROM PUBLIC;

-- === 2.4.11 | review | Secure database DBMAINT authority access (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- REVOKE DBMAINT FROM PUBLIC;
