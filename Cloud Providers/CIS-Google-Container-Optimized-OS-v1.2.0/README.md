# CIS Google Container-Optimized OS Benchmark v1.2.0

Working files for the CIS Google Container-Optimized OS Benchmark v1.2.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Google_Container-Optimized_OS_Benchmark_v1.2.0.xlsx` | All 119 recommendations with their audit and remediation details |
| `CIS_Google_Container-Optimized_OS_Benchmark_v1.2.0.json` | The same recommendations as JSON |
| `l1_google_container_optimized_os_v1.sh` | Shell script: 18 ready to run, 13 to review first |
| `l2_google_container_optimized_os_v1.sh` | Shell script: 10 ready to run, 21 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 62 |
| L2 | 57 |

## Requirements

- Run it on the computer where Google Container-Optimized OS is installed
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_google_container_optimized_os_v1.sh --show                 # list the settings and their commands
sudo ./l1_google_container_optimized_os_v1.sh --apply           # run the ready settings
sudo ./l1_google_container_optimized_os_v1.sh --apply --only ID # run one setting, also a review one
./l1_google_container_optimized_os_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_google_container_optimized_os_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (34)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of udf filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.2 | Ensure /tmp is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.4.1 | Ensure core dumps are restricted (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.4.3 | Ensure address space layout randomization (ASLR) is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.1.1 | Ensure packet redirect sending is disabled (Automated) | it also needs file content or a setting that is not a command |
| 3.2.5 | Ensure broadcast ICMP requests are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.2.6 | Ensure bogus ICMP responses are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.2.7 | Ensure Reverse Path Filtering is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.2.8 | Ensure TCP SYN Cookies is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.2.9 | Ensure IPv6 router advertisements are not accepted (Automated) | computers that get their IPv6 address automatically can lose it |
| 3.3.1.1 | Ensure IPv6 default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.3.1.2 | Ensure IPv6 loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.3.1.3 | Ensure IPv6 outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.3.1.4 | Ensure IPv6 firewall rules exist for all open ports (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.3.2.1 | Ensure default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.3.2.2 | Ensure loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.3.2.3 | Ensure outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 4.1.1.1 | Ensure correct container image is set for stackdriver logging agent (Automated) | a file has to be edited |
| 4.1.1.2 | Ensure Logging Service is Running (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |
| 4.1.1.3 | Ensure logging is configured (Manual) | CIS marks it as Manual; a file has to be edited |
| 4.1.2.1 | Ensure journald is configured to compress large log files (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.1.3 | Ensure permissions on all logfiles are configured (Automated) | a command was rejoined from several lines |
| 5.1.3 | Ensure permissions on SSH public host key files are configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.3.1.1 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.3.1.2 | Ensure minimum days between password changes is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.3.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.3.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.3.2 | Ensure system accounts are secured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 5.3.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 6.1.2 | Ensure permissions on /etc/shadow are configured (Automated) | it has alternatives or conditions |
| 6.1.4 | Ensure permissions on /etc/gshadow are configured (Automated) | it has alternatives or conditions |
| 6.1.6 | Ensure permissions on /etc/shadow- are configured (Automated) | it has alternatives or conditions |
| 6.1.8 | Ensure permissions on /etc/gshadow- are configured (Automated) | it has alternatives or conditions |
| 6.2.1 | Ensure password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |

## Not in the scripts (57)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2.1 | Ensure dm-verity is enabled (Automated) | the benchmark gives no command |
| 1.3.1 | Ensure authentication required for single user mode (Automated) | the benchmark gives no command |
| 1.4.2 | Ensure XD/NX support is enabled (Automated) | the benchmark gives no command |
| 1.5.1.1 | Ensure message of the day is configured properly (Automated) | the benchmark gives no command |
| 1.6 | Ensure AppArmor is installed (Automated) | the benchmark gives no command |
| 2.1.1.1 | Ensure time synchronization is in use (Manual) | the benchmark gives no command |
| 2.1.1.2 | Ensure chrony is configured (Automated) | the benchmark gives no command |
| 2.1.2 | Ensure X Window System is not installed (Automated) | the benchmark gives no command |
| 3.3.3 | Ensure iptables is installed (Automated) | the benchmark gives no command |
| 4.1.2.2 | Ensure journald is configured to write logfiles to persistent disk (Automated) | the benchmark gives no command |
| 4.2 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 5.1.4 | Ensure SSH Protocol is set to 2 (Automated) | the benchmark gives no command |
| 5.1.5 | Ensure SSH LogLevel is appropriate (Automated) | the benchmark gives no command |
| 5.1.6 | Ensure SSH X11 forwarding is disabled (Automated) | the benchmark gives no command |
| 5.1.7 | Ensure SSH MaxAuthTries is set to 4 or less (Automated) | the benchmark gives no command |
| 5.1.8 | Ensure SSH IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.1.9 | Ensure SSH HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.1.10 | Ensure SSH root login is disabled (Automated) | the benchmark gives no command |
| 5.1.11 | Ensure SSH PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 5.1.12 | Ensure SSH PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.1.13 | Ensure only strong Ciphers are used (Automated) | the benchmark gives no command |
| 5.1.14 | Ensure only strong MAC algorithms are used (Automated) | the benchmark gives no command |
| 5.1.15 | Ensure only strong Key Exchange algorithms are used (Automated) | the benchmark gives no command |
| 5.1.16 | Ensure SSH Idle Timeout Interval is configured (Automated) | the benchmark gives no command |
| 5.1.17 | Ensure SSH LoginGraceTime is set to one minute or less (Automated) | the benchmark gives no command |
| 5.1.18 | Ensure SSH warning banner is configured (Automated) | the benchmark gives no command |
| 5.1.19 | Ensure SSH PAM is enabled (Automated) | the benchmark gives no command |
| 5.1.20 | Ensure SSH AllowTcpForwarding is disabled (Automated) | the benchmark gives no command |
| 5.1.21 | Ensure SSH MaxStartups is configured (Automated) | the benchmark gives no command |
| 5.1.22 | Ensure SSH MaxSessions is set to 4 or less (Automated) | the benchmark gives no command |
| 5.2.1 | Ensure password creation requirements are configured (Automated) | the benchmark gives no command |
| 5.2.2 | Ensure password reuse is limited (Manual) | the benchmark gives no command |
| 5.2.3 | Ensure password hashing algorithm is SHA-512 (Manual) | the benchmark gives no command |
| 5.3.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.3.4 | Ensure default user umask is 027 or more restrictive (Automated) | the benchmark gives no command |
| 5.3.5 | Ensure default user shell timeout is 900 seconds or less (Automated) | the benchmark gives no command |
| 5.4 | Ensure root login is restricted to system console (Manual) | the benchmark gives no command |
| 5.5 | Ensure access to the su command is restricted (Automated) | the benchmark gives no command |
| 6.2.2 | Ensure no legacy "+" entries exist in /etc/passwd (Automated) | the benchmark gives no command |
| 6.2.3 | Ensure no legacy "+" entries exist in /etc/shadow (Automated) | the benchmark gives no command |
| 6.2.4 | Ensure no legacy "+" entries exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.5 | Ensure root is the only UID 0 account (Automated) | the benchmark gives no command |
| 6.2.6 | Ensure root PATH Integrity (Automated) | the benchmark gives no command |
| 6.2.7 | Ensure all users' home directories exist (Automated) | the benchmark gives no command |
| 6.2.8 | Ensure users' home directories permissions are 750 or more restrictive (Automated) | the benchmark gives no command |
| 6.2.9 | Ensure users own their home directories (Automated) | the benchmark gives no command |
| 6.2.10 | Ensure users' dot files are not group or world writable (Automated) | the benchmark gives no command |
| 6.2.11 | Ensure no users have .forward files (Automated) | the benchmark gives no command |
| 6.2.12 | Ensure no users have .netrc files (Automated) | the benchmark gives no command |
| 6.2.13 | Ensure users' .netrc Files are not group or world accessible (Automated) | the benchmark gives no command |
| 6.2.14 | Ensure no users have .rhosts files (Automated) | the benchmark gives no command |
| 6.2.15 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.16 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.17 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.18 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.19 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 6.2.20 | Ensure shadow group is empty (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
