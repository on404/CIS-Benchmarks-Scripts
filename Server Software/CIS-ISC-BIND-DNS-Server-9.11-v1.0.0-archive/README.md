# CIS ISC BIND DNS Server 9.11 Benchmark v1.0.0 (archived)

Working files for the CIS ISC BIND DNS Server 9.11 Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_ISC_BIND_DNS_Server_9.11_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 50 recommendations with their audit and remediation details |
| `CIS_ISC_BIND_DNS_Server_9.11_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_isc_bind_dns_server_9_11_v1.sh` | Shell script: 1 ready to run, 11 to review first |
| `l2_isc_bind_dns_server_9_11_v1.sh` | Shell script: 3 ready to run, 10 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 33 |
| L2 | 17 |

## Requirements

- Run it on the computer where ISC BIND DNS Server 9.11 is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_isc_bind_dns_server_9_11_v1.sh --show                 # list the settings and their commands
sudo ./l1_isc_bind_dns_server_9_11_v1.sh --apply           # run the ready settings
sudo ./l1_isc_bind_dns_server_9_11_v1.sh --apply --only ID # run one setting, also a review one
./l1_isc_bind_dns_server_9_11_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_isc_bind_dns_server_9_11_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (21)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | Do Not Install a Multi-Use System (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes software, so check that nothing needs it |
| 1.5 | Installing ISC BIND 9 (Automated) | part of it is file content or output, not a command |
| 2.3 | Lock the BIND User Account (Automated) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 2.4 | Set root Ownership of BIND Directories (Automated) | it uses a value that you have to set first |
| 2.5 | Set root Ownership of BIND Configuration Files (Automated) | it also needs file content or a setting that is not a command; the next step depends on what the command shows; it uses a value that you have to set first |
| 2.6 | Set Group named or root for BIND Directories and Files (Automated) | it uses a value that you have to set first |
| 2.8 | Set Other Permissions Read-Only for All BIND Directories and Files (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; the next step depends on what the command shows; it uses a value that you have to set first |
| 2.9 | Isolate BIND with chroot'ed Subdirectory (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.1 | Use TSIG Keys 256 Bits in Length (Automated) | part of it is file content or output, not a command; it uses example details, such as a company name or email, to replace with your own |
| 4.2 | Include Cryptographic Key Files (Automated) | part of it is file content or output, not a command |
| 4.3 | Use Unique Keys for Each Pair of Hosts (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 4.4 | Restrict Access to All Key Files (Automated) | it also needs file content or a setting that is not a command; the next step depends on what the command shows; it uses a value that you have to set first |
| 8.2 | Ensure Signing Keys are Generated with a Secure Algorithm (Automated) | it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own |
| 8.3 | Ensure Any Signing Keys using RSA Have a Length of 2048 or Greater (Automated) | it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own |
| 8.4 | Restrict Access to Zone and Key Signing Keys (Automated) | it uses a value that you have to set first |
| 8.6 | Ensure Full Digital Chain of Trust can be Validated (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own |
| 8.7 | Ensure Signing Keys are Unique (Automated) | it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; it comes with an example to adapt |
| 8.8 | Ensure Zones are Signed with NSEC or NSEC3 (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; it comes with an example to adapt |
| 9.6 | Ensure Signing Keys are Scheduled to be Replaced Periodically (Automated) | it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; it comes with an example to adapt |
| 10.1 | Ensure SELinux Is Enabled in Enforcing Mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 10.2 | Ensure BIND Processes Run in the named_t Confined Context Type (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |

## Not in the scripts (25)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Use a Split-Horizon Architecture (Manual) | the benchmark gives no command |
| 1.3 | Dedicated Name Server Role (Automated) | the benchmark gives no command |
| 1.4 | Use Secure Upstream Caching DNS Servers (Manual) | the benchmark gives no command |
| 2.1 | Run BIND as a non-root User (Automated) | the benchmark gives no command |
| 2.7 | Set Group Read-Only for BIND Files and Non-Runtime Directories (Automated) | the benchmark gives no command |
| 3.1 | Ignore Erroneous or Unwanted Queries (Automated) | the benchmark gives no command |
| 3.2 | Restrict Recursive Queries (Automated) | the benchmark gives no command |
| 3.3 | Restrict Query Origins (Manual) | the benchmark gives no command |
| 3.4 | Restrict Queries of the Cache (Automated) | the benchmark gives no command |
| 4.5 | Protect TSIG Key Files During Deployment (Manual) | the benchmark gives no command |
| 5.1 | Securely Authenticate Zone Transfers (Automated) | the benchmark gives no command |
| 5.2 | Securely Authenticate Dynamic Updates (Automated) | the benchmark gives no command |
| 5.3 | Securely Authenticate Update Forwarding (Automated) | the benchmark gives no command |
| 6.1 | Hide BIND Version String (Automated) | the benchmark gives no command |
| 6.2 | Hide Nameserver ID (Automated) | the benchmark gives no command |
| 7.1 | Do Not Define a Static Source Port (Automated) | the benchmark gives no command |
| 7.2 | Enable DNSSEC Validation (Automated) | the benchmark gives no command |
| 7.3 | Disable the dnssec-accept-expired Option (Automated) | the benchmark gives no command |
| 7.4 | Ensure Either SPF or DKIM DNS Records are Configured (Automated) | the benchmark gives no command |
| 8.5 | Ensure each Zone has a Valid Digital Signature (Manual) | the benchmark gives no command |
| 9.1 | Apply Applicable Updates (Automated) | the benchmark gives no command |
| 9.2 | Configure a Logging File Channel (Automated) | the benchmark gives no command |
| 9.3 | Configure a Logging Syslog Channel (Automated) | the benchmark gives no command |
| 9.4 | Disable the HTTP Statistics Server (Automated) | the benchmark gives no command |
| 9.5 | Response Rate Limiting and DDOS Mitigation (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
