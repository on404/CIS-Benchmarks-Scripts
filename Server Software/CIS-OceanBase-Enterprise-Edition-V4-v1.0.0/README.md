# CIS OceanBase Enterprise Edition V4 Benchmark v1.0.0

Working files for the CIS OceanBase Enterprise Edition V4 Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_OceanBase_Enterprise_Edition_V4_Benchmark_v1.0.0.xlsx` | All 42 recommendations with their audit and remediation details |
| `CIS_OceanBase_Enterprise_Edition_V4_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_oceanbase_enterprise_edition_v4_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 34 |
| L2 | 8 |

## Requirements

- Run it on the computer where OceanBase Enterprise Edition V4 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oceanbase_enterprise_edition_v4_v1.sh --show                 # list the settings and their commands
sudo ./l1_oceanbase_enterprise_edition_v4_v1.sh --apply           # run the ready settings
sudo ./l1_oceanbase_enterprise_edition_v4_v1.sh --apply --only ID # run one setting, also a review one
./l1_oceanbase_enterprise_edition_v4_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oceanbase_enterprise_edition_v4_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (2)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.3 | Ensure 'data_dir' Has Appropriate Permissions (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.4 | Use Dedicated Least Privileged Account for OceanBase Daemon/Service (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it uses an example user name |

## Not in the scripts (40)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Place Databases on Non-System Partitions (Manual) | the benchmark gives no command |
| 1.2 | Ensure the Partition Size for Log Files is Large Enough (Manual) | the benchmark gives no command |
| 2.1 | Ensure the Appropriate Version for OceanBase Software Is Installed (Manual) | the benchmark gives no command |
| 2.2 | Use OceanBase Official Signed Installation Packages (Manual) | the benchmark gives no command |
| 3.1.1 | Backup Strategy in Place (Manual) | the benchmark gives no command |
| 3.1.2 | Enable Automatic Major Compaction before Backup (Manual) | the benchmark gives no command |
| 3.1.3 | Configure Alert Threshold for Unexpected Backup Events (Manual) | the benchmark gives no command |
| 3.1.4 | Point-in-Time Recovery (Manual) | the benchmark gives no command |
| 3.1.5 | Verify Backups are Good (Manual) | the benchmark gives no command |
| 3.2.1 | Limit Accepted Transport Layer Security (TLS) Versions (Manual) | the benchmark gives no command |
| 3.2.2 | Only Approved Servers can Access (Manual) | the benchmark gives no command |
| 3.2.3 | Limit Accepted TLS Versions (Automated) | the benchmark gives no command |
| 3.3 | Ensure Replication Traffic is Secured (Manual) | the benchmark gives no command |
| 4.1.1 | Ensure Passwords are Set for All OceanBase Accounts (Automated) | the benchmark gives no command |
| 4.1.2 | Disable creating accounts via the GRANT statement (Automated) | the benchmark gives no command |
| 4.1.3 | Ensure Password Complexity Policies are in Place (Automated) | the benchmark gives no command |
| 4.1.4 | Do Not Reuse Usernames (Manual) | the benchmark gives no command |
| 4.1.5 | Configure account locking after consecutive authentication failures (Manual) | the benchmark gives no command |
| 4.1.6 | Set 'default_password_lifetime' to Require a Yearly Password Change (Manual) | the benchmark gives no command |
| 4.1.7 | Ensure No Users Have Wildcard Hostnames (Automated) | the benchmark gives no command |
| 4.2.1 | Ensure 'CREATE USER' is Not Granted to Non- Administrative Users (Manual) | the benchmark gives no command |
| 4.2.2 | Ensure 'PROCESS' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 4.2.3 | Ensure 'SUPER' is Not Granted to Non-Administrative Users (Manual) | the benchmark gives no command |
| 4.3.1 | Use TDE for At-Rest Data Encryption (Manual) | the benchmark gives no command |
| 4.3.2 | Ensure AES Encryption Mode is Configured Correctly (Manual) | the benchmark gives no command |
| 4.4.1 | Ensure ALL Events are Audited (Manual) | the benchmark gives no command |
| 4.4.2 | Ensure Audit Filters Capture Connection Attempts (Manual) (Manual) | the benchmark gives no command |
| 5.1.1 | Ensure 'FAILED_LOGIN_ATTEMPTS' Is Less than or Equal to '5' (Manual) | the benchmark gives no command |
| 5.1.2 | Ensure 'PASSWORD_LOCK_TIME' Is Greater than or Equal to '1' (Manual) | the benchmark gives no command |
| 5.1.3 | Ensure 'PASSWORD_LIFE_TIME' Is LESS than or Equal to '365' (Manual) | the benchmark gives no command |
| 5.1.4 | Ensure 'PASSWORD_GRACE_TIME' Is LESS than or Equal to '5' (Manual) | the benchmark gives no command |
| 5.1.5 | Ensure 'PASSWORD_VERIFY_FUNCTION' Is Set for All Profiles (Manual) | the benchmark gives no command |
| 5.1.6 | Ensure Passwords are Set for All Accounts (Automated) | the benchmark gives no command |
| 5.2.1 | Public Role Privileges (Automated) | the benchmark gives no command |
| 5.2.2 | Minimum Privileges (Manual) | the benchmark gives no command |
| 5.2.3 | Only Allowed Client can Access to Cluster (Manual) | the benchmark gives no command |
| 5.3.1 | Use TDE for At-Rest Data Encryption (Manual) | the benchmark gives no command |
| 5.4.1 | Ensure 'AUDIT_TRAIL' is not set to NONE (Manual) | the benchmark gives no command |
| 5.4.2 | Ensure 'AUDIT_SYS_OPERATIONS' is set to TRUE (Manual) | the benchmark gives no command |
| 5.4.3 | Enable Audit Options According to Requirements (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
