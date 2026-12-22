-- CIS MS SQL Server 2016 Database STIG Benchmark v1.0.0 - CAT III
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 1.4,1.22
-- There is no undo: save the current configuration first, and test on a test system.

-- === 1.4 | review | SQL6-D0-000500 SQL Server must protect against a user falsely repudiating by use of system-versioned tables (Temporal Tables). (Manual)
-- why: CIS marks it as Manual; it can change what users and applications are allowed to do
-- ALTER TABLE InsurancePolicy
-- ADD PERIOD FOR SYSTEM_TIME (SysStartTime, SysEndTime),
-- SysStartTime datetime2 GENERATED ALWAYS AS ROW START HIDDEN NOT NULL DEFAULT GETUTCDATE(),
-- SysEndTime datetime2 GENERATED ALWAYS AS ROW END HIDDEN NOT NULL DEFAULT CONVERT(DATETIME2, '9999-12-31 23:59:59.99999999');
-- ALTER TABLE InsurancePolicy SET (SYSTEM_VERSIONING = ON (HISTORY_TABLE=dbo.InsurancePolicyHistory));

-- === 1.22 | review | SQL6-D0-002800 SQL Server must enforce discretionary access control policies, as defined by the data owner, over defined subjects and objects. (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER AUTHORIZATION ON <Securable> TO <Principal>
--
-- REVOKE [Permission] ON <Securable> TO <Principal>
