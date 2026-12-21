# CIS PostgreSQL 17 Benchmark v1.1.0

Working files for the CIS PostgreSQL 17 Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_PostgreSQL_17_Benchmark_v1.1.0.xlsx` | All 72 recommendations with their audit and remediation details |
| `CIS_PostgreSQL_17_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `l1_postgresql_17_v1.sh` | Shell script: 0 ready to run, 23 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 72 |

## Requirements

- Run it on the computer where PostgreSQL 17 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_postgresql_17_v1.sh --show                 # list the settings and their commands
sudo ./l1_postgresql_17_v1.sh --apply           # run the ready settings
sudo ./l1_postgresql_17_v1.sh --apply --only ID # run one setting, also a review one
./l1_postgresql_17_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_postgresql_17_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (23)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure packages are obtained from authorized repositories (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes software, so check that nothing needs it |
| 1.2 | Ensure only required packages are installed (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes software, so check that nothing needs it |
| 1.3 | Ensure systemd Service Files Are Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it turns off the graphical desktop |
| 1.4 | Ensure Data Cluster Initialized Successfully (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it restarts the computer or removes data |
| 1.5 | Ensure the Latest Security Patches are Applied (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 2.1 | Ensure the file permissions mask is correct (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 2.2 | Ensure extension directory has appropriate ownership and permissions (Automated) | it uses a value that you have to set first |
| 2.3 | Disable PostgreSQL Command History (Automated) | it also needs file content or a setting that is not a command |
| 3.1.3 | Ensure the logging collector is enabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.2 | Ensure the PostgreSQL Audit Extension (pgAudit) is enabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first |
| 4.2 | Ensure sudo is configured correctly (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 4.3 | Ensure excessive administrative privileges are revoked (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 4.5 | Ensure excessive function privileges are revoked (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.8 | Ensure the set_user extension is installed (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.1 | Do Not Specify Passwords in the Command Line (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.3 | Ensure login via "local" UNIX Domain Socket is configured correctly (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 5.4 | Ensure login via "host" TCP/IP Socket is configured correctly (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 5.6 | Ensure password complexity is configured (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it uses a value that you have to set first |
| 6.7 | Ensure FIPS 140-2 OpenSSL Cryptography Is Used (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working |
| 6.8 | Ensure TLS is enabled and configured correctly (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it uses example details, such as a company name or email, to replace with your own; it uses a value that you have to set first |
| 7.1 | Ensure a replication-only user is created and used for streaming replication (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 7.3 | Ensure base backups are configured and functional (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 8.2 | Ensure the backup and restore tool, 'pgBackRest', is installed and configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |

## Not in the scripts (49)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.6 | Verify that 'PGPASSWORD' is not set in Users' Profiles (Automated) | the benchmark gives no command |
| 1.7 | Verify that the 'PGPASSWORD' Environment Variable is not in use (Automated) | the benchmark gives no command |
| 2.4 | Ensure Passwords are not stored in the service file (Manual) | the benchmark gives no command |
| 3.1.2 | Ensure the log destinations are set correctly (Automated) | the benchmark gives no command |
| 3.1.4 | Ensure the log file destination directory is set correctly (Automated) | the benchmark gives no command |
| 3.1.5 | Ensure the filename pattern for log files is set correctly (Automated) | the benchmark gives no command |
| 3.1.6 | Ensure the log file permissions are set correctly (Automated) | the benchmark gives no command |
| 3.1.7 | Ensure 'log_truncate_on_rotation' is enabled (Automated) | the benchmark gives no command |
| 3.1.8 | Ensure the maximum log file lifetime is set correctly (Automated) | the benchmark gives no command |
| 3.1.9 | Ensure the maximum log file size is set correctly (Automated) | the benchmark gives no command |
| 3.1.10 | Ensure the correct Syslog facility is selected (Manual) | the benchmark gives no command |
| 3.1.11 | Ensure Syslog messages are not suppressed (Automated) | the benchmark gives no command |
| 3.1.12 | Ensure Syslog messages are not lost due to size (Automated) | the benchmark gives no command |
| 3.1.13 | Ensure the program name for PostgreSQL Syslog messages is correct (Automated) | the benchmark gives no command |
| 3.1.14 | Ensure the correct messages are written to the server log (Automated) | the benchmark gives no command |
| 3.1.15 | Ensure the correct SQL statements generating errors are recorded (Automated) | the benchmark gives no command |
| 3.1.16 | Ensure 'debug_print_parse' is disabled (Automated) | the benchmark gives no command |
| 3.1.17 | Ensure 'debug_print_rewritten' is disabled (Automated) | the benchmark gives no command |
| 3.1.18 | Ensure 'debug_print_plan' is disabled (Automated) | the benchmark gives no command |
| 3.1.19 | Ensure 'debug_pretty_print' is enabled (Automated) | the benchmark gives no command |
| 3.1.20 | Ensure 'log_connections' is enabled (Automated) | the benchmark gives no command |
| 3.1.21 | Ensure 'log_disconnections' is enabled (Automated) | the benchmark gives no command |
| 3.1.22 | Ensure 'log_error_verbosity' is set correctly (Automated) | the benchmark gives no command |
| 3.1.23 | Ensure 'log_hostname' is set correctly (Automated) | the benchmark gives no command |
| 3.1.24 | Ensure 'log_line_prefix' is set correctly (Automated) | the benchmark gives no command |
| 3.1.25 | Ensure 'log_statement' is set correctly (Automated) | the benchmark gives no command |
| 3.1.26 | Ensure 'log_timezone' is set correctly (Automated) | the benchmark gives no command |
| 4.1 | Ensure Interactive Login is Disabled (Manual) | the benchmark gives no command |
| 4.4 | Lock Out Accounts if Not Currently in Use (Manual) | the benchmark gives no command |
| 4.6 | Ensure excessive DML privileges are revoked (Manual) | the benchmark gives no command |
| 4.7 | Ensure Row Level Security (RLS) is configured correctly (Manual) | the benchmark gives no command |
| 4.9 | Make use of predefined roles (Manual) | the benchmark gives no command |
| 4.10 | Ensure all accounts that can log in have passwords (Manual) | the benchmark gives no command |
| 5.2 | Ensure PostgreSQL is Bound to an IP Address (Manual) | the benchmark gives no command |
| 5.5 | Ensure per-account connection limits are used (Automated) | the benchmark gives no command |
| 6.1 | Understanding attack vectors and runtime parameters (Manual) | the benchmark gives no command |
| 6.2 | Ensure 'backend' runtime parameters are configured correctly (Automated) | the benchmark gives no command |
| 6.3 | Ensure 'Postmaster' Runtime Parameters are Configured (Manual) | the benchmark gives no command |
| 6.4 | Ensure 'SIGHUP' Runtime Parameters are Configured (Manual) | the benchmark gives no command |
| 6.5 | Ensure 'Superuser' Runtime Parameters are Configured (Manual) | the benchmark gives no command |
| 6.6 | Ensure 'User' Runtime Parameters are Configured (Manual) | the benchmark gives no command |
| 6.9 | Ensure the TLSv1.0 and TLSv1.1 Protocols are Disabled (Automated) | the benchmark gives no command |
| 6.10 | Ensure Weak SSL/TLS Ciphers Are Disabled (Automated) | the benchmark gives no command |
| 6.11 | Ensure the pgcrypto extension is installed and configured correctly (Manual) | the benchmark gives no command |
| 7.2 | Ensure logging of replication commands is configured (Manual) | the benchmark gives no command |
| 7.4 | Ensure WAL archiving is configured and functional (Automated) | the benchmark gives no command |
| 7.5 | Ensure streaming replication parameters are configured correctly (Manual) | the benchmark gives no command |
| 8.1 | Ensure PostgreSQL subdirectory locations are outside the data cluster (Manual) | the benchmark gives no command |
| 8.3 | Ensure miscellaneous configuration settings are correct (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
