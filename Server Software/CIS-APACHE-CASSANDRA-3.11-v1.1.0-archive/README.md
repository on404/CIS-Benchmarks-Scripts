# CIS APACHE CASSANDRA 3.11 Benchmark v1.1.0 (archived)

Working files for the CIS APACHE CASSANDRA 3.11 Benchmark v1.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_APACHE_CASSANDRA_3.11_Benchmark_v1.1.0_ARCHIVE.xlsx` | All 19 recommendations with their audit and remediation details |
| `CIS_APACHE_CASSANDRA_3.11_Benchmark_v1.1.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_apache_cassandra_3_11_v1.sh` | Shell script: 0 ready to run, 3 to review first |
| `l2_apache_cassandra_3_11_v1.sh` | Shell script: 0 ready to run, 3 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 Cassandra , L2 Cassandra , L1 Cassandra on Linux , L2 Cassandra on Linux | 6 |
| L1 Cassandra on Linux , L2 Cassandra on Linux | 13 |

## Requirements

- Run it on the computer where APACHE CASSANDRA 3.11 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_apache_cassandra_3_11_v1.sh --show                 # list the settings and their commands
sudo ./l1_apache_cassandra_3_11_v1.sh --apply           # run the ready settings
sudo ./l1_apache_cassandra_3_11_v1.sh --apply --only ID # run one setting, also a review one
./l1_apache_cassandra_3_11_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_apache_cassandra_3_11_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (3)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure a separate user and group exist for Cassandra (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it uses an example user name |
| 1.5 | Ensure the Cassandra service is run as a non-root user (Automated) | it has alternatives or conditions |
| 4.2 | Ensure that auditing is enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |

## Not in the scripts (16)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | Ensure the latest version of Java is installed (Automated) | the benchmark gives no command |
| 1.3 | Ensure the latest version of Python is installed (Automated) | the benchmark gives no command |
| 1.4 | Ensure latest version of Cassandra is installed (Automated) | the benchmark gives no command |
| 1.6 | Ensure clocks are synchronized on all nodes (Manual) | the benchmark gives no command |
| 2.1 | Ensure that authentication is enabled for Cassandra databases (Automated) | the benchmark gives no command |
| 2.2 | Ensure that authorization is enabled for Cassandra databases (Automated) | the benchmark gives no command |
| 3.1 | Ensure the cassandra and superuser roles are separate (Automated) | the benchmark gives no command |
| 3.2 | Ensure that the default password changed for the cassandra role (Automated) | the benchmark gives no command |
| 3.3 | Ensure there are no unnecessary roles or excessive privileges (Manual) | the benchmark gives no command |
| 3.4 | Ensure that Cassandra is run using a non-privileged, dedicated service account (Automated) | the benchmark gives no command |
| 3.5 | Ensure that Cassandra only listens for network connections on authorized interfaces (Manual) | the benchmark gives no command |
| 3.6 | Review User-Defined Roles (Manual) | the benchmark gives no command |
| 3.7 | Review Superuser/Admin Roles (Manual) | the benchmark gives no command |
| 4.1 | Ensure that logging is enabled. (Automated) | the benchmark gives no command |
| 5.1 | Inter-node Encryption (Automated) | the benchmark gives no command |
| 5.2 | Client Encryption (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
