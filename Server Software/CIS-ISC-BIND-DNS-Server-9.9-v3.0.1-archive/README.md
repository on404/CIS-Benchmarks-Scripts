# CIS ISC BIND DNS Server 9.9 Benchmark v3.0.1 (archived)

Working files for the CIS ISC BIND DNS Server 9.9 Benchmark v3.0.1 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_ISC_BIND_DNS_Server_9.9_Benchmark_v3.0.1_ARCHIVE.xlsx` | All 35 recommendations with their audit and remediation details |
| `CIS_ISC_BIND_DNS_Server_9.9_Benchmark_v3.0.1_ARCHIVE.json` | The same recommendations as JSON |
| `all_isc_bind_dns_server_9_9_v3.sh` | Shell script: 1 ready to run, 11 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| Authoritative Name Server | 4 |
| Authoritative Name Server Caching Only Name Server | 28 |
| Caching Only Name Server | 3 |

## Requirements

- Run it on the computer where ISC BIND DNS Server 9.9 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./all_isc_bind_dns_server_9_9_v3.sh --show                 # list the settings and their commands
sudo ./all_isc_bind_dns_server_9_9_v3.sh --apply           # run the ready settings
sudo ./all_isc_bind_dns_server_9_9_v3.sh --apply --only ID # run one setting, also a review one
./all_isc_bind_dns_server_9_9_v3.sh --check                 # audit: what passes and fails, nothing changed
sudo ./all_isc_bind_dns_server_9_9_v3.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (11)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | Do Not Install a Multi-Use System (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.5 | Installing ISC BIND 9 (Scored) | part of it is file content or output, not a command |
| 2.4 | Set root Ownership of BIND Directories (Scored) | it uses a value that you have to set first |
| 2.5 | Set root Ownership of BIND Configuration Files (Scored) | the next step depends on what the command shows; it uses a value that you have to set first |
| 2.6 | Set Group named or root for BIND Directories and Files (Scored) | it uses a value that you have to set first |
| 2.8 | Set Group and Other Permissions Read-Only for All BIND Files (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; the next step depends on what the command shows; it uses a value that you have to set first |
| 2.9 | Isolate BIND with chroot'ed Subdirectory (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.1 | Use TSIG Keys 256 Bits in Length (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 4.2 | Include Cryptographic Key Files (Scored) | part of it is file content or output, not a command |
| 4.3 | Use Unique Keys for Each Pair of Hosts (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 4.4 | Restrict Access to All Key Files (Scored) | it also needs file content or a setting that is not a command; the next step depends on what the command shows; it uses a value that you have to set first |

## Not in the scripts (23)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Use a Split-Horizon Architecture (Not Scored) | the benchmark gives no command |
| 1.3 | Dedicated Name Server Role (Scored) | the benchmark gives no command |
| 1.4 | Use Secure Upstream Caching DNS Servers (Not Scored) | the benchmark gives no command |
| 2.1 | Run BIND as a non-root User (Scored) | the benchmark gives no command |
| 2.3 | Lock the BIND User Account (Scored) | the benchmark gives no command |
| 2.7 | Set Group and Other Permissions Read-Only for BIND Non-Runtime Directories (Scored) | the benchmark gives no command |
| 3.1 | Ignore Erroneous or Unwanted Queries (Scored) | the benchmark gives no command |
| 3.2 | Restrict Recursive Queries (Scored) | the benchmark gives no command |
| 3.3 | Restrict Query Origins (Not Scored) | the benchmark gives no command |
| 3.4 | Restrict Queries of the Cache (Scored) | the benchmark gives no command |
| 4.5 | Protect TSIG Key Files During Deployment (Not Scored) | the benchmark gives no command |
| 5.1 | Securely Authenticate Zone Transfers (Scored) | the benchmark gives no command |
| 5.2 | Securely Authenticate Dynamic Updates (Scored) | the benchmark gives no command |
| 5.3 | Securely Authenticate Update Forwarding (Scored) | the benchmark gives no command |
| 6.1 | Hide BIND Version String (Scored) | the benchmark gives no command |
| 6.2 | Hide Nameserver ID (Scored) | the benchmark gives no command |
| 7.1 | Do Not Define a Static Source Port (Scored) | the benchmark gives no command |
| 7.2 | Enable DNSSEC Validation (Scored) | the benchmark gives no command |
| 7.3 | Disable the dnssec-accept-expired Option (Scored) | the benchmark gives no command |
| 8.1 | Apply Applicable Updates (Scored) | the benchmark gives no command |
| 8.2 | Configure a Logging File Channel (Scored) | the benchmark gives no command |
| 8.3 | Configure a Logging Syslog Channel (Scored) | the benchmark gives no command |
| 8.4 | Disable the HTTP Statistics Server (Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
