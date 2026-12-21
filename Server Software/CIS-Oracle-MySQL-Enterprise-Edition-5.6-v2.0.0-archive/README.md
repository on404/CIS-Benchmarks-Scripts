# CIS Oracle MySQL Enterprise Edition 5.6 Benchmark v2.0.0 (archived)

Working files for the CIS Oracle MySQL Enterprise Edition 5.6 Benchmark v2.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_MySQL_Enterprise_Edition_5.6_Benchmark_v2.0.0_ARCHIVE.xlsx` | All 78 recommendations with their audit and remediation details |
| `CIS_Oracle_MySQL_Enterprise_Edition_5.6_Benchmark_v2.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_oracle_mysql_enterprise_edition_5_6_v2.sh` | Shell script: 1 ready to run, 10 to review first |
| `l2_oracle_mysql_enterprise_edition_5_6_v2.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 63 |
| L2 | 15 |

## Requirements

- Run it on the computer where Oracle MySQL Enterprise Edition 5.6 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oracle_mysql_enterprise_edition_5_6_v2.sh --show                 # list the settings and their commands
sudo ./l1_oracle_mysql_enterprise_edition_5_6_v2.sh --apply           # run the ready settings
sudo ./l1_oracle_mysql_enterprise_edition_5_6_v2.sh --apply --only ID # run one setting, also a review one
./l1_oracle_mysql_enterprise_edition_5_6_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oracle_mysql_enterprise_edition_5_6_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (12)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Place Databases on Non-System Partitions (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 1.5 | Ensure Interactive Login is Disabled (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 2.8 | Ensure Socket Peer-Credential Authentication is Used Appropriately (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.1 | Ensure 'datadir' Has Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.2 | Ensure 'log_bin_basename' Files Have Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.3 | Ensure 'log_error' Has Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.4 | Ensure 'slow_query_log' Has Appropriate Permissions (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.5 | Ensure 'relay_log_basename' Files Have Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.6 | Ensure 'general_log_file' Has Appropriate Permissions (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.7 | Ensure SSL Key Files Have Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.8 | Ensure Plugin Directory Has Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.9 | Ensure 'audit_log_file' Has Appropriate Permissions (Automated) | it has a placeholder to fill in |

## Not in the scripts (65)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.3 | Disable MySQL Command History (Automated) | the benchmark gives no command |
| 1.4 | Verify That the MYSQL_PWD Environment Variable Is Not In Use (Automated) | the benchmark gives no command |
| 1.6 | Verify That 'MYSQL_PWD' Is Not Set In Users' Profiles (Automated) | the benchmark gives no command |
| 2.1.1 | Backup Policy in Place (Manual) | the benchmark gives no command |
| 2.1.2 | Verify Backups are Good (Manual) | the benchmark gives no command |
| 2.1.3 | Secure Backup Credentials (Manual) | the benchmark gives no command |
| 2.1.4 | The Backups Should be Properly Secured (Manual) | the benchmark gives no command |
| 2.1.5 | Point-in-Time Recovery (Manual) | the benchmark gives no command |
| 2.1.6 | Disaster recovery plan (Manual) | the benchmark gives no command |
| 2.1.7 | Backup of Configuration and Related Files (Manual) | the benchmark gives no command |
| 2.2 | Dedicate the Machine Running MySQL (Manual) | the benchmark gives no command |
| 2.3 | Do Not Specify Passwords in Command Line (Manual) | the benchmark gives no command |
| 2.4 | Do Not Reuse Usernames (Manual) | the benchmark gives no command |
| 2.5 | Ensure Non-Default, Unique Cryptographic Material is in Use (Manual) | the benchmark gives no command |
| 2.6 | Ensure Password Complexity is Configured (Automated) | the benchmark gives no command |
| 2.7 | Ensure AES Encryption Mode for AES_ENCRYPT/AES_DECRYPT is Configured Correctly (Automated) | the benchmark gives no command |
| 2.9 | Ensure MySQL is Bound to an IP Address (Automated) | the benchmark gives no command |
| 2.10 | Ensure Only Approved Ciphers are Used (Automated) | the benchmark gives no command |
| 2.11 | Implement Connection Delays to Limit Failed Login Attempts (Automated) | the benchmark gives no command |
| 4.1 | Ensure Latest Security Patches Are Applied (Manual) | the benchmark gives no command |
| 4.2 | Ensure Example or Test Databases are Not Installed on Production Servers (Automated) | the benchmark gives no command |
| 4.3 | Ensure 'allow-suspicious-udfs' Is Set to 'OFF' (Manual) | the benchmark gives no command |
| 4.4 | Ensure 'local_infile' Is Disabled (Automated) | the benchmark gives no command |
| 4.5 | Ensure 'mysqld' is Not Started with '--skip-grant-tables' (Manual) | the benchmark gives no command |
| 4.6 | Ensure Symbolic Links are Disabled (Automated) | the benchmark gives no command |
| 4.7 | Ensure the 'daemon_memcached' Plugin Is Disabled (Automated) | the benchmark gives no command |
| 4.8 | Ensure the 'secure_file_priv' is Configured Correctly (Automated) | the benchmark gives no command |
| 4.9 | Ensure 'sql_mode' Contains 'STRICT_ALL_TABLES' (Automated) | the benchmark gives no command |
| 5.1 | Ensure Only Administrative Users Have Full Database Access (Manual) | the benchmark gives no command |
| 5.2 | Ensure 'FILE' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.3 | Ensure 'PROCESS' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.4 | Ensure 'SUPER' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.5 | Ensure 'SHUTDOWN' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.6 | Ensure 'CREATE USER' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.7 | Ensure 'GRANT OPTION' is Not Granted to Non- Administrative Users (Manual) | the benchmark gives no command |
| 5.8 | Ensure 'REPLICATION SLAVE' is Not Granted to Non- Administrative Users (Manual) | the benchmark gives no command |
| 5.9 | Ensure DML/DDL Grants Are Limited to Specific Databases and Users (Manual) | the benchmark gives no command |
| 5.10 | Securely Define Stored Procedures and Functions DEFINER and INVOKER (Manual) | the benchmark gives no command |
| 6.1 | Ensure 'log_error' Is Not Empty (Automated) | the benchmark gives no command |
| 6.2 | Ensure Log Files Are Stored on a Non-System Partition (Automated) | the benchmark gives no command |
| 6.3 | Ensure 'log_warnings' Is Set to '2' (Automated) | the benchmark gives no command |
| 6.4 | Ensure 'log-raw' Is Set to 'OFF' (Automated) | the benchmark gives no command |
| 6.5 | Ensure 'audit_log_connection_policy' is Not Set to 'NONE' (Automated) | the benchmark gives no command |
| 6.6 | Ensure 'audit_log_exclude_accounts' is Set to 'NULL' (Automated) | the benchmark gives no command |
| 6.7 | Ensure 'audit_log_include_accounts' is Set to 'NULL' (Automated) | the benchmark gives no command |
| 6.8 | Ensure 'audit_log_policy' is Set to 'LOGINS' (Automated) | the benchmark gives no command |
| 6.9 | Ensure All Statements and Connections are Logged (Automated) | the benchmark gives no command |
| 6.10 | Esnure 'audit_log_strategy' is Set to 'SYNCHRONOUS' or 'SEMISYNCRONOUS' (Automated) | the benchmark gives no command |
| 6.11 | Ensure the Audit Plugin Can't be Unloaded (Automated) | the benchmark gives no command |
| 7.1 | Ensure 'old_passwords' Is Not Set to '1' (Automated) | the benchmark gives no command |
| 7.2 | Ensure 'secure_auth' is Set to 'ON' (Automated) | the benchmark gives no command |
| 7.3 | Ensure Passwords Are Not Stored in the Global Configuration (Automated) | the benchmark gives no command |
| 7.4 | Ensure 'sql_mode' Contains 'NO_AUTO_CREATE_USER' (Automated) | the benchmark gives no command |
| 7.5 | Ensure Passwords are Set for All MySQL Accounts (Automated) | the benchmark gives no command |
| 7.6 | Ensure Password Complexity Policies are in Place (Automated) | the benchmark gives no command |
| 7.7 | Ensure No Users Have Wildcard Hostnames (Automated) | the benchmark gives no command |
| 7.8 | Ensure No Anonymous Accounts Exist (Automated) | the benchmark gives no command |
| 8.1 | Ensure 'have_ssl' Is Set to 'YES' (Automated) | the benchmark gives no command |
| 8.2 | Ensure 'ssl_type' Is Set to 'ANY', 'X509', or 'SPECIFIED' for All Remote Users (Automated) | the benchmark gives no command |
| 8.3 | Set Maximum Connection Limits for Server and per User (Manual) | the benchmark gives no command |
| 9.1 | Ensure Replication Traffic Is Secured (Manual) | the benchmark gives no command |
| 9.2 | Ensure 'MASTER_SSL_VERIFY_SERVER_CERT' Is Set to 'YES' or '1' (Automated) | the benchmark gives no command |
| 9.3 | Ensure 'master_info_repository' Is Set to 'TABLE' (Automated) | the benchmark gives no command |
| 9.4 | Ensure 'super_priv' Is Not Set to 'Y' for Replication Users (Automated) | the benchmark gives no command |
| 9.5 | Ensure No Replication Users Have Wildcard Hostnames (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
