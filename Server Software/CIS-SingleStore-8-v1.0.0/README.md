# CIS SingleStore 8 Benchmark v1.0.0

Working files for the CIS SingleStore 8 Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_SingleStore_8_Benchmark_v1.0.0.xlsx` | All 33 recommendations with their audit and remediation details |
| `CIS_SingleStore_8_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_singlestore_8_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 14 |
| L2 | 19 |

## Requirements

- Run it on the computer where SingleStore 8 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_singlestore_8_v1.sh --show                 # list the settings and their commands
sudo ./l1_singlestore_8_v1.sh --apply           # run the ready settings
sudo ./l1_singlestore_8_v1.sh --apply --only ID # run one setting, also a review one
./l1_singlestore_8_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_singlestore_8_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (2)

| Number | Recommendation | Why |
| --- | --- | --- |
| 7.1 | Ensure appropriate key file permissions are set (Manual) | CIS marks it as Manual |
| 7.2 | Ensure appropriate data dir permissions are set. (Manual) | CIS marks it as Manual |

## Not in the scripts (31)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Perform a binary signature check on the SingleStore packages (Manual) | the benchmark gives no command |
| 1.2 | Ensure the appropriate SingleStore software version/patches are installed (Manual) | the benchmark gives no command |
| 2.1 | Configure secure root password (Automated) | the benchmark gives no command |
| 2.2 | Configure user authentication (Automated) | the benchmark gives no command |
| 2.3 | Generate TLS Certificates for SingleStore node authentication (Automated) | the benchmark gives no command |
| 2.4 | Configure secure client and intra-cluster connections (Automated) (Automated) | the benchmark gives no command |
| 2.5 | Enable Wire Encryption and Kerberos on HDFS Pipelines (Manual) | the benchmark gives no command |
| 3.1 | Ensure least privilege for database accounts (Manual) | the benchmark gives no command |
| 3.2 | Ensure that role-based access control is enabled and configured appropriately (Manual) | the benchmark gives no command |
| 3.3 | Ensure that SingleStore is run using a non-privileged, dedicated service account (Manual) | the benchmark gives no command |
| 3.4 | Ensure that each role for each SingleStore database is needed and grants only the necessary privileges (Manual) | the benchmark gives no command |
| 3.5 | Review Superuser/Admin Roles (Manual) | the benchmark gives no command |
| 3.6 | Delete Unnecessary Default Users (Manual) | the benchmark gives no command |
| 3.7 | Synchronize Permissions Across Your Cluster (Manual) | the benchmark gives no command |
| 3.8 | Implement Row-Level Security (RLS) (Manual) | the benchmark gives no command |
| 4.1 | Ensure legacy TLS protocols are disabled (Automated) | the benchmark gives no command |
| 4.2 | Ensure Encryption of Data in Transit TLS (Transport Encryption) (Automated) | the benchmark gives no command |
| 4.3 | Ensure Federal Information Processing Standard (FIPS) is enabled (Automated) | the benchmark gives no command |
| 4.4 | Ensure Encryption of Data at Rest (Manual) | the benchmark gives no command |
| 4.5 | Configure Encryption Mode (Automated) | the benchmark gives no command |
| 5.1 | Ensure that system activity is audited (Automated) | the benchmark gives no command |
| 5.2 | Ensure that audit filters are configured properly (Manual) | the benchmark gives no command |
| 5.3 | Ensure that log entries are preserved (Automated) | the benchmark gives no command |
| 6.1 | Ensure that SingleStore uses a non-default port (Automated) | the benchmark gives no command |
| 6.2 | Ensure that operating system resource limits are set for SingleStore (Manual) | the benchmark gives no command |
| 6.3 | Configure Host-Based Security (Manual) | the benchmark gives no command |
| 6.4 | Disable the Data API (Automated) | the benchmark gives no command |
| 6.5 | Disable Code Engine (Automated) | the benchmark gives no command |
| 6.6 | Configure Dedicated Admin Connections (Automated) | the benchmark gives no command |
| 6.7 | Configure hiding license-related variables (Automated) | the benchmark gives no command |
| 7.3 | Ensure appropriate FILE READ and FILE WRITE privileges for users. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
