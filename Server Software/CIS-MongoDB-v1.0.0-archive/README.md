# CIS MongoDB Benchmark v1.0.0 (archived)

Working files for the CIS MongoDB Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_MongoDB_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 26 recommendations with their audit and remediation details |
| `CIS_MongoDB_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_mongodb_v1.sh` | Shell script: 2 ready to run, 0 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 15 |
| L2 | 11 |

## Requirements

- Run it on the computer where MongoDB is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_mongodb_v1.sh --show                 # list the settings and their commands
sudo ./l1_mongodb_v1.sh --apply           # run the ready settings
sudo ./l1_mongodb_v1.sh --apply --only ID # run one setting, also a review one
./l1_mongodb_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_mongodb_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Not in the scripts (24)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure the appropriate MongoDB software version/patches are installed (Scored) | the benchmark gives no command |
| 2.1 | Ensure that authentication is enabled for MongoDB databases (Scored) | the benchmark gives no command |
| 2.2 | Ensure that MongoDB does not bypass authentication via the localhost exception (Scored) | the benchmark gives no command |
| 2.3 | Ensure authentication is enabled in the sharded cluster (Scored) | the benchmark gives no command |
| 2.4 | Ensure an industry standard authentication mechanism is used (Scored) | the benchmark gives no command |
| 3.1 | Ensure that role-based access control is enabled and configured appropriately (Scored) | the benchmark gives no command |
| 3.2 | Ensure that MongoDB only listens for network connections on authorized interfaces (Scored) | the benchmark gives no command |
| 3.3 | Ensure that MongoDB is run using a non-privileged, dedicated service account (Scored) | the benchmark gives no command |
| 3.4 | Ensure that each role for each MongoDB database is needed and grants only the necessary privileges (Scored) | the benchmark gives no command |
| 3.5 | Review User-Defined Roles (Scored) | the benchmark gives no command |
| 3.6 | Review Superuser/Admin Roles (Scored) | the benchmark gives no command |
| 4.1 | Ensure TLS or SSL protects all network communications (Scored) | the benchmark gives no command |
| 4.2 | Ensure Federal Information Processing Standard (FIPS) is enabled (Scored) | the benchmark gives no command |
| 5.1 | Ensure that system activity is audited (Scored) | the benchmark gives no command |
| 5.2 | Ensure that audit filters are configured properly (Scored) | the benchmark gives no command |
| 5.3 | Ensure that logging captures as much information as possible (Not Scored) | the benchmark gives no command |
| 5.4 | Ensure that new entries are appended to the end of the log file (Not Scored) | the benchmark gives no command |
| 6.1 | Ensure that the HTTP status interface is disabled (Scored) | the benchmark gives no command |
| 6.2 | Ensure that MongoDB uses a non-default port (Scored) | the benchmark gives no command |
| 6.3 | Ensure that operating system resource limits are set for MongoDB (Not Scored) | the benchmark gives no command |
| 6.4 | Ensure that server-side scripting is disabled if not needed (Not Scored) | the benchmark gives no command |
| 6.5 | Ensure that the HTTP interface is disabled (Not Scored) | the benchmark gives no command |
| 6.6 | Ensure that JSONP access via an HTTP interface is disabled (Not Scored) | the benchmark gives no command |
| 6.7 | Ensure that the REST API is disabled (Not Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
