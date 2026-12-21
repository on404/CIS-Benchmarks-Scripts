# CIS SUSE Linux Enterprise 11 Benchmark v2.1.1

Working files for the CIS SUSE Linux Enterprise 11 Benchmark v2.1.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_SUSE_Linux_Enterprise_11_Benchmark_v2.1.1.xlsx` | All 222 recommendations with their audit and remediation details |
| `CIS_SUSE_Linux_Enterprise_11_Benchmark_v2.1.1.json` | The same recommendations as JSON |
| `l1_suse_linux_enterprise_11_v2.sh` | Shell script: 49 ready to run, 72 to review first |
| `l2_suse_linux_enterprise_11_v2.sh` | Shell script: 4 ready to run, 6 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 181 |
| L1 Server , L2 Workstation | 3 |
| L2 | 38 |

## Requirements

- SUSE Linux Enterprise 11 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_suse_linux_enterprise_11_v2.sh --show                 # list the settings and their commands
sudo ./l1_suse_linux_enterprise_11_v2.sh --apply           # run the ready settings
sudo ./l1_suse_linux_enterprise_11_v2.sh --apply --only ID # run one setting, also a review one
./l1_suse_linux_enterprise_11_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_suse_linux_enterprise_11_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (77)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of cramfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.2 | Ensure mounting of freevxfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.3 | Ensure mounting of jffs2 filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.4 | Ensure mounting of hfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.5 | Ensure mounting of hfsplus filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.6 | Ensure mounting of squashfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.7 | Ensure mounting of udf filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.8 | Ensure mounting of FAT filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.3 | Ensure nodev option set on /tmp partition (Automated) | a file has to be edited |
| 1.1.4 | Ensure nosuid option set on /tmp partition (Automated) | a file has to be edited |
| 1.1.5 | Ensure noexec option set on /tmp partition (Automated) | a file has to be edited |
| 1.1.8 | Ensure nodev option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.9 | Ensure nosuid option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.10 | Ensure noexec option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.14 | Ensure nodev option set on /home partition (Automated) | a file has to be edited |
| 1.1.15 | Ensure nodev option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.16 | Ensure nosuid option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.17 | Ensure noexec option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.3.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command |
| 1.4.2 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.5.1 | Ensure core dumps are restricted (Automated) | it also needs file content or a setting that is not a command |
| 1.5.3 | Ensure address space layout randomization (ASLR) is enabled (Automated) | it also needs file content or a setting that is not a command |
| 1.5.4 | Ensure prelink is disabled (Automated) | it removes software, so check that nothing needs it |
| 1.6.1.4 | Ensure SETroubleshoot is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.6.1.5 | Ensure the MCS Translation Service (mcstrans) is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.6.3 | Ensure SELinux or AppArmor are installed (Automated) | it has alternatives or conditions |
| 1.7.1.2 | Ensure local login warning banner is configured properly (Manual) | CIS marks it as Manual |
| 1.7.1.3 | Ensure remote login warning banner is configured properly (Manual) | CIS marks it as Manual |
| 1.7.1.4 | Ensure permissions on /etc/motd are configured (Manual) | CIS marks it as Manual |
| 1.7.1.6 | Ensure permissions on /etc/issue.net are configured (Manual) | CIS marks it as Manual |
| 1.7.2 | Ensure GDM login banner is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual |
| 2.1.11 | Ensure xinetd is not enabled (Automated) | it has alternatives or conditions |
| 2.2.1.1 | Ensure time synchronization is in use (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.2.2 | Ensure X Window System is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.15 | Ensure mail transfer agent is configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.3.1 | Ensure NIS Client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure rsh client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure talk client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure LDAP client is not installed (Automated) | it removes software, so check that nothing needs it |
| 3.1.1 | Ensure IP forwarding is disabled (Automated) | it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.1.2 | Ensure packet redirect sending is disabled (Automated) | it also needs file content or a setting that is not a command |
| 3.2.1 | Ensure source routed packets are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.2.2 | Ensure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.2.3 | Ensure secure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.2.4 | Ensure suspicious packets are logged (Automated) | it also needs file content or a setting that is not a command |
| 3.2.5 | Ensure broadcast ICMP requests are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.2.6 | Ensure bogus ICMP responses are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.2.7 | Ensure Reverse Path Filtering is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.2.8 | Ensure TCP SYN Cookies is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.1 | Ensure IPv6 router advertisements are not accepted (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it |
| 3.3.2 | Ensure IPv6 redirects are not accepted (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 3.4.2 | Ensure /etc/hosts.allow is configured (Automated) | it has a placeholder to fill in |
| 3.6.2 | Ensure default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.6.3 | Ensure loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.6.4 | Ensure outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.6.5 | Ensure firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.7 | Ensure wireless interfaces are disabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.1.12 | Ensure use of privileged commands is collected (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 4.2.1.1 | Ensure rsyslog Service is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.2 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.4 | Ensure rsyslog is configured to send logs to a remote log host (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.5 | Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first |
| 4.2.2.1 | Ensure syslog-ng service is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.2.2 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.2.4 | Ensure syslog-ng is configured to send logs to a remote log host (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.2.5 | Ensure remote syslog-ng messages are only accepted on designated log hosts (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 4.2.3 | Ensure rsyslog or syslog-ng is installed (Automated) | it has alternatives or conditions |
| 5.4.1.1 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.2 | Ensure minimum days between password changes is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.2 | Ensure system accounts are non-login (Automated) | it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.4.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 6.1.6 | Ensure permissions on /etc/shadow.old are configured (Automated) | it has alternatives or conditions |
| 6.2.1 | Ensure password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |

## Not in the scripts (94)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2 | Ensure separate partition exists for /tmp (Automated) | the benchmark gives no command |
| 1.1.6 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.7 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.11 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.12 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.1.13 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.18 | Ensure nodev option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.19 | Ensure nosuid option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.20 | Ensure noexec option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.2.1 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.4.3 | Ensure authentication required for single user mode (Automated) | the benchmark gives no command |
| 1.5.2 | Ensure XD/NX support is enabled (Manual) | the benchmark gives no command |
| 1.6.1.1 | Ensure SELinux is not disabled in bootloader configuration (Automated) | the benchmark gives no command |
| 1.6.1.2 | Ensure the SELinux state is enforcing (Automated) | the benchmark gives no command |
| 1.6.1.3 | Ensure SELinux policy is configured (Automated) | the benchmark gives no command |
| 1.6.1.6 | Ensure no unconfined daemons exist (Automated) | the benchmark gives no command |
| 1.6.2.1 | Ensure AppArmor is not disabled in bootloader configuration (Automated) | the benchmark gives no command |
| 1.7.1.1 | Ensure message of the day is configured properly (Automated) | the benchmark gives no command |
| 2.2.1.2 | Ensure ntp is configured (Automated) | the benchmark gives no command |
| 3.3.3 | Ensure IPv6 is disabled (Manual) | the benchmark gives no command |
| 3.5.1 | Ensure DCCP is disabled (Manual) | the benchmark gives no command |
| 3.5.2 | Ensure SCTP is disabled (Manual) | the benchmark gives no command |
| 3.5.3 | Ensure RDS is disabled (Manual) | the benchmark gives no command |
| 3.5.4 | Ensure TIPC is disabled (Manual) | the benchmark gives no command |
| 4.1.1.1 | Ensure audit log storage size is configured (Manual) | the benchmark gives no command |
| 4.1.1.2 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 4.1.1.3 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 4.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | the benchmark gives no command |
| 4.1.4 | Ensure events that modify date and time information are collected (Automated) | the benchmark gives no command |
| 4.1.5 | Ensure events that modify user/group information are collected (Automated) | the benchmark gives no command |
| 4.1.6 | Ensure events that modify the system's network environment are collected (Automated) | the benchmark gives no command |
| 4.1.7 | Ensure events that modify the system's Mandatory Access Controls are collected (Automated) | the benchmark gives no command |
| 4.1.8 | Ensure login and logout events are collected (Automated) | the benchmark gives no command |
| 4.1.9 | Ensure session initiation information is collected (Automated) | the benchmark gives no command |
| 4.1.10 | Ensure discretionary access control permission modification events are collected (Automated) | the benchmark gives no command |
| 4.1.11 | Ensure unsuccessful unauthorized file access attempts are collected (Automated) | the benchmark gives no command |
| 4.1.13 | Ensure successful file system mounts are collected (Automated) | the benchmark gives no command |
| 4.1.14 | Ensure file deletion events by users are collected (Automated) | the benchmark gives no command |
| 4.1.15 | Ensure changes to system administration scope (sudoers) is collected (Automated) | the benchmark gives no command |
| 4.1.16 | Ensure system administrator actions (sudolog) are collected (Automated) | the benchmark gives no command |
| 4.1.17 | Ensure kernel module loading and unloading is collected (Automated) | the benchmark gives no command |
| 4.1.18 | Ensure the audit configuration is immutable (Automated) | the benchmark gives no command |
| 4.2.1.3 | Ensure rsyslog default file permissions configured (Automated) | the benchmark gives no command |
| 4.2.2.3 | Ensure syslog-ng default file permissions configured (Automated) | the benchmark gives no command |
| 4.3 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 5.2.2 | Ensure SSH Protocol is set to 2 (Automated) | the benchmark gives no command |
| 5.2.3 | Ensure SSH LogLevel is set to INFO (Automated) | the benchmark gives no command |
| 5.2.4 | Ensure SSH X11 forwarding is disabled (Automated) | the benchmark gives no command |
| 5.2.5 | Ensure SSH MaxAuthTries is set to 4 or less (Automated) | the benchmark gives no command |
| 5.2.6 | Ensure SSH IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.2.7 | Ensure SSH HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.2.8 | Ensure SSH root login is disabled (Automated) | the benchmark gives no command |
| 5.2.9 | Ensure SSH PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 5.2.10 | Ensure SSH PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.2.11 | Ensure only approved MAC algorithms are used (Automated) | the benchmark gives no command |
| 5.2.12 | Ensure SSH Idle Timeout Interval is configured (Automated) | the benchmark gives no command |
| 5.2.13 | Ensure SSH LoginGraceTime is set to one minute or less (Automated) | the benchmark gives no command |
| 5.2.14 | Ensure SSH access is limited (Automated) | the benchmark gives no command |
| 5.2.15 | Ensure SSH warning banner is configured (Automated) | the benchmark gives no command |
| 5.3.1 | Ensure password creation requirements are configured (Automated) | the benchmark gives no command |
| 5.3.2 | Ensure lockout for failed password attempts is configured (Automated) | the benchmark gives no command |
| 5.3.3 | Ensure password reuse is limited (Automated) | the benchmark gives no command |
| 5.3.4 | Ensure password hashing algorithm is SHA-512 (Automated) | the benchmark gives no command |
| 5.4.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.4.4 | Ensure default user umask is 027 or more restrictive (Automated) | the benchmark gives no command |
| 5.4.5 | Ensure default user shell timeout is 900 seconds or less (Automated) | the benchmark gives no command |
| 5.5 | Ensure root login is restricted to system console (Manual) | the benchmark gives no command |
| 5.6 | Ensure access to the su command is restricted (Automated) | the benchmark gives no command |
| 6.1.1 | Audit system file permissions (Manual) | the benchmark gives no command |
| 6.1.8 | Ensure no world writable files exist (Automated) | the benchmark gives no command |
| 6.1.9 | Ensure no unowned files or directories exist (Automated) | the benchmark gives no command |
| 6.1.10 | Ensure no ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.11 | Audit SUID executables (Manual) | the benchmark gives no command |
| 6.1.12 | Audit SGID executables (Manual) | the benchmark gives no command |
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
