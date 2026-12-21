# CIS YugabyteDB Benchmark v2.0.1

Working files for the CIS YugabyteDB Benchmark v2.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_YugabyteDB_Benchmark_v2.0.1.xlsx` | All 54 recommendations with their audit and remediation details |
| `CIS_YugabyteDB_Benchmark_v2.0.1.json` | The same recommendations as JSON |
| `l1_yugabytedb_v2.sh` | Shell script: 0 ready to run, 8 to review first |
| `l2_yugabytedb_v2.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 44 |
| L2 | 10 |

## Requirements

- Run it on the computer where YugabyteDB is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_yugabytedb_v2.sh --show                 # list the settings and their commands
sudo ./l1_yugabytedb_v2.sh --apply           # run the ready settings
sudo ./l1_yugabytedb_v2.sh --apply --only ID # run one setting, also a review one
./l1_yugabytedb_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_yugabytedb_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (10)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure packages are obtained from authorized repositories (Manual) | CIS marks it as Manual; a long script had wrapped lines |
| 1.2 | Ensure systemd Service Files Are Enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it turns off the graphical desktop |
| 1.4 | Ensure a separate user and group exist for YugabyteDB (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it uses an example user name |
| 1.6 | Ensure the YugabyteDB service is run as a non-root user (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.1 | Ensure the file permissions mask is correct (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 4.1 | Ensure sudo is configured correctly (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 4.2 | Ensure excessive administrative privileges are revoked (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 4.3 | Ensure excessive function privileges are revoked (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1 | Ensure login via "local" UNIX Domain Socket is configured correctly (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 6.2 | Ensure login via "host" TCP/IP Socket is configured correctly (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |

## Not in the scripts (44)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.3 | Ensure Data Cluster Initialized Successfully (Automated) | the benchmark gives no command |
| 1.5 | Ensure latest version of YugabyteDB is installed (Automated) | the benchmark gives no command |
| 1.7 | Ensure clocks are synchronized on all nodes (Manual) | the benchmark gives no command |
| 3.1.1 | Ensure the log destinations are set correctly (Automated) | the benchmark gives no command |
| 3.1.2 | Ensure the filename pattern for log files is set correctly (Automated) | the benchmark gives no command |
| 3.1.3 | Ensure the log file permissions are set correctly (Automated) | the benchmark gives no command |
| 3.1.4 | Ensure 'log_truncate_on_rotation' is enabled (Automated) | the benchmark gives no command |
| 3.1.5 | Ensure the maximum log file lifetime is set correctly (Automated) | the benchmark gives no command |
| 3.1.6 | Ensure the maximum log file size is set correctly (Automated) | the benchmark gives no command |
| 3.1.7 | Ensure the correct syslog facility is selected (Manual) | the benchmark gives no command |
| 3.1.8 | Ensure syslog messages are not suppressed (Manual) | the benchmark gives no command |
| 3.1.9 | Ensure syslog messages are not lost due to size (Manual) | the benchmark gives no command |
| 3.1.10 | Ensure the program name for YugabyteDB syslog messages is correct (Automated) | the benchmark gives no command |
| 3.1.11 | Ensure the correct messages are written to the server log (Automated) | the benchmark gives no command |
| 3.1.12 | Ensure the correct YSQL statements generating errors are recorded (Automated) | the benchmark gives no command |
| 3.1.13 | Ensure 'debug_print_parse' is disabled (Automated) | the benchmark gives no command |
| 3.1.14 | Ensure 'debug_print_rewritten' is disabled (Automated) | the benchmark gives no command |
| 3.1.15 | Ensure 'debug_print_plan' is disabled (Automated) | the benchmark gives no command |
| 3.1.16 | Ensure 'debug_pretty_print' is enabled (Automated) | the benchmark gives no command |
| 3.1.17 | Ensure 'log_connections' is enabled (Automated) | the benchmark gives no command |
| 3.1.18 | Ensure 'log_disconnections' is enabled (Automated) | the benchmark gives no command |
| 3.1.19 | Ensure 'log_error_verbosity' is set correctly (Automated) | the benchmark gives no command |
| 3.1.20 | Ensure 'log_hostname' is set correctly (Automated) | the benchmark gives no command |
| 3.1.21 | Ensure 'log_line_prefix' is set correctly (Automated) | the benchmark gives no command |
| 3.1.22 | Ensure 'log_statement' is set correctly (Automated) | the benchmark gives no command |
| 3.1.23 | Ensure 'log_timezone' is set correctly (Automated) | the benchmark gives no command |
| 3.2 | Ensure the YugabyteDB Audit Extension (pgAudit) is enabled (Automated) | the benchmark gives no command |
| 3.3 | Ensure that auditing is enabled for YCQL (Manual) | the benchmark gives no command |
| 4.4 | Ensure excessive DML privileges are revoked (Manual) | the benchmark gives no command |
| 4.5 | Ensure Row Level Security (RLS) is configured correctly (Manual) | the benchmark gives no command |
| 5.1 | Ensure that authentication is enabled for YCQL interface of the YugabyteDB (Automated) | the benchmark gives no command |
| 5.2 | Ensure that the default password changed for the cassandra role (Manual) | the benchmark gives no command |
| 5.3 | Ensure the cassandra and superuser roles are separate (Manual) | the benchmark gives no command |
| 5.4 | Ensure there are no unnecessary roles or excessive privileges (Manual) | the benchmark gives no command |
| 5.5 | Ensure that YCQL only listens for network connections on authorized interfaces (Manual) | the benchmark gives no command |
| 5.6 | Ensure ysql_enable_auth is set to true (Automated) | the benchmark gives no command |
| 5.7 | Ensure the default password is changed for the yugabyte superuser (Manual) | the benchmark gives no command |
| 5.8 | Ensure HBA configuration prohibits weak authentication methods (Manual) | the benchmark gives no command |
| 5.9 | Ensure password_encryption is set to scram-sha-256 (Automated) | the benchmark gives no command |
| 7.1 | Ensure security-relevant runtime GFlags are configured correctly (Manual) | the benchmark gives no command |
| 7.2 | Ensure TLS is enabled and configured correctly: server to server (Automated) | the benchmark gives no command |
| 7.3 | Ensure TLS is enabled and configured correctly: client to server (Automated) | the benchmark gives no command |
| 7.4 | Ensure the pgcrypto extension is installed and configured correctly (Manual) | the benchmark gives no command |
| 8.1 | Ensure base backups are configured and functional (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
