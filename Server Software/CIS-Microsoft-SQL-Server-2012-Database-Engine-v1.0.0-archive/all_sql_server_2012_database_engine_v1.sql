-- CIS Microsoft SQL Server 2012 Database Engine Benchmark v1.0.0 (archived) - All settings
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 5.2
-- There is no undo: save the current configuration first, and test on a test system.

-- === 5.2 | review | Set the 'CHECK_EXPIRATION' Option to ON for All SQL Authenticated Logins Within the Sysadmin Role (Scored)
-- why: it can change what users and applications are allowed to do
-- ALTER LOGIN [login_name] WITH CHECK_EXPIRATION = ON;
