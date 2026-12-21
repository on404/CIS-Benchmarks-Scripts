# CIS BottleRocket Benchmark v1.0.0

Working files for the CIS BottleRocket Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_BottleRocket_Benchmark_v1.0.0.xlsx` | All 28 recommendations with their audit and remediation details |
| `CIS_BottleRocket_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_bottlerocket_v1.sh` | Shell script: 1 ready to run, 8 to review first |
| `l2_bottlerocket_v1.sh` | Shell script: 3 ready to run, 12 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 13 |
| L2 | 15 |

## Requirements

- Run it on the computer where BottleRocket is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_bottlerocket_v1.sh --show                 # list the settings and their commands
sudo ./l1_bottlerocket_v1.sh --apply           # run the ready settings
sudo ./l1_bottlerocket_v1.sh --apply --only ID # run one setting, also a review one
./l1_bottlerocket_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_bottlerocket_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (20)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.4.1 | Ensure setuid programs do not create core dumps (Automated) | part of it is file content or output, not a command |
| 1.4.2 | Ensure address space layout randomization (ASLR) is enabled (Automated) | part of it is file content or output, not a command |
| 1.4.3 | Ensure unprivileged eBPF is disabled (Automated) | part of it is file content or output, not a command |
| 1.4.4 | Ensure user namespaces are disabled (Automated) | part of it is file content or output, not a command |
| 1.6 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual; it restarts the computer or removes data |
| 2.1.1.1 | Ensure chrony is configured (Automated) | part of it is file content or output, not a command |
| 3.1.1 | Ensure packet redirect sending is disabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 3.2.1 | Ensure source routed packets are not accepted (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 3.2.2 | Ensure ICMP redirects are not accepted (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 3.2.3 | Ensure secure ICMP redirects are not accepted (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 3.2.4 | Ensure suspicious packets are logged (Automated) | part of it is file content or output, not a command |
| 3.2.5 | Ensure broadcast ICMP requests are ignored (Automated) | part of it is file content or output, not a command |
| 3.2.6 | Ensure bogus ICMP responses are ignored (Automated) | part of it is file content or output, not a command |
| 3.2.7 | Ensure TCP SYN Cookies is enabled (Automated) | part of it is file content or output, not a command |
| 3.4.1.1 | Ensure IPv4 default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.4.1.2 | Ensure IPv4 loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.1.3 | Ensure IPv4 outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.2.1 | Ensure IPv6 default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.4.2.2 | Ensure IPv6 loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.2.3 | Ensure IPv6 outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |

## Not in the scripts (4)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2.1 | Ensure software update repositories are configured (Manual) | the benchmark gives no command |
| 1.3.1 | Ensure dm-verity is configured (Automated) | the benchmark gives no command |
| 1.5.1 | Ensure SELinux is configured (Automated) | the benchmark gives no command |
| 4.1.1.1 | Ensure journald is configured to write logs to persistent disk (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
