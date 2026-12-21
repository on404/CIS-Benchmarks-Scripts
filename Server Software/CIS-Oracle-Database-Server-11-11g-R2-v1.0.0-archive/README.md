# CIS Oracle Database Server 11 - 11g R2 Benchmark v1.0.0 (archived)

Working files for the CIS Oracle Database Server 11 - 11g R2 Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Database_Server_11_-_11g_R2_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 159 recommendations with their audit and remediation details |
| `CIS_Oracle_Database_Server_11_-_11g_R2_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_oracle_database_server_11_11g_r2_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 156 |
| not stated | 3 |

## Requirements

- Run it on the computer where Oracle Database Server 11 - 11g R2 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oracle_database_server_11_11g_r2_v1.sh --show                 # list the settings and their commands
sudo ./l1_oracle_database_server_11_11g_r2_v1.sh --apply           # run the ready settings
sudo ./l1_oracle_database_server_11_11g_r2_v1.sh --apply --only ID # run one setting, also a review one
./l1_oracle_database_server_11_11g_r2_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oracle_database_server_11_11g_r2_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (1)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.4 | Change the default port numbers that connect to Oracle (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines; it uses a value that you have to set first; it comes with an example to adapt |

## Not in the scripts (158)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Change the default password for 'APEX_040000' (Scored) | the benchmark gives no command |
| 1.1.2 | Change the default password for 'APPQOSSYS' (Scored) | the benchmark gives no command |
| 1.1.3 | Change the default password for 'CTXSYS' (Scored) | the benchmark gives no command |
| 1.1.4 | Change the default password for 'DBSNMP' (Scored) | the benchmark gives no command |
| 1.1.5 | Change the default password for 'DIP' (Scored) | the benchmark gives no command |
| 1.1.6 | Change the default password for 'EXFSYS' (Scored) | the benchmark gives no command |
| 1.1.7 | Change the default password for 'MDDATA' (Scored) | the benchmark gives no command |
| 1.1.8 | Change the default password for 'MDSYS' (Scored) | the benchmark gives no command |
| 1.1.9 | Change the default password for 'LBACSYS' (Scored) | the benchmark gives no command |
| 1.1.10 | Change the default password for 'OLAPSYS' (Scored) | the benchmark gives no command |
| 1.1.11 | Change the default password for 'ORACLE_OCM' (Scored) | the benchmark gives no command |
| 1.1.12 | Change the default password for 'ORDDATA' (Scored) | the benchmark gives no command |
| 1.1.13 | Change the default password for 'ORDPLUGINS' (Scored) | the benchmark gives no command |
| 1.1.14 | Change the default password for 'ORDSYS' (Scored) | the benchmark gives no command |
| 1.1.15 | Change the default password for 'OUTLN' (Scored) | the benchmark gives no command |
| 1.1.16 | Change the default password for 'OWBSYS_AUDIT' (Scored) | the benchmark gives no command |
| 1.1.17 | Change the default password for 'OWBSYS' (Scored) | the benchmark gives no command |
| 1.1.18 | Change the default password for 'SI_INFORMTN_SCHEMA' (Scored) | the benchmark gives no command |
| 1.1.19 | Change the default password for 'SPATIAL_CSW_ADMIN_USR' (Scored) | the benchmark gives no command |
| 1.1.20 | Change the default password for 'SPATIAL_WFS_ADMIN_USR' (Scored) | the benchmark gives no command |
| 1.1.21 | Change the default password for 'SYS' (Scored) | the benchmark gives no command |
| 1.1.22 | Change the default password for 'SYSTEM' (Scored) | the benchmark gives no command |
| 1.1.23 | Change the default password for 'WK_TEST' (Scored) | the benchmark gives no command |
| 1.1.24 | Change the default password for 'WKPROXY' (Scored) | the benchmark gives no command |
| 1.1.25 | Change the default password for 'WKSYS' (Scored) | the benchmark gives no command |
| 1.1.26 | Change the default password for 'WMSYS' (Scored) | the benchmark gives no command |
| 1.1.27 | Change the default password for 'XDB' (Scored) | the benchmark gives no command |
| 1.2.1 | Remove the sample user 'BI' (Scored) | the benchmark gives no command |
| 1.2.2 | Remove the sample user 'HR' (Scored) | the benchmark gives no command |
| 1.2.3 | Remove the sample user 'IX' (Scored) | the benchmark gives no command |
| 1.2.4 | Remove the sample user 'OE' (Scored) | the benchmark gives no command |
| 1.2.5 | Remove the sample user 'PM' (Scored) | the benchmark gives no command |
| 1.2.6 | Remove the sample user 'SCOTT' (Scored) | the benchmark gives no command |
| 1.2.7 | Remove the sample user 'SH' (Scored) | the benchmark gives no command |
| 1.3 | Ensure the latest version/patches for Oracle software is installed (Not Scored) | the benchmark gives no command |
| 2.1.1 | Setting for 'secure_control_listener_name' parameter (Scored) | the benchmark gives no command |
| 2.1.2 | extproc configuration in listener.ora (Scored) | the benchmark gives no command |
| 2.1.3 | Setting for the 'admin_restrictions_listener_name' parameter (Scored) | the benchmark gives no command |
| 2.1.5 | Setting for parameter 'secure_register_listener_name' parameter (Scored) | the benchmark gives no command |
| 2.3 | Setting for the 'audit_sys_operations' parameter (Scored) | the benchmark gives no command |
| 2.4 | Setting for the 'audit_trail' parameter (Scored) | the benchmark gives no command |
| 2.5 | Setting for the 'global_names' parameter (Scored) | the benchmark gives no command |
| 2.6 | Setting for the 'local_listener' parameter (Scored) | the benchmark gives no command |
| 2.7 | Setting for the 'o7_dictionary_accessibility' parameter (Scored) | the benchmark gives no command |
| 2.8 | Setting for the 'os_roles' parameter (Scored) | the benchmark gives no command |
| 2.9 | Setting for the 'remote_listener' parameter (Scored) | the benchmark gives no command |
| 2.10 | Setting for the 'remote_login_passwordfile' parameter (Scored) | the benchmark gives no command |
| 2.11 | Setting for the 'remote_os_authent' parameter (Scored) | the benchmark gives no command |
| 2.12 | Setting for the 'remote_os_roles' parameter (Scored) | the benchmark gives no command |
| 2.13 | Setting for the 'utl_file_dir' parameter (Scored) | the benchmark gives no command |
| 2.14 | Setting for the 'sec_case_sensitive_logon' parameter (Scored) | the benchmark gives no command |
| 2.15 | Setting for the 'sec_max_failed_login_attempts' parameter (Scored) | the benchmark gives no command |
| 2.16 | Setting for the 'sec_protocol_error_further_action' parameter (Scored) | the benchmark gives no command |
| 2.17 | Setting for the 'sec_protocol_error_trace_action' parameter (Scored) | the benchmark gives no command |
| 2.18 | Setting for the 'sec_return_server_release_banner' parameter (Scored) | the benchmark gives no command |
| 2.19 | Setting for the 'sql92_security' parameter (Scored) | the benchmark gives no command |
| 2.20 | Setting for undocumented '_trace_files_public' parameter (Scored) | the benchmark gives no command |
| 3.1 | Restrictions on failed login attempts via the default DB profile (Scored) | the benchmark gives no command |
| 3.2 | Requirements for account locking via on the default DB profile (Scored) | the benchmark gives no command |
| 3.3 | Restrictions on password duration via the default DB profile (Scored) | the benchmark gives no command |
| 3.4 | Restrictions on password history via the default DB profile (Scored) | the benchmark gives no command |
| 3.5 | Restrictions on password use (reuse) via a DB profile (Scored) | the benchmark gives no command |
| 3.6 | Requirements for account locking (grace time) via a DB profile (Scored) | the benchmark gives no command |
| 3.7 | Requirements for limiting EXTERNAL user login capability (Scored) | the benchmark gives no command |
| 3.8 | Requirement for setting the password verification function (Not Scored) | the benchmark gives no command |
| 3.9 | Requirements for limiting the number of sessions per user (Scored) | the benchmark gives no command |
| 4.1.1 | Limit public access to the DBMS_ADVISOR package (Scored) | the benchmark gives no command |
| 4.1.2 | Limit public access to the DBMS_CRYPTO package (Scored) | the benchmark gives no command |
| 4.1.3 | Limit public access to the DBMS_JAVA package (Scored) | the benchmark gives no command |
| 4.1.4 | Limit public access to the DBMS_JAVA_TEST package (Scored) | the benchmark gives no command |
| 4.1.5 | Limit public access to the DBMS_JOB package (Scored) | the benchmark gives no command |
| 4.1.6 | Limit public access to the DBMS_LDAP package (Scored) | the benchmark gives no command |
| 4.1.7 | Limit public access to the DBMS_LOB package (Scored) | the benchmark gives no command |
| 4.1.8 | Limit public access to the DBMS_OBFUSCATION_TOOLKIT package (Scored) | the benchmark gives no command |
| 4.1.9 | Limit public access to the DBMS_RANDOM package (Scored) | the benchmark gives no command |
| 4.1.10 | Limit public access to the DBMS_SCHEDULER package (Scored) | the benchmark gives no command |
| 4.1.11 | Limit public access to the DBMS_SQL package (Scored) | the benchmark gives no command |
| 4.1.12 | Limit public access to the DBMS_XMLGEN package (Scored) | the benchmark gives no command |
| 4.1.13 | Limit public access to the DBMS_XMLQUERY package (Scored) | the benchmark gives no command |
| 4.1.14 | Limit public access to the UTL_FILE package (Scored) | the benchmark gives no command |
| 4.1.15 | Limit public access to the UTL_INADDR package (Scored) | the benchmark gives no command |
| 4.1.16 | Limit public access to the UTL_TCP package (Scored) | the benchmark gives no command |
| 4.1.17 | Limit public access to the UTL_MAIL package (Scored) | the benchmark gives no command |
| 4.1.18 | Limit public access to the UTL_SMTP package (Scored) | the benchmark gives no command |
| 4.1.19 | Limit public access to the UTL_DBWS package (Scored) | the benchmark gives no command |
| 4.1.20 | Limit public access to the UTL_ORAMTS package (Scored) | the benchmark gives no command |
| 4.1.21 | Limit public access to the UTL_HTTP package (Scored) | the benchmark gives no command |
| 4.1.22 | Limit public access to the HTTPURITYPE object type (Scored) | the benchmark gives no command |
| 4.2.1 | Limiting public user access to the DBMS_SYS_SQL package (Scored) | the benchmark gives no command |
| 4.2.2 | Limit public access to the DBMS_BACKUP_RESTORE package (Scored) | the benchmark gives no command |
| 4.2.3 | Limiting public user access to the DBMS_AQADM_SYSCALLS package (Scored) | the benchmark gives no command |
| 4.2.4 | Limiting public user access to the DBMS_REPACT_SQL_UTL package (Scored) | the benchmark gives no command |
| 4.2.5 | Limiting public user access to the INITJVMAUX package (Scored) | the benchmark gives no command |
| 4.2.6 | Limiting public user access to the DBMS_STREAMS_ADM_UTL package (Scored) | the benchmark gives no command |
| 4.2.7 | Limiting public user access to the DBMS_AQADM_SYS package (Scored) | the benchmark gives no command |
| 4.2.8 | Limiting public user access to the DBMS_STREAMS_RPC package (Scored) | the benchmark gives no command |
| 4.2.9 | Limiting public user access to the DBMS_AQADM_SYS package (Scored) | the benchmark gives no command |
| 4.2.10 | Limiting public user access to the DBMS_PRVTAQIM package (Scored) | the benchmark gives no command |
| 4.2.11 | Limiting public user access to the LTADM package (Scored) | the benchmark gives no command |
| 4.2.12 | Limiting public user access to the WWV_DBMS_SQL package (Scored) | the benchmark gives no command |
| 4.2.13 | Limiting public user access to the WWV_EXECUTE_IMMEDIATE package (Scored) | the benchmark gives no command |
| 4.2.14 | Limiting public user access to the DBMS_IJOB package (Scored) | the benchmark gives no command |
| 4.2.15 | Limiting public user access to the DBMS_FILE_TRANSFER package (Scored) | the benchmark gives no command |
| 4.3.1 | Limiting users by restricting the SELECT ANY DICTIONARY privilege (Scored) | the benchmark gives no command |
| 4.3.2 | Limiting users by restricting the SELECT ANY TABLE privilege (Scored) | the benchmark gives no command |
| 4.3.3 | Limiting users by restricting the AUDIT SYSTEM privilege (Scored) | the benchmark gives no command |
| 4.3.4 | Limiting users by restricting the EXEMPT ACCESS POLICY (Scored) | the benchmark gives no command |
| 4.3.5 | Limiting users by restricting the BECOME USER privilege (Scored) | the benchmark gives no command |
| 4.3.6 | Limiting users by restricting the CREATE PROCEDURE privilege (Scored) | the benchmark gives no command |
| 4.3.7 | Limiting users by restricting the ALTER SYSTEM privilege (Scored) | the benchmark gives no command |
| 4.3.8 | Limiting users by restricting the CREATE ANY LIBRARY privilege (Not Scored) | the benchmark gives no command |
| 4.3.9 | Limiting users by restricting GRANT ANY OBJECT PRIVILEGE privilege (Scored) | the benchmark gives no command |
| 4.3.10 | Limiting users by restricting GRANT ANY ROLE privilege (Scored) | the benchmark gives no command |
| 4.3.11 | Limiting users by restricting GRANT ANY PRIVILEGE privilege (Scored) | the benchmark gives no command |
| 4.4.1 | Limiting user authorizations for the DELETE_CATALOG_ROLE (Not Scored) | the benchmark gives no command |
| 4.4.2 | Limiting user authorizations for the SELECT_CATALOG_ROLE (Not Scored) | the benchmark gives no command |
| 4.4.3 | Limiting user authorizations for the EXECUTE_CATALOG role (Not Scored) | the benchmark gives no command |
| 4.4.4 | Limiting users by restricting the DBA role (Not Scored) | the benchmark gives no command |
| 4.5.1 | Limiting authorizations for the SYS.AUD$ table (Scored) | the benchmark gives no command |
| 4.5.2 | Limiting authorizations for the SYS.USER_HISTORY$ table (Scored) | the benchmark gives no command |
| 4.5.3 | Limiting authorizations for the SYS.LINK$ table (Scored) | the benchmark gives no command |
| 4.5.4 | Limiting authorizations for the SYS.USER$ table (Scored) | the benchmark gives no command |
| 4.5.5 | Limiting user authorizations for the DBA_% views (Scored) | the benchmark gives no command |
| 4.5.6 | Limiting authorizations for the SCHEDULER$_CREDENTIAL table (Scored) | the benchmark gives no command |
| 4.5.7 | Drop table sys.user$mig (Scored) | the benchmark gives no command |
| 4.6 | Limiting basic user privileges to restrict the ANY keyword (Scored) | the benchmark gives no command |
| 4.7 | Limiting users by restricting the WITH_ADMIN privilege (Scored) | the benchmark gives no command |
| 4.8 | Limit direct privileges for proxy user (Scored) | the benchmark gives no command |
| 4.9 | Revoke execute any procedure from user OUTLN (Scored) | the benchmark gives no command |
| 4.10 | Revoke execute any procedure from user DBSNMP (Scored) | the benchmark gives no command |
| 5.1 | Audit all CREATE SESSION (logon/logoff) activities (Scored) | the benchmark gives no command |
| 5.2 | Audit all CREATE USER object activities/requests (Scored) | the benchmark gives no command |
| 5.3 | Audit all ALTER USER object activities/requests (Scored) | the benchmark gives no command |
| 5.4 | Audit all DROP USER object activities/requests (Scored) | the benchmark gives no command |
| 5.5 | Audit all user ROLE activities/requests (Scored) | the benchmark gives no command |
| 5.6 | Audit all user GRANT ROLE activities/requests (Scored) | the benchmark gives no command |
| 5.7 | Audit all user CREATE PROFILE activities/requests (Scored) | the benchmark gives no command |
| 5.8 | Audit all user ALTER PROFILE activities/requests (Scored) | the benchmark gives no command |
| 5.9 | Audit all user DROP PROFILE activities/requests (Scored) | the benchmark gives no command |
| 5.10 | Audit all DATABASE LINK activities/requests (Scored) | the benchmark gives no command |
| 5.11 | Audit all PUBLIC DATABASE LINK activities/requests (Scored) | the benchmark gives no command |
| 5.12 | Audit all PUBLIC SYNONYM activities/requests (Scored) | the benchmark gives no command |
| 5.13 | Audit all user SYNONYM activities/requests (Scored) | the benchmark gives no command |
| 5.14 | Audit all grants and revokes of privileges on directories (Scored) | the benchmark gives no command |
| 5.15 | Audit all user SELECT ANY DICTIONARY activities/requests (Scored) | the benchmark gives no command |
| 5.16 | Audit all user GRANT ANY OBJECT PRIVILEGE activities/requests (Scored) | the benchmark gives no command |
| 5.17 | Audit all user GRANT ANY PRIVILEGE activities/requests (Not Scored) | the benchmark gives no command |
| 5.18 | Audit all user CREATE PROCEDURE activities/requests (Scored) | the benchmark gives no command |
| 5.19 | Audit all user CREATE ANY PROCEDURE activities/requests (Scored) | the benchmark gives no command |
| 5.20 | Audit all user ALTER ANY PROCEDURE activities/requests (Scored) | the benchmark gives no command |
| 5.21 | Audit all user DROP ANY PROCEDURE activities/requests (Scored) | the benchmark gives no command |
| 5.22 | Audit all user CREATE ANY LIBRARY activities/requests (Scored) | the benchmark gives no command |
| 5.23 | Audit all user DROP ANY LIBRARY activities/requests (Scored) | the benchmark gives no command |
| 5.24 | Audit all user CREATE ANY TRIGGER activities/requests (Scored) | the benchmark gives no command |
| 5.25 | Audit all user ALTER ANY TRIGGER activities/requests (Scored) | the benchmark gives no command |
| 5.26 | Audit all user DROP ANY TRIGGER activities/requests (Scored) | the benchmark gives no command |
| 5.27 | Set AUDIT ALL ON SYS.AUD$ activities (Scored) | the benchmark gives no command |
| 5.28 | Audit all user ALTER SYSTEM activities/requests (Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
