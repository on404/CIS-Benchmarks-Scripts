# CIS PostgreSQL 9.5 Benchmark v1.1.0 (archived)

Working files for the CIS PostgreSQL 9.5 Benchmark v1.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_PostgreSQL_9.5_Benchmark_v1.1.0_ARCHIVE.xlsx` | All 68 recommendations with their audit and remediation details |
| `CIS_PostgreSQL_9.5_Benchmark_v1.1.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_postgresql_9_5_v1.sh` | Shell script: 0 ready to run, 20 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 68 |

## Requirements

- Run it on the computer where PostgreSQL 9.5 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_postgresql_9_5_v1.sh --show                 # list the settings and their commands
sudo ./l1_postgresql_9_5_v1.sh --apply           # run the ready settings
sudo ./l1_postgresql_9_5_v1.sh --apply --only ID # run one setting, also a review one
./l1_postgresql_9_5_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_postgresql_9_5_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (20)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure packages are obtained from authorized repositories (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.2 | Ensure Installation of Binary Packages (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; it removes software, so check that nothing needs it |
| 1.3 | Ensure Installation of Community Packages (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 1.4 | Ensure Service Runlevel Is Registered And Set Correctly (Scored) | part of it is file content or output, not a command |
| 1.5 | Ensure Data Cluster Initialized Successfully (Scored) | part of it is file content or output, not a command; it has a placeholder to fill in; it restarts the computer or removes data |
| 2.1 | Ensure the file permissions mask is correct (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 2.2 | Ensure the PostgreSQL pg_wheel group membership is correct (Scored) | part of it is file content or output, not a command |
| 3.1.3 | Ensure the logging collector is enabled (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 3.2 | Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it uses a value that you have to set first |
| 4.3 | Ensure excessive administrative privileges are revoked (Scored) | part of it is file content or output, not a command |
| 4.4 | Ensure excessive function privileges are revoked (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.7 | Ensure the set_user extension is installed (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 5.1 | Ensure login via "local" UNIX Domain Socket is configured correctly (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 5.2 | Ensure login via "host" TCP/IP Socket is configured correctly (Scored) | it also needs file content or a setting that is not a command |
| 6.7 | Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 6.8 | Ensure SSL is enabled and configured correctly (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 7.1 | Ensure SSL Certificates are Configured For Replication (Scored) | it uses example details, such as a company name or email, to replace with your own |
| 7.2 | Ensure a replication-only user is created and used for streaming replication (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 7.3 | Ensure base backups are configured and functional (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 8.3 | Ensure the backup and restore tool, 'pgBackRest', is installed and configured (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |

## Not in the scripts (48)

| Number | Recommendation | Why |
| --- | --- | --- |
| 3.1.2 | Ensure the log destinations are set correctly (Scored) | the benchmark gives no command |
| 3.1.4 | Ensure the log file destination directory is set correctly (Scored) | the benchmark gives no command |
| 3.1.5 | Ensure the filename pattern for log files is set correctly (Scored) | the benchmark gives no command |
| 3.1.6 | Ensure the log file permissions are set correctly (Scored) | the benchmark gives no command |
| 3.1.7 | Ensure 'log_truncate_on_rotation' is enabled (Scored) | the benchmark gives no command |
| 3.1.8 | Ensure the maximum log file lifetime is set correctly (Scored) | the benchmark gives no command |
| 3.1.9 | Ensure the maximum log file size is set correctly (Scored) | the benchmark gives no command |
| 3.1.10 | Ensure the correct syslog facility is selected (Scored) | the benchmark gives no command |
| 3.1.11 | Ensure the program name for PostgreSQL syslog messages is correct (Scored) | the benchmark gives no command |
| 3.1.12 | Ensure the correct messages are sent to the database client (Not Scored) | the benchmark gives no command |
| 3.1.13 | Ensure the correct messages are written to the server log (Not Scored) | the benchmark gives no command |
| 3.1.14 | Ensure the correct SQL statements generating errors are recorded (Not Scored) | the benchmark gives no command |
| 3.1.15 | Ensure 'log_min_duration_statement' is disabled (Scored) | the benchmark gives no command |
| 3.1.16 | Ensure 'debug_print_parse' is disabled (Scored) | the benchmark gives no command |
| 3.1.17 | Ensure 'debug_print_rewritten' is disabled (Scored) | the benchmark gives no command |
| 3.1.18 | Ensure 'debug_print_plan' is disabled (Scored) | the benchmark gives no command |
| 3.1.19 | Ensure 'debug_pretty_print' is enabled (Scored) | the benchmark gives no command |
| 3.1.20 | Ensure 'log_checkpoints' is enabled (Scored) | the benchmark gives no command |
| 3.1.21 | Ensure 'log_connections' is enabled (Scored) | the benchmark gives no command |
| 3.1.22 | Ensure 'log_disconnections' is enabled (Scored) | the benchmark gives no command |
| 3.1.23 | Ensure 'log_duration' is enabled (Scored) | the benchmark gives no command |
| 3.1.24 | Ensure 'log_error_verbosity' is set correctly (Not Scored) | the benchmark gives no command |
| 3.1.25 | Ensure 'log_hostname' is set correctly (Scored) | the benchmark gives no command |
| 3.1.26 | Ensure 'log_line_prefix' is set correctly (Not Scored) | the benchmark gives no command |
| 3.1.27 | Ensure 'log_lock_waits' is enabled (Scored) | the benchmark gives no command |
| 3.1.28 | Ensure 'log_statement' is set correctly (Scored) | the benchmark gives no command |
| 3.1.29 | Ensure all temporary files are logged (Scored) | the benchmark gives no command |
| 3.1.30 | Ensure 'log_timezone' is set correctly (Scored) | the benchmark gives no command |
| 3.1.31 | Ensure 'log_parser_stats' is disabled (Scored) | the benchmark gives no command |
| 3.1.32 | Ensure 'log_planner_stats' is disabled (Scored) | the benchmark gives no command |
| 3.1.33 | Ensure 'log_executor_stats' is disabled (Scored) | the benchmark gives no command |
| 3.1.34 | Ensure 'log_statement_stats' is disabled (Scored) | the benchmark gives no command |
| 4.1 | Ensure sudo is configured correctly (Scored) | the benchmark gives no command |
| 4.2 | Ensure valid public keys are installed (Scored) | the benchmark gives no command |
| 4.5 | Ensure excessive DML privileges are revoked (Scored) | the benchmark gives no command |
| 4.6 | Ensure Row Level Security (RLS) is configured correctly (Not Scored) | the benchmark gives no command |
| 6.1 | Ensure 'Attack Vectors' Runtime Parameters are Configured (Not Scored) | the benchmark gives no command |
| 6.2 | Ensure 'backend' runtime parameters are configured correctly (Scored) | the benchmark gives no command |
| 6.3 | Ensure 'Postmaster' Runtime Parameters are Configured (Not Scored) | the benchmark gives no command |
| 6.4 | Ensure 'SIGHUP' Runtime Parameters are Configured (Not Scored) | the benchmark gives no command |
| 6.5 | Ensure 'Superuser' Runtime Parameters are Configured (Not Scored) | the benchmark gives no command |
| 6.6 | Ensure 'User' Runtime Parameters are Configured (Not Scored) | the benchmark gives no command |
| 6.9 | Ensure the pgcrypto extension is installed and configured correctly (Not Scored) | the benchmark gives no command |
| 7.4 | Ensure WAL archiving is configured and functional (Scored) | the benchmark gives no command |
| 7.5 | Ensure streaming replication parameters are configured correctly (Not Scored) | the benchmark gives no command |
| 8.1 | Ensure PostgreSQL configuration files are outside the data cluster (Not Scored) | the benchmark gives no command |
| 8.2 | Ensure PostgreSQL subdirectory locations are outside the data cluster (Not Scored) | the benchmark gives no command |
| 8.4 | Ensure miscellaneous configuration settings are correct (Not Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
