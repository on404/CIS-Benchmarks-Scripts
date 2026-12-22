-- CIS IBM DB2 10 Benchmark v1.1.0 (archived) - Level 2
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 6.5,6.6
-- There is no undo: save the current configuration first, and test on a test system.

-- === 6.5 | review | Restrict Access to SYSCAT.EVENTS (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.EVENTS FROM PUBLIC

-- === 6.6 | review | Restrict Access to SYSCAT.EVENTTABLES (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.EVENTTABLES FROM PUBLIC

-- === 6.8 | review | Restrict Access to SYSCAT.INDEXAUTH (Scored)
-- why: it can change what users and applications are allowed to do
-- REVOKE SELECT ON SYSCAT.INDEXAUTH FROM PUBLIC
