# CIS Dragos Platform 2.x STIG Benchmark v1.0.0

Working files for the CIS Dragos Platform 2.x STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Dragos_Platform_2.x_STIG_Benchmark_v1.0.0.xlsx` | All 19 recommendations with their audit and remediation details |
| `CIS_Dragos_Platform_2.x_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_dragos_platform_2_x_stig_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 1 |
| CAT II | 18 |

## Requirements

- Run it on the computer where Dragos Platform 2.x STIG is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat2_dragos_platform_2_x_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat2_dragos_platform_2_x_stig_v1.sh --apply           # run the ready settings
sudo ./cat2_dragos_platform_2_x_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat2_dragos_platform_2_x_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat2_dragos_platform_2_x_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (1)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.4 | DRAG-OT-000220 The publicly accessible Dragos Platform application must display the Standard Mandatory DOD Notice and Consent Banner before granting access to Dragos Platform. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |

## Not in the scripts (18)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | DRAG-OT-000020 Dragos must configure idle timeouts at 10 minutes. (Manual) | the benchmark gives no command |
| 1.2 | DRAG-OT-000090 Dragos Platform must use an Identity Provider (IDP) for authentication and authorization processes. (Manual) | the benchmark gives no command |
| 1.3 | DRAG-OT-000200 The Dragos Platform must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system. (Manual) | the benchmark gives no command |
| 1.5 | DRAG-OT-000240 The Dragos Platform must only allow local administrative and service user accounts. (Manual) | the benchmark gives no command |
| 1.6 | DRAG-OT-000370 The Dragos Platform must have notification and audit services installed. (Manual) | the benchmark gives no command |
| 1.7 | DRAG-OT-000490 The Dragos Platform must be configured to send backup audit records. (Manual) | the benchmark gives no command |
| 1.8 | DRAG-OT-000500 The Dragos Platform must have disk encryption enabled on a virtual machines (VMs). (Manual) | the benchmark gives no command |
| 1.9 | DRAG-OT-000520 Dragos Platforms must limit privileges and not allow the ability to run shell. (Manual) | the benchmark gives no command |
| 1.10 | DRAG-OT-000610 Dragos must allow only the individuals appointed by the information system security manager (ISSM) to have full admin rights to the system. (Manual) | the benchmark gives no command |
| 1.11 | DRAG-OT-000650 The Dragos Platform must configure local password policies. (Manual) | the benchmark gives no command |
| 1.12 | DRAG-OT-001010 Dragos must use FIPS-validated encryption and hashing algorithms to protect the confidentiality and integrity of application configuration files and user-generated data stored or aggregated on the ... (Manual) | the benchmark gives no command |
| 1.13 | DRAG-OT-001190 The Dragos Platform must notify system administrators and information system security officer (ISSO) of local account activity. (Manual) | the benchmark gives no command |
| 1.14 | DRAG-OT-001430 Dragos Platform must allocate audit record storage retention length. (Manual) | the benchmark gives no command |
| 1.15 | DRAG-OT-001630 The Syslog client must use TCP connections. (Manual) | the benchmark gives no command |
| 1.16 | DRAG-OT-001750 Dragos Platform must accept the DOD CAC or other PKI credential for identity management and personal authentication. (Manual) | the benchmark gives no command |
| 1.17 | DRAG-OT-001910 The Dragos Platform must only allow the use of DOD PKI established certificate authorities for verification of the establishment of protected sessions. (Manual) | the benchmark gives no command |
| 1.18 | DRAG-OT-002120 The Dragos Platform must alert the information system security officer (ISSO), information system security manager (ISSM), and other individuals designated by the local organization when events are ... (Manual) | the benchmark gives no command |
| 1.19 | DRAG-OT-002480 Before establishing a network connection with a Network Time Protocol (NTP) server, Dragos Platform must authenticate using a bidirectional, cryptographically based authentication method that uses a ... (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
