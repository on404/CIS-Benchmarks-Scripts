# CIS Azure Container Linux Benchmark v1.0.0

Working files for the CIS Azure Container Linux Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Azure_Container_Linux_Benchmark_v1.0.0.xlsx` | All 116 recommendations with their audit and remediation details |
| `CIS_Azure_Container_Linux_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_azure_container_linux_v1.sh` | Shell script: 15 ready to run, 57 to review first |
| `l2_azure_container_linux_v1.sh` | Shell script: 0 ready to run, 5 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 106 |
| L2 | 10 |

## Requirements

- The command line for Azure Container Linux, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_azure_container_linux_v1.sh --show                 # list the settings and their commands
./l1_azure_container_linux_v1.sh --apply           # run the ready settings
./l1_azure_container_linux_v1.sh --apply --only ID # run one setting, also a review one
./l1_azure_container_linux_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_azure_container_linux_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (62)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure cramfs kernel module is not available (Automated) | it comes with an example to adapt |
| 1.1.1.2 | Ensure freevxfs kernel module is not available (Automated) | part of it is file content or output, not a command; it comes with an example to adapt |
| 1.1.1.3 | Ensure hfs kernel module is not available (Automated) | part of it is file content or output, not a command; it comes with an example to adapt |
| 1.1.1.4 | Ensure hfsplus kernel module is not available (Automated) | part of it is file content or output, not a command; it comes with an example to adapt |
| 1.1.1.5 | Ensure jffs2 kernel module is not available (Automated) | part of it is file content or output, not a command; it comes with an example to adapt |
| 1.1.1.6 | Ensure squashfs kernel module is not available (Automated) | part of it is file content or output, not a command; it comes with an example to adapt; it can stop Snap packages or Docker from working |
| 1.1.1.7 | Ensure unused filesystems kernel modules are not available (Manual) | CIS marks it as Manual; a long script had wrapped lines; it has alternatives or conditions; it comes with an example to adapt |
| 1.1.2.1.1 | Ensure /tmp is a separate partition (Automated) | it also needs file content or a setting that is not a command |
| 1.1.2.1.2 | Ensure nodev option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.3 | Ensure nosuid option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.2 | Ensure nodev option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.3 | Ensure nosuid option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.4.1 | Ensure address space layout randomization is enabled (Automated) | it comes with an example to adapt |
| 1.4.2 | Ensure kernel.yama.ptrace_scope is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt |
| 1.4.3 | Ensure core file size is configured (Automated) | it comes with an example to adapt |
| 1.4.4 | Ensure core dump backtraces are disabled (Automated) | a long script had wrapped lines; it has a placeholder to fill in |
| 1.4.5 | Ensure core dump storage is disabled (Automated) | a long script had wrapped lines; it has a placeholder to fill in |
| 1.4.6 | Ensure SELinux is configured (Automated) | it restarts the computer or removes data |
| 1.4.8 | Ensure unprivileged eBPF is disabled (Automated) | it comes with an example to adapt |
| 1.4.9 | Ensure setuid programs do not create core dumps (Automated) | it comes with an example to adapt |
| 1.5.1 | Ensure local login warning banner is configured properly (Automated) | it comes with an example to adapt |
| 1.5.2 | Ensure remote login warning banner is configured properly (Automated) | it comes with an example to adapt |
| 1.5.3 | Ensure access to /etc/motd is configured (Automated) | it has alternatives or conditions |
| 2.1.1 | Ensure systemd-timesyncd is configured (Automated) | it has a placeholder to fill in |
| 2.2.1 | Ensure nfs-utils is not installed or the nfs-server service is masked (Automated) | it has alternatives or conditions; it removes or turns off something in your account |
| 2.2.2 | Ensure rsync-daemon is not installed or the rsyncd service is masked (Automated) | it has alternatives or conditions; it removes or turns off something in your account |
| 3.1.1 | Ensure dccp kernel module is not available (Automated) | it comes with an example to adapt |
| 3.1.2 | Ensure tipc kernel module is not available (Automated) | it comes with an example to adapt |
| 3.1.3 | Ensure rds kernel module is not available (Automated) | it comes with an example to adapt |
| 3.1.4 | Ensure sctp kernel module is not available (Automated) | it comes with an example to adapt |
| 3.2.1 | Ensure packet redirect sending is disabled (Automated) | it comes with an example to adapt |
| 3.2.2 | Ensure bogus icmp responses are ignored (Automated) | it comes with an example to adapt |
| 3.2.3 | Ensure broadcast icmp requests are ignored (Automated) | it comes with an example to adapt |
| 3.2.4 | Ensure icmp redirects are not accepted (Automated) | it has alternatives or conditions; it comes with an example to adapt |
| 3.2.5 | Ensure secure icmp redirects are not accepted (Automated) | it comes with an example to adapt |
| 3.2.6 | Ensure reverse path filtering is enabled (Automated) | it comes with an example to adapt |
| 3.2.7 | Ensure source routed packets are not accepted (Automated) | it has alternatives or conditions; it comes with an example to adapt |
| 3.2.8 | Ensure suspicious packets are logged (Automated) | it comes with an example to adapt |
| 3.2.9 | Ensure tcp syn cookies is enabled (Automated) | it comes with an example to adapt |
| 3.2.10 | Ensure ipv6 router advertisements are not accepted (Automated) | it has alternatives or conditions; it comes with an example to adapt; computers that get their IPv6 address automatically can lose it |
| 5.2.1 | Ensure access to /etc/ssh/sshd_config is configured (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.2 | Ensure access to SSH private host key files is configured (Automated) | a long script had wrapped lines; it can cut off remote access |
| 5.2.3 | Ensure access to SSH public host key files is configured (Automated) | a long script had wrapped lines; it can cut off remote access |
| 5.2.8 | Ensure sshd Banner is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 5.2.19 | Ensure sshd PermitEmptyPasswords is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.5.1.1 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.2 | Ensure minimum days between password changes is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.2 | Ensure system accounts are secured (Automated) | a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.5.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 5.5.4 | Ensure default user umask is 027 or more restrictive (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt |
| 6.1.1.1.3 | Ensure journald ForwardToSyslog is configured (Automated) | a long script had wrapped lines; it has a placeholder to fill in; it has alternatives or conditions |
| 6.1.1.1.5 | Ensure journald Storage is configured (Automated) | a long script had wrapped lines; it has a placeholder to fill in |
| 6.1.1.1.6 | Ensure journald Compress is configured (Automated) | a long script had wrapped lines; it has a placeholder to fill in |
| 6.1.2.1 | Ensure rsyslog is not configured to receive logs from a remote client (Automated) | it also needs file content or a setting that is not a command |
| 6.1.3.1 | Ensure access to all logfiles has been configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 7.1.11 | Ensure world writable files and directories are secured (Automated) | a long script had wrapped lines |
| 7.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions |
| 7.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 7.2.8 | Ensure local interactive user home directories are configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 7.2.9 | Ensure local interactive user dot files access is configured (Automated) | a long script had wrapped lines; it removes or turns off something in your account; a mistake can block sign-in or start-up |

## Not in the scripts (39)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2.2.1 | Ensure /dev/shm is a separate partition (Automated) | the benchmark gives no command |
| 1.1.3 | Ensure dm-verity is configured (Automated) | the benchmark gives no command |
| 1.2.1.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.1.2 | Ensure repo_gpgcheck is globally activated (Manual) | the benchmark gives no command |
| 1.2.1.3 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.4.7 | Ensure kernel lockdown is configured (Automated) | the benchmark gives no command |
| 5.2.4 | Ensure sshd Ciphers are configured (Automated) | the benchmark gives no command |
| 5.2.5 | Ensure sshd KexAlgorithms is configured (Automated) | the benchmark gives no command |
| 5.2.6 | Ensure sshd MACs are configured (Automated) | the benchmark gives no command |
| 5.2.7 | Ensure sshd access is configured (Automated) | the benchmark gives no command |
| 5.2.9 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated) | the benchmark gives no command |
| 5.2.10 | Ensure sshd DisableForwarding is enabled (Automated) | the benchmark gives no command |
| 5.2.11 | Ensure sshd GSSAPIAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.2.12 | Ensure sshd HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.2.13 | Ensure sshd IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.2.14 | Ensure sshd LoginGraceTime is configured (Automated) | the benchmark gives no command |
| 5.2.15 | Ensure sshd LogLevel is configured (Automated) | the benchmark gives no command |
| 5.2.16 | Ensure sshd MaxAuthTries is configured (Automated) | the benchmark gives no command |
| 5.2.17 | Ensure sshd MaxStartups is configured (Automated) | the benchmark gives no command |
| 5.2.18 | Ensure sshd MaxSessions is configured (Automated) | the benchmark gives no command |
| 5.2.20 | Ensure sshd PermitRootLogin is disabled (Automated) | the benchmark gives no command |
| 5.2.21 | Ensure sshd PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.2.22 | Ensure sshd UsePAM is enabled (Automated) | the benchmark gives no command |
| 5.2.23 | Ensure sshd granular forwarding is disabled (Automated) | the benchmark gives no command |
| 5.3.1 | Ensure re-authentication for privilege escalation is not disabled globally (Automated) | the benchmark gives no command |
| 5.3.2 | Ensure sudo authentication timeout is configured correctly (Automated) | the benchmark gives no command |
| 5.4.1 | Ensure password creation requirements are configured (Automated) | the benchmark gives no command |
| 5.4.2 | Ensure lockout for failed password attempts is configured (Automated) | the benchmark gives no command |
| 5.4.3 | Ensure password hashing algorithm is SHA-512 (Automated) | the benchmark gives no command |
| 5.4.4 | Ensure password reuse is limited (Automated) | the benchmark gives no command |
| 5.5.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 6.1.1.1.2 | Ensure journald log file access is configured (Manual) | the benchmark gives no command |
| 6.2 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 7.1.12 | Ensure no files or directories without an owner and a group exist (Automated) | the benchmark gives no command |
| 7.2.3 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 7.2.4 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 7.2.5 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 7.2.6 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 7.2.7 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
