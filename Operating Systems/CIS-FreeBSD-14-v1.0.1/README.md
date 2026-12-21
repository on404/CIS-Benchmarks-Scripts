# CIS FreeBSD 14 Benchmark v1.0.1

Working files for the CIS FreeBSD 14 Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_FreeBSD_14_Benchmark_v1.0.1.xlsx` | All 148 recommendations with their audit and remediation details |
| `CIS_FreeBSD_14_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `l1_freebsd_14_v1.sh` | Shell script: 2 ready to run, 75 to review first |
| `l2_freebsd_14_v1.sh` | Shell script: 0 ready to run, 12 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 119 |
| L2 | 29 |

## Requirements

- FreeBSD 14 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_freebsd_14_v1.sh --show                 # list the settings and their commands
sudo ./l1_freebsd_14_v1.sh --apply           # run the ready settings
sudo ./l1_freebsd_14_v1.sh --apply --only ID # run one setting, also a review one
./l1_freebsd_14_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_freebsd_14_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (87)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure ext2fs kernel module is not available (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.1.1.2 | Ensure msdosfs kernel module is not available (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.1.1.3 | Ensure zfs kernel module is not available (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.1.2.1.1 | Ensure /tmp is a separate partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.1.2.1.2 | Ensure nosuid option set on /tmp partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.3 | Ensure noexec option set on /tmp partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.2 | Ensure nosuid option set on /home partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.3.2 | Ensure nosuid option set on /var partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.4.2 | Ensure nosuid option set on /var/tmp partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.4.3 | Ensure noexec option set on /var/tmp partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.2 | Ensure nosuid option set on /var/log partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.3 | Ensure noexec option set on /var/log partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.2 | Ensure nosuid option set on /var/audit partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.3 | Ensure noexec option set on /var/audit partition (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.2.3 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.3.2 | Ensure permissions on bootloader config are configured (Manual) | CIS marks it as Manual |
| 1.4.1 | Ensure address space layout randomization (ASLR) is enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt |
| 1.4.2 | Ensure core dump backtraces are disabled (Manual) | CIS marks it as Manual |
| 1.4.3 | Ensure core dump storage is disabled (Manual) | CIS marks it as Manual |
| 1.6.1 | Ensure message of the day is configured properly (Manual) | CIS marks it as Manual; it has alternatives or conditions; a file has to be edited |
| 1.6.2 | Ensure local login warning banner is configured properly (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 1.6.3 | Ensure remote login warning banner is configured properly (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 1.6.4 | Ensure access to /etc/motd is configured (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.6.5 | Ensure access to /etc/issue is configured (Manual) | CIS marks it as Manual |
| 2.1.1 | Ensure time synchronization is in use (Manual) | CIS marks it as Manual |
| 2.2.1 | Ensure autofs services are not in use (Manual) | CIS marks it as Manual |
| 2.2.2 | Ensure ftp server services are not in use (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.2.3 | Ensure message access server services are not in use (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.2.4 | Ensure network file system services are not in use (Manual) | CIS marks it as Manual |
| 2.2.5 | Ensure nis server services are not in use (Manual) | CIS marks it as Manual |
| 2.2.6 | Ensure rpcbind services are not in use (Manual) | CIS marks it as Manual |
| 2.2.7 | Ensure snmp services are not in use (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.2.8 | Ensure telnet server services are not in use (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.2.9 | Ensure tftp server services are not in use (Manual) | CIS marks it as Manual |
| 2.2.10 | Ensure web proxy server services are not in use (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.2.11 | Ensure mail transfer agents are configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.12 | Ensure only approved services are listening on a network interface (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |
| 3.2.1 | Ensure sctp kernel module is not available (Manual) | CIS marks it as Manual |
| 3.3.1 | Ensure ip forwarding is disabled (Manual) | CIS marks it as Manual; it has alternatives or conditions; it comes with an example to adapt |
| 3.3.2 | Ensure packet redirect sending is disabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt |
| 3.3.3 | Ensure broadcast & multicast icmp requests are ignored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt |
| 3.3.4 | Ensure icmp redirects are not accepted (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has alternatives or conditions; it comes with an example to adapt |
| 3.3.5 | Ensure source routed packets are not accepted (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 3.3.6 | Ensure tcp syn cookies is enabled (Manual) | CIS marks it as Manual; it comes with an example to adapt |
| 3.3.7 | Ensure ipv6 router advertisements are not accepted (Manual) | CIS marks it as Manual; it has alternatives or conditions; it comes with an example to adapt |
| 3.4.1.1 | Ensure ipfw is enabled and configured (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it restarts the computer or removes data |
| 3.4.1.2 | Ensure a single firewall utility is in use (Manual) | CIS marks it as Manual |
| 4.1.1.3 | Ensure crontab is restricted to authorized users (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 4.1.2.1 | Ensure at is restricted to authorized users (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 4.2.1 | Ensure permissions on /etc/ssh/sshd_config are configured (Manual) | CIS marks it as Manual |
| 4.2.2 | Ensure permissions on SSH private host key files are configured (Manual) | CIS marks it as Manual |
| 4.2.3 | Ensure permissions on SSH public host key files are configured (Manual) | CIS marks it as Manual |
| 4.2.20 | Ensure sshd PermitUserEnvironment is disabled (Automated) | a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 4.2.21 | Ensure sshd UsePAM is enabled (Automated) | a mistake can block sign-in or start-up |
| 4.3.1 | Ensure sudo is installed (Manual) | CIS marks it as Manual |
| 4.3.7 | Ensure access to the su command is restricted (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 4.4.1.2.1 | Ensure pam_unix does not include nullok (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 4.5.1.1 | Ensure strong password hashing algorithm is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.5.1.2 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 4.5.2.1 | Ensure default group for the root account is GID 0 (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 4.5.2.3 | Ensure system accounts are secured (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 5.1.1.1 | Ensure syslog is installed (Manual) | CIS marks it as Manual |
| 5.1.1.2 | Ensure syslogd service is enabled (Manual) | CIS marks it as Manual |
| 5.1.1.3 | Ensure syslogd default file permissions are configured (Manual) | CIS marks it as Manual; a file has to be edited |
| 5.1.1.4 | Ensure logging is configured (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited |
| 5.1.1.5 | Ensure syslog is configured to send logs to a remote log host (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.1.6 | Ensure rsyslog is not configured to receive logs from a remote client (Manual) | CIS marks it as Manual |
| 5.1.3 | Ensure all logfiles have appropriate access configured (Manual) | CIS marks it as Manual; a long script had wrapped lines |
| 5.2.1.1 | Ensure auditd service is enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 5.2.4.1 | Ensure the audit log directory is 0750 or more restrictive (Manual) | CIS marks it as Manual |
| 5.2.4.2 | Ensure audit log files are mode 0640 or less permissive (Manual) | CIS marks it as Manual |
| 5.2.4.3 | Ensure only authorized users own audit log files (Manual) | CIS marks it as Manual |
| 5.2.4.4 | Ensure only authorized groups are assigned ownership of audit log files (Manual) | CIS marks it as Manual |
| 5.2.4.5 | Ensure audit configuration files are restrictive (Manual) | CIS marks it as Manual |
| 5.2.4.6 | Ensure audit configuration files are owned by root (Manual) | CIS marks it as Manual |
| 5.2.4.7 | Ensure audit configuration files belong to group wheel (Manual) | CIS marks it as Manual |
| 5.2.4.8 | Ensure audit tools are 555 or more restrictive (Manual) | CIS marks it as Manual |
| 5.2.4.9 | Ensure audit tools are owned by root (Manual) | CIS marks it as Manual |
| 5.2.4.10 | Ensure audit tools belong to group wheel (Manual) | CIS marks it as Manual |
| 5.3.1 | Ensure AIDE is installed (Manual) | CIS marks it as Manual |
| 5.3.2 | Ensure filesystem integrity is regularly checked (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 6.1.1 | Ensure permissions on /etc/passwd are configured (Manual) | CIS marks it as Manual |
| 6.1.2 | Ensure permissions on /etc/group are configured (Manual) | CIS marks it as Manual |
| 6.1.3 | Ensure permissions on /etc/master.passwd are configured (Manual) | CIS marks it as Manual |
| 6.1.4 | Ensure permissions on /etc/shells are configured (Manual) | CIS marks it as Manual |
| 6.1.5 | Ensure world writable files and directories are secured (Automated) | a long script had wrapped lines |
| 6.2.2 | Ensure /etc/master.passwd password fields are not empty (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |

## Not in the scripts (59)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2.2.1 | Ensure separate partition exists for /home (Manual) | the benchmark gives no command |
| 1.1.2.3.1 | Ensure separate partition exists for /var (Manual) | the benchmark gives no command |
| 1.1.2.4.1 | Ensure separate partition exists for /var/tmp (Manual) | the benchmark gives no command |
| 1.1.2.5.1 | Ensure separate partition exists for /var/log (Manual) | the benchmark gives no command |
| 1.1.2.6.1 | Ensure separate partition exists for /var/audit (Manual) | the benchmark gives no command |
| 1.2.1 | Ensure update server certificate key fingerprints are configured (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.3.1 | Ensure bootloader password is set (Automated) | the benchmark gives no command |
| 3.1.1 | Ensure IPv6 status is identified (Manual) | the benchmark gives no command |
| 4.2.4 | Ensure sshd access is configured (Manual) | the benchmark gives no command |
| 4.2.5 | Ensure sshd Banner is configured (Manual) | the benchmark gives no command |
| 4.2.6 | Ensure sshd Ciphers are configured (Manual) | the benchmark gives no command |
| 4.2.7 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Manual) | the benchmark gives no command |
| 4.2.8 | Ensure sshd DisableForwarding is enabled (Manual) | the benchmark gives no command |
| 4.2.9 | Ensure sshd HostbasedAuthentication is disabled (Manual) | the benchmark gives no command |
| 4.2.10 | Ensure sshd IgnoreRhosts is enabled (Manual) | the benchmark gives no command |
| 4.2.11 | Ensure sshd KexAlgorithms is configured (Manual) | the benchmark gives no command |
| 4.2.12 | Ensure sshd LoginGraceTime is configured (Manual) | the benchmark gives no command |
| 4.2.13 | Ensure sshd LogLevel is configured (Manual) | the benchmark gives no command |
| 4.2.14 | Ensure sshd MACs are configured (Manual) | the benchmark gives no command |
| 4.2.15 | Ensure sshd MaxAuthTries is configured (Manual) | the benchmark gives no command |
| 4.2.16 | Ensure sshd MaxSessions is configured (Manual) | the benchmark gives no command |
| 4.2.17 | Ensure sshd MaxStartups is configured (Manual) | the benchmark gives no command |
| 4.2.18 | Ensure sshd PermitEmptyPasswords is disabled (Manual) | the benchmark gives no command |
| 4.2.19 | Ensure sshd PermitRootLogin is disabled (Manual) | the benchmark gives no command |
| 4.3.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 4.3.3 | Ensure sudo log file exists (Manual) | the benchmark gives no command |
| 4.3.4 | Ensure users must provide password for escalation (Manual) | the benchmark gives no command |
| 4.3.5 | Ensure re-authentication for privilege escalation is not disabled globally (Manual) | the benchmark gives no command |
| 4.3.6 | Ensure sudo authentication timeout is configured correctly (Manual) | the benchmark gives no command |
| 4.4.1.1.1 | Ensure password length is configured (Manual) | the benchmark gives no command |
| 4.4.1.1.2 | Ensure password quality is enforced for the root user (Manual) | the benchmark gives no command |
| 4.5.1.3 | Ensure password expiration warning days is 7 or more (Manual) | the benchmark gives no command |
| 4.5.2.2 | Ensure root user umask is configured (Manual) | the benchmark gives no command |
| 4.5.3.1 | Ensure nologin is not listed in /etc/shells (Manual) | the benchmark gives no command |
| 4.5.3.2 | Ensure default user umask is configured (Manual) | the benchmark gives no command |
| 5.1.2 | Ensure newsyslog is configured (Manual) | the benchmark gives no command |
| 5.2.2.1 | Ensure audit log storage size is configured (Manual) | the benchmark gives no command |
| 5.2.2.2 | Ensure audit logs are not automatically deleted (Manual) | the benchmark gives no command |
| 5.2.3.1 | Ensure actions as another user are always logged (Manual) | the benchmark gives no command |
| 5.2.3.2 | Ensure events that modify the sudo log file are collected (Manual) | the benchmark gives no command |
| 5.2.3.3 | Ensure use of privileged commands are collected (Manual) | the benchmark gives no command |
| 5.2.3.4 | Ensure discretionary access control permission modification events are collected (Manual) | the benchmark gives no command |
| 5.2.3.5 | Ensure successful file system mounts are collected (Manual) | the benchmark gives no command |
| 5.2.3.6 | Ensure login and logout events are collected (Manual) | the benchmark gives no command |
| 5.2.3.7 | Ensure file deletion events by users are collected (Manual) | the benchmark gives no command |
| 5.2.3.8 | Ensure successful and unsuccessful attempts to use the usermod command are recorded (Manual) | the benchmark gives no command |
| 6.1.6 | Ensure no unowned or ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.7 | Ensure SUID and SGID files are reviewed (Manual) | the benchmark gives no command |
| 6.2.1 | Ensure accounts in /etc/master.passwd use shadowed passwords (Manual) | the benchmark gives no command |
| 6.2.3 | Ensure all groups in /etc/passwd exist in /etc/group (Manual) | the benchmark gives no command |
| 6.2.4 | Ensure no duplicate UIDs exist (Manual) | the benchmark gives no command |
| 6.2.5 | Ensure no duplicate GIDs exist (Manual) | the benchmark gives no command |
| 6.2.6 | Ensure no duplicate user names exist (Manual) | the benchmark gives no command |
| 6.2.7 | Ensure no duplicate group names exist (Manual) | the benchmark gives no command |
| 6.2.8 | Ensure root path integrity (Manual) | the benchmark gives no command |
| 6.2.9 | Ensure root is the only UID 0 account (Manual) | the benchmark gives no command |
| 6.2.10 | Ensure local interactive user home directories are configured (Automated) | the benchmark gives no command |
| 6.2.11 | Ensure local interactive user dot files access is configured (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
