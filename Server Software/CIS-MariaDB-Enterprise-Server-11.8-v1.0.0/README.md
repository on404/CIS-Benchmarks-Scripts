# CIS MariaDB Enterprise Server 11.8 Benchmark v1.0.0

Working files for the CIS MariaDB Enterprise Server 11.8 Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_MariaDB_Enterprise_Server_11.8_Benchmark_v1.0.0.xlsx` | All 84 recommendations with their audit and remediation details |
| `CIS_MariaDB_Enterprise_Server_11.8_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_mariadb_enterprise_server_11_8_v1.sh` | Shell script: 1 ready to run, 14 to review first |
| `l2_mariadb_enterprise_server_11_8_v1.sh` | Shell script: 1 ready to run, 4 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 63 |
| L2 | 21 |

## Requirements

- Run it on the computer where MariaDB Enterprise Server 11.8 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_mariadb_enterprise_server_11_8_v1.sh --show                 # list the settings and their commands
sudo ./l1_mariadb_enterprise_server_11_8_v1.sh --apply           # run the ready settings
sudo ./l1_mariadb_enterprise_server_11_8_v1.sh --apply --only ID # run one setting, also a review one
./l1_mariadb_enterprise_server_11_8_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_mariadb_enterprise_server_11_8_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (18)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Place Databases on Non-System Partitions (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 1.5 | Ensure Interactive Login is Disabled (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.7 | Ensure MariaDB is Run Under a Sandbox Environment (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 2.1.3 | Secure Backup Credentials (Manual) | CIS marks it as Manual |
| 2.1.4 | The Backups Should be Properly Secured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 2.3 | Do Not Specify Passwords on the Command Line (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 3.1 | Ensure 'datadir' Has Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.2 | Ensure 'log_bin_basename' Files Have Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.3 | Ensure 'log_error' Has Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.4 | Ensure 'slow_query_log' Has Appropriate Permissions (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 3.5 | Ensure 'relay_log_basename' Files Have Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.6 | Ensure 'general_log_file' Has Appropriate Permissions (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 3.7 | Ensure SSL/TLS Key and Certificate Files Have Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.8 | Ensure Plugin Directory Has Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.9 | Ensure 'server_audit_file_path' Has Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 3.10 | Ensure File Key Management Encryption Plugin Files Have Appropriate Permissions (Automated) | it has a placeholder to fill in |
| 4.9 | Enable Data-At-Rest Encryption in MariaDB (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 6.4 | Ensure Audit Logging is Enabled (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |

## Not in the scripts (64)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.4 | Verify That the MYSQL_PWD Environment Variable is Not in Use (Automated) | the benchmark gives no command |
| 1.6 | Verify That 'MYSQL_PWD' is Not Set in Users' Profiles (Automated) | the benchmark gives no command |
| 1.8 | Ensure MariaDB Enterprise Server is Installed and Supported (Manual) | the benchmark gives no command |
| 2.1.1 | Backup Policy in Place (Manual) | the benchmark gives no command |
| 2.1.2 | Verify Backups are Good (Manual) | the benchmark gives no command |
| 2.1.5 | Point-in-Time Recovery (Manual) | the benchmark gives no command |
| 2.1.6 | Disaster Recovery (DR) Plan (Manual) | the benchmark gives no command |
| 2.1.7 | Backup of Configuration and Related Files (Manual) | the benchmark gives no command |
| 2.2 | Dedicate the Machine Running MariaDB (Manual) | the benchmark gives no command |
| 2.4 | Do Not Reuse Usernames (Manual) | the benchmark gives no command |
| 2.5 | Ensure Non-Default, Unique Cryptographic Material is in Use (Manual) | the benchmark gives no command |
| 2.6 | Ensure 'password_lifetime' is Less Than or Equal to '365' (Automated) | the benchmark gives no command |
| 2.7 | Lock Out Accounts if Not Currently in Use (Manual) | the benchmark gives no command |
| 2.8 | Ensure Socket Peer-Credential Authentication is Used Appropriately (Manual) | the benchmark gives no command |
| 2.9 | Ensure MariaDB is Bound to One or More Specific IP Addresses (Automated) | the benchmark gives no command |
| 2.10 | Limit Accepted Transport Layer Security (TLS) Versions (Automated) | the benchmark gives no command |
| 2.11 | Require Client-Side Certificates (X.509) (Automated) | the benchmark gives no command |
| 2.12 | Ensure Only Approved Ciphers are Used (Automated) | the benchmark gives no command |
| 2.13 | Ensure Backup Media is Encrypted and Encryption Keys are Protected (Automated) | the benchmark gives no command |
| 4.1 | Ensure the Latest Security Patches are Applied (Manual) | the benchmark gives no command |
| 4.2 | Ensure Example or Test Databases are Not Installed on Production Servers (Automated) | the benchmark gives no command |
| 4.3 | Ensure 'allow-suspicious-udfs' is Set to 'OFF' (Automated) | the benchmark gives no command |
| 4.4 | Ensure 'local_infile' Is Disabled or Restricted (Automated) | the benchmark gives no command |
| 4.5 | Ensure MariaDB is Not Started With 'skip-grant-tables' (Automated) | the benchmark gives no command |
| 4.6 | Ensure Symbolic Links are Disabled (Automated) | the benchmark gives no command |
| 4.7 | Ensure the 'secure_file_priv' is Configured Correctly (Automated) | the benchmark gives no command |
| 4.8 | Ensure 'sql_mode' Contains 'STRICT_ALL_TABLES' (Automated) | the benchmark gives no command |
| 4.10 | Ensure Encryption Keys are Managed Through an Approved Key Management Solution (Automated) | the benchmark gives no command |
| 5.1 | Ensure Only Administrative Users Have Full Database Access (Manual) | the benchmark gives no command |
| 5.2 | Ensure 'FILE' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.3 | Ensure 'PROCESS' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.4 | Ensure 'SUPER' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.5 | Ensure 'SHUTDOWN' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.6 | Ensure 'CREATE USER' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 5.7 | Ensure 'GRANT OPTION' is Not Granted to Non- Administrative Users (Manual) | the benchmark gives no command |
| 5.8 | Ensure 'REPLICATION SLAVE' is Not Granted to Non- Replication Users (Manual) | the benchmark gives no command |
| 5.9 | Ensure DML/DDL Grants are Limited to Specific Databases and Users (Manual) | the benchmark gives no command |
| 5.10 | Securely Define Stored Procedures and Functions DEFINER and INVOKER (Manual) | the benchmark gives no command |
| 5.11 | Ensure Privileges are Assigned Through Roles Where Practical (Manual) | the benchmark gives no command |
| 6.1 | Ensure 'log_error' is Configured Correctly (Automated) | the benchmark gives no command |
| 6.2 | Ensure Log Files are Stored on a Non-System Partition (Automated) | the benchmark gives no command |
| 6.3 | Ensure 'log_warnings' is Set to '2' (Automated) | the benchmark gives no command |
| 6.5 | Ensure server_audit is Configured With FORCE_PLUS_PERMANENT (Automated) | the benchmark gives no command |
| 6.6 | Ensure Binary and Relay Logs are Encrypted (Automated) | the benchmark gives no command |
| 6.7 | Ensure Audit Log Rotation Retains Records for the Required Period (Automated) | the benchmark gives no command |
| 6.8 | Ensure Audit Logs are Forwarded to a Centralized Logging Platform (Automated) | the benchmark gives no command |
| 7.1 | Disable Use of the 'mysql_old_password' Plugin (Automated) | the benchmark gives no command |
| 7.2 | Ensure Passwords are Not Stored in the Global Configuration (Automated) | the benchmark gives no command |
| 7.3 | Ensure Strong Authentication is Utilized for All Accounts (Automated) | the benchmark gives no command |
| 7.4 | Ensure Password Complexity Policies are in Place (Automated) | the benchmark gives no command |
| 7.5 | Ensure No Users Have Wildcard Hostnames (Automated) | the benchmark gives no command |
| 7.6 | Ensure No Anonymous Accounts Exist (Automated) | the benchmark gives no command |
| 7.7 | Prevent Password Reuse (Manual) | the benchmark gives no command |
| 7.8 | Ensure Failed Login Protection and Account Lockout Policies are Configured (Manual) | the benchmark gives no command |
| 7.9 | Ensure Password Expiration Policies are Configured for Interactive Accounts (Manual) | the benchmark gives no command |
| 8.1 | Ensure 'require_secure_transport' is Set to 'ON' and 'have_ssl' is Set to 'YES' (Automated) | the benchmark gives no command |
| 8.2 | Ensure 'ssl_type' is Set to 'ANY', 'X509', or 'SPECIFIED' for All Remote Users (Automated) | the benchmark gives no command |
| 8.3 | Set Maximum Connection Limits for Server and per User (Manual) | the benchmark gives no command |
| 9.1 | Ensure Replication Traffic is Secured (Manual) | the benchmark gives no command |
| 9.2 | Ensure 'MASTER_SSL_VERIFY_SERVER_CERT' is Enabled (Automated) | the benchmark gives no command |
| 9.3 | Ensure 'super_priv' is Not Set to 'Y' for Replication Users (Automated) | the benchmark gives no command |
| 9.4 | Ensure Only Approved Ciphers are Used for Replication (Manual) | the benchmark gives no command |
| 9.5 | Ensure Mutual TLS is Enabled (Manual) | the benchmark gives no command |
| 9.6 | Ensure Replication Accounts Possess Only Required Replication Privileges (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
