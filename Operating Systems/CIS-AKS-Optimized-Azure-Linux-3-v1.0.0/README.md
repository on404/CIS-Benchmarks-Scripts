# CIS AKS Optimized Azure Linux 3 Benchmark v1.0.0

Working files for the CIS AKS Optimized Azure Linux 3 Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_AKS_Optimized_Azure_Linux_3_Benchmark_v1.0.0.xlsx` | All 141 recommendations with their audit and remediation details |
| `CIS_AKS_Optimized_Azure_Linux_3_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_aks_optimized_azure_linux_3_v1.sh` | Shell script: 57 ready to run, 50 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 141 |

## Requirements

- AKS Optimized Azure Linux 3 (the script checks only that it is Linux before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_aks_optimized_azure_linux_3_v1.sh --show                 # list the settings and their commands
sudo ./l1_aks_optimized_azure_linux_3_v1.sh --apply           # run the ready settings
sudo ./l1_aks_optimized_azure_linux_3_v1.sh --apply --only ID # run one setting, also a review one
./l1_aks_optimized_azure_linux_3_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_aks_optimized_azure_linux_3_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
Some settings are only for one kind of computer. Choose it with `--profile server`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (50)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.2 | Ensure freevxfs kernel module is not available (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.1.1.3 | Ensure hfs kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.4 | Ensure hfsplus kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.5 | Ensure jffs2 kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.6 | Ensure unused filesystems kernel modules are not available (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; a long script had wrapped lines; it has alternatives or conditions; it comes with an example to adapt |
| 1.1.2.1.1 | Ensure /tmp is a separate partition (Automated) | it also needs file content or a setting that is not a command |
| 1.1.2.1.2 | Ensure nodev option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.3 | Ensure nosuid option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.2 | Ensure nodev option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.3 | Ensure nosuid option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.2.1.2 | Ensure gpgcheck is configured (Automated) | the next step depends on what the command shows; it comes with an example to adapt |
| 1.2.1.3 | Ensure TDNF gpgcheck is globally activated (Automated) | the next step depends on what the command shows; it comes with an example to adapt |
| 1.3.2 | Ensure ptrace_scope is restricted (Automated) | it also needs file content or a setting that is not a command |
| 1.3.3 | Ensure core dump backtraces are disabled (Automated) | a long script had wrapped lines |
| 1.3.4 | Ensure core dump storage is disabled (Automated) | a long script had wrapped lines |
| 1.4.3 | Ensure access to /etc/motd is configured (Automated) | it has alternatives or conditions |
| 2.2.14 | Ensure net-snmp is not installed or the snmpd service is not enabled (Automated) | it has alternatives or conditions |
| 2.2.17 | Ensure mail transfer agent is configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.18 | Ensure nfs-utils is not installed or the nfs-server service is masked (Automated) | it has alternatives or conditions |
| 2.2.19 | Ensure rsync-daemon is not installed or the rsyncd service is masked (Automated) | it has alternatives or conditions |
| 3.1.4 | Ensure icmp redirects are not accepted (Automated) | it has alternatives or conditions |
| 3.1.7 | Ensure source routed packets are not accepted (Automated) | it has alternatives or conditions |
| 3.1.10 | Ensure ipv6 router advertisements are not accepted (Automated) | it has alternatives or conditions; computers that get their IPv6 address automatically can lose it |
| 4.1.2 | Ensure nftables is not in use (Automated) | it has alternatives or conditions; a firewall change can cut off remote access |
| 4.1.3 | Ensure firewalld is not in use (Automated) | it has alternatives or conditions; a firewall change can cut off remote access |
| 5.1.9 | Ensure at is restricted to authorized users (Automated) | it has alternatives or conditions |
| 5.2.1 | Ensure access to /etc/ssh/sshd_config is configured (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.2 | Ensure access to SSH private host key files is configured (Automated) | a long script had wrapped lines; it can cut off remote access |
| 5.2.3 | Ensure access to SSH public host key files is configured (Automated) | a long script had wrapped lines; it can cut off remote access |
| 5.2.8 | Ensure sshd Banner is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 5.2.17 | Ensure sshd PermitEmptyPasswords is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.5.1.1 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.2 | Ensure minimum days between password changes is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.2 | Ensure system accounts are secured (Automated) | a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.5.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 5.5.4 | Ensure default user umask is 027 or more restrictive (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt |
| 6.1.1.1.3 | Ensure journald ForwardToSyslog is configured (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 6.1.1.1.5 | Ensure journald Storage is configured (Automated) | a long script had wrapped lines |
| 6.1.1.1.6 | Ensure journald Compress is configured (Automated) | a long script had wrapped lines |
| 6.1.2.1 | Ensure rsyslog service is enabled and active (Automated) | it has alternatives or conditions |
| 6.1.2.2 | Ensure rsyslog log file creation mode is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 6.1.2.3 | Ensure rsyslog is not configured to receive logs from a remote client (Automated) | it also needs file content or a setting that is not a command |
| 6.1.3.1 | Ensure access to all logfiles has been configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 7.1.11 | Ensure world writable files and directories are secured (Automated) | a long script had wrapped lines |
| 7.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions |
| 7.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 7.2.8 | Ensure local interactive user home directories are configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 7.2.9 | Ensure local interactive user dot files access is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |

## Not in the scripts (34)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2.2.1 | Ensure /dev/shm is a separate partition (Automated) | the benchmark gives no command |
| 1.2.1.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.1.4 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 2.1.2 | Ensure chrony is configured (Automated) | the benchmark gives no command |
| 5.2.4 | Ensure sshd Ciphers are configured (Automated) | the benchmark gives no command |
| 5.2.5 | Ensure sshd KexAlgorithms is configured (Automated) | the benchmark gives no command |
| 5.2.6 | Ensure sshd MACs are configured (Automated) | the benchmark gives no command |
| 5.2.7 | Ensure sshd access is configured (Automated) | the benchmark gives no command |
| 5.2.9 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated) | the benchmark gives no command |
| 5.2.10 | Ensure sshd HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.2.11 | Ensure sshd IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.2.12 | Ensure sshd LoginGraceTime is configured (Automated) | the benchmark gives no command |
| 5.2.13 | Ensure sshd LogLevel is configured (Automated) | the benchmark gives no command |
| 5.2.14 | Ensure sshd MaxAuthTries is configured (Automated) | the benchmark gives no command |
| 5.2.15 | Ensure sshd MaxStartups is configured (Automated) | the benchmark gives no command |
| 5.2.16 | Ensure sshd MaxSessions is configured (Automated) | the benchmark gives no command |
| 5.2.18 | Ensure sshd PermitRootLogin is disabled (Automated) | the benchmark gives no command |
| 5.2.19 | Ensure sshd PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.2.20 | Ensure sshd UsePAM is enabled (Automated) | the benchmark gives no command |
| 5.3.2 | Ensure re-authentication for privilege escalation is not disabled globally (Automated) | the benchmark gives no command |
| 5.3.3 | Ensure sudo authentication timeout is configured correctly (Automated) | the benchmark gives no command |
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
