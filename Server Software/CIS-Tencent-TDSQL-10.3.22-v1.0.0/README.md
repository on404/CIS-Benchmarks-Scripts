# CIS Tencent TDSQL 10.3.22 Benchmark v1.0.0

Working files for the CIS Tencent TDSQL 10.3.22 Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Tencent_TDSQL_10.3.22_Benchmark_v1.0.0.xlsx` | All 106 recommendations with their audit and remediation details |
| `CIS_Tencent_TDSQL_10.3.22_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_tencent_tdsql_10_3_22_v1.sh` | Shell script: 5 ready to run, 15 to review first |
| `l2_tencent_tdsql_10_3_22_v1.sh` | Shell script: 1 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 82 |
| L2 | 24 |

## Requirements

- Run it on the computer where Tencent TDSQL 10.3.22 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_tencent_tdsql_10_3_22_v1.sh --show                 # list the settings and their commands
sudo ./l1_tencent_tdsql_10_3_22_v1.sh --apply           # run the ready settings
sudo ./l1_tencent_tdsql_10_3_22_v1.sh --apply --only ID # run one setting, also a review one
./l1_tencent_tdsql_10_3_22_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_tencent_tdsql_10_3_22_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (17)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure the TDSQL Database Is Placed on a Non-System Partition (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 1.2 | Ensure a Dedicated Least-Privilege Account Is Used for TDSQL Processes (Automated) | it has a placeholder to fill in |
| 1.3 | Ensure Interactive Login Is Disabled for TDSQL Service Accounts (Automated) | a mistake can block sign-in or start-up |
| 1.4 | Ensure MYSQL_PWD and Sensitive Environment Variables Are Not Used (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.5 | Ensure Passwords Are Not Passed via the Command Line (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 1.7 | Ensure Appropriate Core Dump Limits Are Set (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.8 | Ensure Unnecessary System Services Are Disabled on TDSQL Hosts (Manual) | CIS marks it as Manual |
| 2.6 | Ensure Default Configuration Passwords Have Been Changed (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 2.7 | Ensure Sensitive Configuration Data Is Encrypted (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 3.1 | Ensure Correct Permissions on TDSQL Data Directories (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.2 | Ensure Correct Permissions on TDSQL Log Directories (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.3 | Ensure Correct Permissions on TDSQL Configuration Files (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.4 | Ensure Correct Permissions on SSL/TLS Certificate Files (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.5 | Ensure Correct Permissions on the TDSQL Binary Directory (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.6 | Ensure Correct Permissions on the TDSQL Boot Directory (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.7 | Ensure Correct Permissions on Backup Directories (Automated) | it uses an example user name |
| 12.2 | Ensure Manager Database Credentials Are Encrypted (Manual) | CIS marks it as Manual; it has a placeholder to fill in |

## Not in the scripts (83)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.9 | Ensure Appropriate System Resource Limits Are Configured (Automated) | the benchmark gives no command |
| 2.1 | Ensure Dedicated Hosts Are Used for TDSQL Components (Manual) | the benchmark gives no command |
| 2.2 | Ensure TDSQL Is Installed from a Trusted Source (Manual) | the benchmark gives no command |
| 2.3 | Ensure a Backup and Recovery Strategy Is Configured (Manual) | the benchmark gives no command |
| 2.4 | Ensure Backup Data Is Encrypted (Manual) | the benchmark gives no command |
| 2.5 | Ensure Backup Recovery Is Tested Regularly (Manual) | the benchmark gives no command |
| 2.8 | Ensure the TDSQL Installation Directory Structure Is Well- Organized (Manual) | the benchmark gives no command |
| 2.9 | Ensure a DDL Change Management Process Is Established (Manual) | the benchmark gives no command |
| 2.10 | Ensure TDSQL Component Versions Are Consistent Across the Cluster (Manual) | the benchmark gives no command |
| 2.11 | Ensure Adequate Disk Space Monitoring Is Configured (Manual) | the benchmark gives no command |
| 3.13 | Ensure Build and Deployment Artifacts Are Removed from Production (Manual) | the benchmark gives no command |
| 3.14 | Ensure Correct Permissions on the Temporary File Directory (Automated) | the benchmark gives no command |
| 4.1 | Ensure `local_infile` Is Disabled (Automated) | the benchmark gives no command |
| 4.2 | Ensure `sql_mode` Contains `STRICT_ALL_TABLES` (Automated) | the benchmark gives no command |
| 4.3 | Ensure `secure_file_priv` Is Correctly Configured (Automated) | the benchmark gives no command |
| 4.4 | Ensure `skip-grant-tables` Is Disabled (Automated) | the benchmark gives no command |
| 4.5 | Ensure Symbolic Links Are Disabled (Automated) | the benchmark gives no command |
| 4.6 | Ensure the `daemon_memcached` Plugin Is Disabled (Automated) | the benchmark gives no command |
| 4.7 | Ensure `default_password_lifetime` Is Reasonably Set (Automated) | the benchmark gives no command |
| 4.8 | Ensure High-Risk Parameters Cannot Be Arbitrarily Modified via `SET GLOBAL` (Manual) | the benchmark gives no command |
| 4.9 | Ensure Gateway-Layer Secure SQL Protection Is Enabled (Automated) | the benchmark gives no command |
| 4.10 | Ensure `binlog_format` Is Set to `ROW` (Automated) | the benchmark gives no command |
| 4.11 | Ensure the TXSQL SQL Firewall Is Enabled (Manual) | the benchmark gives no command |
| 4.12 | Ensure Connection-Control Failed-Login Delay Is Enabled (Automated) | the benchmark gives no command |
| 4.13 | Ensure the TXSQL Recycle Bin Is Enabled (Automated) | the benchmark gives no command |
| 4.14 | Ensure Primary Keys Are Enforced and MyISAM Engine Is Prohibited (Automated) | the benchmark gives no command |
| 5.1 | Ensure No Anonymous Accounts Exist (Automated) | the benchmark gives no command |
| 5.2 | Ensure the `root` Account Is Disabled or Hardened (Manual) | the benchmark gives no command |
| 5.3 | Ensure System Account Privileges Are Minimized (Manual) | the benchmark gives no command |
| 5.4 | Ensure No High-Privilege Accounts Use Wildcard Hostnames (Automated) | the benchmark gives no command |
| 5.5 | Ensure No Excessive `SUPER` Privilege Grants (Manual) | the benchmark gives no command |
| 5.6 | Ensure No Excessive `FILE` Privilege Grants (Manual) | the benchmark gives no command |
| 5.7 | Ensure No Excessive `PROCESS` Privilege Grants (Manual) | the benchmark gives no command |
| 5.8 | Ensure Authentication Is Enabled on the OSS Management Platform (Automated) | the benchmark gives no command |
| 5.9 | Ensure the OSS Super User Password Has Been Changed (Manual) | the benchmark gives no command |
| 5.10 | Ensure the OSS API Allowlist Is Configured (Manual) | the benchmark gives no command |
| 5.11 | Ensure TXSQL System User Hiding and Anti-Forgery Is Enabled (Manual) | the benchmark gives no command |
| 5.12 | Ensure the Callable Scope of OSS Sensitive Interfaces Is Restricted (Manual) | the benchmark gives no command |
| 6.1 | Ensure TXSQL Auditing Is Enabled on All Data Nodes (Manual) | the benchmark gives no command |
| 6.2 | Ensure Audit and Gateway Log Limits Preserve Complete Statements (Manual) | the benchmark gives no command |
| 6.3 | Ensure `log_error_verbosity` Is Reasonably Set (Automated) | the benchmark gives no command |
| 6.4 | Ensure `log_raw` Is Disabled (Automated) | the benchmark gives no command |
| 6.5 | Ensure the Slow Query Log Is Enabled (Automated) | the benchmark gives no command |
| 6.6 | Ensure OSS Management Operations Are Audited (Manual) | the benchmark gives no command |
| 6.7 | Ensure a Reasonable Log Retention Policy (Manual) | the benchmark gives no command |
| 6.8 | Ensure Centralized Audit Log Collection Is Configured (Manual) | the benchmark gives no command |
| 6.9 | Ensure Audit Logs Are Written in Append Mode and Protected from Overwrite (Manual) | the benchmark gives no command |
| 6.10 | Ensure Sensitive OSS Query Interfaces Are Audited (Manual) | the benchmark gives no command |
| 7.1 | Ensure the Default Authentication Plugin Is `caching_sha2_password` (Automated) | the benchmark gives no command |
| 7.2 | Ensure the TDSQL Password Complexity Policy Is Enabled (Manual) | the benchmark gives no command |
| 7.3 | Ensure a Password Expiration Policy Is Configured (Automated) | the benchmark gives no command |
| 7.4 | Ensure an Account Locking Policy Is Configured (Automated) | the benchmark gives no command |
| 7.5 | Ensure Credentials Are Stored Encrypted (Manual) | the benchmark gives no command |
| 7.6 | Ensure Password Reuse Restrictions Are Configured (Automated) | the benchmark gives no command |
| 8.1 | Ensure KMS Is Deployed and Instance Data Encryption Is Enabled (Manual) | the benchmark gives no command |
| 8.2 | Ensure InnoDB Tablespace Encryption Is Enabled for Sensitive Tables (Manual) | the benchmark gives no command |
| 8.3 | Ensure Binary Log Encryption Is Enabled (Automated) | the benchmark gives no command |
| 8.4 | Ensure Encryption Key Rotation Is Configured (Automated) | the benchmark gives no command |
| 9.1 | Ensure SSL/TLS Is Enabled on MySQL Instances (Automated) | the benchmark gives no command |
| 9.2 | Ensure SQLEngine-to-Data-Node Communication Is Encrypted (Automated) | the benchmark gives no command |
| 9.3 | Ensure the Gateway Has SSL Enabled (Automated) | the benchmark gives no command |
| 9.4 | Ensure Connection Timeout Parameters Are Reasonable (Automated) | the benchmark gives no command |
| 9.5 | Ensure `max_connections` Is Capacity-Planned and Monitored (Manual) | the benchmark gives no command |
| 9.6 | Ensure `max_connect_errors` Is Reasonably Set (Automated) | the benchmark gives no command |
| 10.1 | Ensure SSL Is Enabled on the Replication Link (Automated) | the benchmark gives no command |
| 10.2 | Ensure the Replication User Has Minimal Privileges (Automated) | the benchmark gives no command |
| 10.3 | Ensure Strong Synchronous Replication Is Used (Automated) | the benchmark gives no command |
| 11.1 | Ensure ZooKeeper ACLs Are Enabled (Automated) | the benchmark gives no command |
| 11.2 | Ensure ZooKeeper Authentication Credentials Have Been Changed (Manual) | the benchmark gives no command |
| 11.3 | Ensure the Distributed Transaction Mode Is Securely Configured (Automated) | the benchmark gives no command |
| 11.4 | Ensure Cross-Shard Operations Are Appropriately Controlled (Manual) | the benchmark gives no command |
| 11.5 | Ensure Gateway Connection Limits Are Configured (Automated) | the benchmark gives no command |
| 11.6 | Ensure the Gateway Unsafe-Function Denylist Is Configured (Manual) | the benchmark gives no command |
| 12.1 | Ensure OC Tool Credentials Are Changed and Use a Least- Privilege Account (Manual) | the benchmark gives no command |
| 12.3 | Ensure OSS Sensitive Information Masking Is Enabled (Automated) | the benchmark gives no command |
| 12.4 | Ensure the Alerting Mechanism Is Enabled and Configured (Manual) | the benchmark gives no command |
| 12.5 | Ensure the Health Check Interval Is Reasonable (Automated) | the benchmark gives no command |
| 12.6 | Ensure Temporary System Account Passwords Are Cleaned Up (Automated) | the benchmark gives no command |
| 12.7 | Ensure ZooKeeper Orphan Node Cleanup Is Configured (Manual) | the benchmark gives no command |
| 12.8 | Ensure OSS Super User Password Auto-Rotation Is Enabled (Manual) | the benchmark gives no command |
| 12.9 | Ensure Access to KMS Configuration Interfaces Is Restricted (Manual) | the benchmark gives no command |
| 12.10 | Ensure OSS Interface Signature Authentication Is Hardened (Manual) | the benchmark gives no command |
| 12.11 | Ensure Manager Resource Monitoring Thresholds Are Configured (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
