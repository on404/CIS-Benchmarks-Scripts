# CIS Talos Linux Benchmark v2.0.0

Working files for the CIS Talos Linux Benchmark v2.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Talos_Linux_Benchmark_v2.0.0.xlsx` | All 21 recommendations with their audit and remediation details |
| `CIS_Talos_Linux_Benchmark_v2.0.0.json` | The same recommendations as JSON |
| `l1_talos_linux_v2.sh` | Shell script: 0 ready to run, 5 to review first |
| `l2_talos_linux_v2.sh` | Shell script: 0 ready to run, 4 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 13 |
| L2 | 8 |

## Requirements

- Talos Linux (the script checks only that it is Linux before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_talos_linux_v2.sh --show                 # list the settings and their commands
sudo ./l1_talos_linux_v2.sh --apply           # run the ready settings
sudo ./l1_talos_linux_v2.sh --apply --only ID # run one setting, also a review one
./l1_talos_linux_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_talos_linux_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (9)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Ensure NTP is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 5.1.1 | Ensure packet redirect sending is disabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 5.2.1 | Ensure source routed packets are not accepted (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 5.2.2 | Ensure ICMP redirects are not accepted (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 5.2.3 | Ensure secure ICMP redirects are not accepted (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 5.2.5 | Ensure broadcast ICMP requests are ignored (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 5.2.6 | Ensure bogus ICMP responses are ignored (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 5.2.7 | Ensure TCP SYN Cookies is enabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 5.2.8 | Enable Reverse Path Filtering if there are only symmetrical routes (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |

## Not in the scripts (12)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Install Talos with SecureBoot enabled (Automated) | the benchmark gives no command |
| 1.2.1 | Encrypt System Disks with KMS or TPM methods (Automated) | the benchmark gives no command |
| 1.3 | Ensure updated software is installed (Manual) | the benchmark gives no command |
| 3.1 | Ensure control plane scheduling is disabled (Automated) | the benchmark gives no command |
| 3.2 | Ensure Pod Security Standards policy is restricted (Automated) | the benchmark gives no command |
| 4.1 | Ensure RBAC is enabled (Automated) | the benchmark gives no command |
| 5.2.4 | Ensure suspicious (martian) packets are logged (Automated) | the benchmark gives no command |
| 5.3.1.1 | Apply an appropriate control plane firewall policy (Manual) | the benchmark gives no command |
| 5.3.2.1 | Apply an appropriate worker node firewall policy (Manual) | the benchmark gives no command |
| 5.4.1 | Enable KubeSpan where network level encryption is required (Manual) | the benchmark gives no command |
| 6.1.1 | Ensure kernel logging is configured to send logs to a remote service (Automated) | the benchmark gives no command |
| 6.2.1 | Ensure service logging is configured (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
