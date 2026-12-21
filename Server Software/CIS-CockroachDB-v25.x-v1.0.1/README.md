# CIS CockroachDB v25.x Benchmark v1.0.1

Working files for the CIS CockroachDB v25.x Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_CockroachDB_v25.x_Benchmark_v1.0.1.xlsx` | All 31 recommendations with their audit and remediation details |
| `CIS_CockroachDB_v25.x_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `l1_cockroachdb_v25_x_v1.sh` | Shell script: 0 ready to run, 18 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 31 |

## Requirements

- Run it on the computer where CockroachDB v25.x is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_cockroachdb_v25_x_v1.sh --show                 # list the settings and their commands
sudo ./l1_cockroachdb_v25_x_v1.sh --apply           # run the ready settings
sudo ./l1_cockroachdb_v25_x_v1.sh --apply --only ID # run one setting, also a review one
./l1_cockroachdb_v25_x_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_cockroachdb_v25_x_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (18)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Obtain the binary from an official and trusted source and verify the SHA-256 sum after downloading. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.2 | Ensure CockroachDB systemd Service Files Are Enabled (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.3 | Ensure CockroachDB Cluster is Initialized Securely with TLS (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt |
| 1.4 | Do Not Use the --insecure Flag in Production Environments Under Any Circumstances (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.5 | Ensure All Cluster Nodes Are Running the Exact Same Version, Including the Patch Release Number (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.6 | Establish a Process for Rolling Upgrades to Apply Security Patches Without Downtime (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.7 | Ensure Encryption at Rest Keys Are Managed by an External KMS and Retrieved at Startup (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 2.2 | Ensure Each CockroachDB Node Runs as a Dedicated Process on a Separate Host (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 2.3 | Do Not Grant Sudo Privileges to the CockroachDB Process User (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 2.5 | Disable Linux Memory Swapping to Prevent Performance and Stability Issues (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 2.6 | Configure Transparent Huge Pages (THP) to madvise to Avoid Increased Memory Usage (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 2.7 | Set the File Descriptor Limit to at Least 15,000 to Accommodate Cluster Growth (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited |
| 3.1 | Ensure CockroachDB Logging Is Enabled and Logs Are Securely Stored (Manual) (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 3.2 | Ensure Log Rotation and Retention Settings Are Configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 6.1 | Ensure Certificate File Permissions and Validity (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 6.2 | Ensure local connections via UNIX domain sockets are configured correctly (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it uses an example user name |
| 6.3 | Ensure remote connections via TCP/IP sockets are configured correctly (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; a firewall change can cut off remote access |
| 6.5 | Ensure OCSP Certificate Revocation Checking Is Enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it uses example details, such as a company name or email, to replace with your own |

## Not in the scripts (13)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Ensure Network Time Protocol (NTP) Service Is Configured for Cluster Clock Synchronization (Manual) | the benchmark gives no command |
| 2.4 | Ensure Database Servers Are Isolated in a Separate Subnet with Restricted Ingress and Egress (Manual) | the benchmark gives no command |
| 3.3 | Ensure Connection Authentication Logging Is Enabled (Manual) | the benchmark gives no command |
| 3.4 | Ensure Database Monitoring and Alerting Are in Place (Manual) | the benchmark gives no command |
| 4.1 | Restrict Access Using Host-Based Authentication (Manual) | the benchmark gives no command |
| 4.2 | Restrict and Secure Password Authentication (Manual) | the benchmark gives no command |
| 4.3 | Secure the root User and Administrative Roles (Manual) | the benchmark gives no command |
| 4.4 | Centralize and Standardize User Management (Manual) | the benchmark gives no command |
| 5.1 | Ensure Backups Are Encrypted Using an External Method (Manual) | the benchmark gives no command |
| 5.2 | Periodically Test Backup Recovery Procedures (Manual) | the benchmark gives no command |
| 5.3 | Control Key Data Usage for Multi-Region Clusters with Data Localization Restrictions (Manual) | the benchmark gives no command |
| 6.4 | Ensure Security Audit Logging Is Enabled (Manual) | the benchmark gives no command |
| 6.6 | Ensure SQL Session Idle Timeouts Are Configured for SQL Roles (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
