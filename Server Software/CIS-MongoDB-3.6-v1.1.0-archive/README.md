# CIS MongoDB 3.6 Benchmark v1.1.0 (archived)

Working files for the CIS MongoDB 3.6 Benchmark v1.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_MongoDB_3.6_Benchmark_v1.1.0_ARCHIVE.xlsx` | All 22 recommendations with their audit and remediation details |
| `CIS_MongoDB_3.6_Benchmark_v1.1.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_mongodb_3_6_v1.sh` | Shell script: 0 ready to run, 4 to review first |
| `l2_mongodb_3_6_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 15 |
| L2 | 7 |

## Requirements

- Run it on the computer where MongoDB 3.6 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_mongodb_3_6_v1.sh --show                 # list the settings and their commands
sudo ./l1_mongodb_3_6_v1.sh --apply           # run the ready settings
sudo ./l1_mongodb_3_6_v1.sh --apply --only ID # run one setting, also a review one
./l1_mongodb_3_6_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_mongodb_3_6_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (5)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Ensure Authentication is configured (Automated) | it also needs file content or a setting that is not a command |
| 2.3 | Ensure authentication is enabled in the sharded cluster (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 3.3 | Ensure that MongoDB is run using a Least Privileges, dedicated service account (Manual) | CIS marks it as Manual; it uses an example user name |
| 7.1 | Ensure authentication file permissions are set correctly (Manual) | CIS marks it as Manual |
| 7.2 | Ensure that database file permissions are set correctly (Manual) | CIS marks it as Manual |

## Not in the scripts (17)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure the appropriate MongoDB software version/patches are installed (Manual) | the benchmark gives no command |
| 2.2 | Ensure that MongoDB does not bypass authentication via the localhost exception (Automated) | the benchmark gives no command |
| 3.1 | Ensure that Role-based access control (RBAC) is enabled and configured (Manual) | the benchmark gives no command |
| 3.2 | Ensure that MongoDB only listens for network connections on authorized interfaces (Automated) | the benchmark gives no command |
| 3.4 | Ensure that each role for each MongoDB database is needed and grants only the necessary privileges (Manual) | the benchmark gives no command |
| 3.5 | Review User-Defined Roles (Manual) | the benchmark gives no command |
| 3.6 | Review Superuser/Admin Roles (Manual) | the benchmark gives no command |
| 4.1 | Ensure Encryption of Data in Transit TLS/SSL (Transport Encryption) (Automated) | the benchmark gives no command |
| 4.2 | Ensure Federal Information Processing Standard (FIPS) is enabled (Automated) | the benchmark gives no command |
| 4.3 | Ensure Encryption of Data at Rest (Manual) | the benchmark gives no command |
| 5.1 | Ensure that system activity is audited (Automated) | the benchmark gives no command |
| 5.2 | Ensure that audit filters are configured properly (Automated) | the benchmark gives no command |
| 5.3 | Ensure that logging captures as much information as possible (Automated) | the benchmark gives no command |
| 5.4 | Ensure that new entries are appended to the end of the log file (Automated) | the benchmark gives no command |
| 6.1 | Ensure that MongoDB uses a non-default port (Automated) | the benchmark gives no command |
| 6.2 | Ensure that operating system resource limits are set for MongoDB (Manual) | the benchmark gives no command |
| 6.3 | Ensure that server-side scripting is disabled if not needed (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
