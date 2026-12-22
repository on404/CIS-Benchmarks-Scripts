-- CIS Snowflake Foundations Benchmark v2.0.1 - Level 1
-- SQL commands from the benchmark. Every setting is commented out, so running or pasting this file changes nothing.
-- Read a setting, replace the example names and <...> values, then take out the comment mark, or print it with:
--   python3 tools/cis_commands.py FILE --only 1.3,1.4
-- There is no undo: save the current configuration first, and test on a test system.

-- === 1.3 | review | Ensure that Snowflake password is unset for SCIM-managed users (Manual)
-- why: CIS marks it as Manual; it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <username>
--     SET PASSWORD = NULL;

-- === 1.4 | review | Ensure that person users do not use password-only authentication (Automated)
-- why: it can change what users and applications are allowed to do
-- CREATE AUTHENTICATION POLICY enforce_password_mfa
-- -- Require MFA enrollment when logging in with username and password MFA_ENROLLMENT = REQUIRED;
-- ALTER ACCOUNT SET AUTHENTICATION POLICY enforce_password_mfa;

-- === 1.5 | review | Ensure minimum password length is set to 14 characters or more (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE PASSWORD POLICY <password_policy>
--         PASSWORD_MIN_LENGTH = 14
--         PASSWORD_MAX_AGE_DAYS = 0;
--
-- ALTER ACCOUNT
--         SET PASSWORD POLICY <password_policy>;

-- === 1.7 | review | Ensure authentication key pairs are rotated at least every 90 days (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <username> SET RSA_PUBLIC_KEY_2='JERUEHtcve...';
--
-- ALTER USER <username> UNSET RSA_PUBLIC_KEY;

-- === 1.8 | review | Ensure that users who did not log in for 90 days are disabled (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER  <user_name> SET DISABLED = true;

-- === 1.9 | review | Ensure that the idle session timeout is set to 15 minutes or less for users with the ACCOUNTADMIN and SECURITYADMIN roles (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE SESSION POLICY <session_policy>
--         SESSION_IDLE_TIMEOUT_MINS = 15,
--         SESSION_UI_IDLE_TIMEOUT_MINS = 15;
--
-- ALTER USER <username> SET SESSION POLICY <session_policy>;
-- ALTER ACCOUNT SET SESSION POLICY <session_policy>;

-- === 1.10 | review | Limit the number of users with ACCOUNTADMIN and SECURITYADMIN (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE ROLE ACCOUNTADMIN FROM USER <username>
--
-- REVOKE ROLE SECURITYADMIN FROM USER <username>

-- === 1.11 | review | Ensure that all users granted the ACCOUNTADMIN role have a verified email address assigned (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <username>
--         SET EMAIL = <email_address>;

-- === 1.12 | review | Ensure that no users have ACCOUNTADMIN or SECURITYADMIN as the default role (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- ALTER USER <user_name>
--         SET DEFAULT_ROLE = <job_appropriate_role>;

-- === 1.13 | review | Ensure that the ACCOUNTADMIN or SECURITYADMIN role is not granted to any custom role (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- REVOKE SECURITYADMIN ON ACCOUNT FROM ROLE <custom_role>;
-- REVOKE ACCOUNTADMIN ON ACCOUNT FROM ROLE <custom_role>;

-- === 1.14 | review | Ensure that Snowflake tasks are not owned by the ACCOUNTADMIN or SECURITYADMIN roles (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE ROLE <task_specific_role>;
-- GRANT OWNERSHIP ON TASK <task_name> TO ROLE <task_specific_role>;
--
-- REVOKE ALL PRIVILEGES ON TASK <task_name> FROM ROLE ACCOUNTADMIN;
-- REVOKE ALL PRIVILEGES ON TASK <task_name> FROM ROLE SECURITYADMIN;

-- === 1.15 | review | Ensure that Snowflake tasks do not run with the ACCOUNTADMIN or SECURITYADMIN role privileges (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE ROLE <task_specific_role>;
-- GRANT OWNERSHIP ON TASK <task_name> TO ROLE <task_specific_role>;
--
-- REVOKE ALL PRIVILEGES ON TASK <task_name> FROM ROLE ACCOUNTADMIN;
-- REVOKE ALL PRIVILEGES ON TASK <task_name> FROM ROLE SECURITYADMIN;

-- === 1.16 | review | Ensure that Snowflake stored procedures are not owned by the ACCOUNTADMIN or SECURITYADMIN roles (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE ROLE <procedure_specific_role>;
-- GRANT OWNERSHIP ON PROCEDURE <procedure_name> TO ROLE <procedure_specific_role>;
--
-- REVOKE ALL PRIVILEGES ON PROCEDURE <procedure_name> FROM ROLE ACCOUNTADMIN; REVOKE ALL PRIVILEGES ON PROCEDURE <procedure_name> FROM ROLE SECURITYADMIN;

-- === 1.17 | review | Ensure Snowflake stored procedures do not run with ACCOUNTADMIN or SECURITYADMIN role privileges (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE ROLE <procedure_specific_role>;
-- GRANT OWNERSHIP ON PROCEDURE <procedure_name> TO ROLE <procedure_specific_role>;
--
-- REVOKE ALL PRIVILEGES ON PROCEDURE <procedure_name> FROM ROLE ACCOUNTADMIN; REVOKE ALL PRIVILEGES ON PROCEDURE <procedure_name> FROM ROLE SECURITYADMIN;

-- === 1.18 | review | Ensure that an account-level authentication policy has been configured to require network policies when using Programmatic Access Tokens (PATs) (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE AUTHENTICATION POLICY <policy_name> PAT_POLICY= (NETWORK_POLICY_EVALUATION=ENFORCED_REQUIRED);
--
-- ALTER ACCOUNT SET AUTHENTICATION POLICY <policy_name>;

-- === 1.19 | review | Ensure that an account-level authentication policy has been configured to require Programmatic Access Tokens be rotated at least every 90 days (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE AUTHENTICATION POLICY <policy_name> PAT_POLICY= (MAX_EXPIRY_IN_DAYS=90);
--
-- ALTER ACCOUNT SET AUTHENTICATION POLICY <policy_name>;

-- === 4.2 | review | Ensure AES encryption key size used to encrypt files stored in internal stages is set to 256 bits (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER ACCOUNT
--     SET CLIENT_ENCRYPTION_KEY_SIZE=256;

-- === 4.5 | review | Ensure that the REQUIRE_STORAGE_INTEGRATION_FOR_STAGE_CREATIO N account parameter is set to true (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER ACCOUNT
--         SET REQUIRE_STORAGE_INTEGRATION_FOR_STAGE_CREATION=true;

-- === 4.6 | review | Ensure that the REQUIRE_STORAGE_INTEGRATION_FOR_STAGE_OPERATI ON account parameter is set to true (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER ACCOUNT
--    SET REQUIRE_STORAGE_INTEGRATION_FOR_STAGE_OPERATION=true;

-- === 4.7 | review | Ensure that all external stages have storage integrations (Automated)
-- why: it has a value to fill in; it can change what users and applications are allowed to do
-- CREATE STORAGE INTEGRATION <my_storage_integration>
--         TYPE = EXTERNAL_STAGE
--         STORAGE_PROVIDER = 'S3'
--         ENABLED = TRUE
--         STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::001234567890:role/myrole';
--
-- ALTER STAGE <my_external_stage> SET STORAGE_INTEGRATION = <my_storage_integration>;

-- === 4.8 | review | Ensure that the PREVENT_UNLOAD_TO_INLINE_URL account parameter is set to true (Automated)
-- why: it can change what users and applications are allowed to do
-- ALTER ACCOUNT
--     SET PREVENT_UNLOAD_TO_INLINE_URL=true;
