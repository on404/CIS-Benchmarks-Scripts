# CIS Ubuntu Linux 14.04 LTS Benchmark v2.1.0 (archived)

Working files for the CIS Ubuntu Linux 14.04 LTS Benchmark v2.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Ubuntu_Linux_14.04_LTS_Benchmark_v2.1.0_ARCHIVE.xlsx` | All 220 recommendations with their audit and remediation details |
| `CIS_Ubuntu_Linux_14.04_LTS_Benchmark_v2.1.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ubuntu_linux_14_04_lts_v2.sh` | Shell script: 27 ready to run, 76 to review first |
| `l2_ubuntu_linux_14_04_lts_v2.sh` | Shell script: 2 ready to run, 6 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 182 |
| L1 Server , L2 Workstation | 3 |
| L2 | 35 |

## Requirements

- Ubuntu Linux 14.04 LTS (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ubuntu_linux_14_04_lts_v2.sh --show                 # list the settings and their commands
sudo ./l1_ubuntu_linux_14_04_lts_v2.sh --apply           # run the ready settings
sudo ./l1_ubuntu_linux_14_04_lts_v2.sh --apply --only ID # run one setting, also a review one
./l1_ubuntu_linux_14_04_lts_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ubuntu_linux_14_04_lts_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (81)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of cramfs filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.2 | Ensure mounting of freevxfs filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.3 | Ensure mounting of jffs2 filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.4 | Ensure mounting of hfs filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.5 | Ensure mounting of hfsplus filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.6 | Ensure mounting of udf filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.3 | Ensure nodev option set on /tmp partition (Scored) | a file has to be edited |
| 1.1.4 | Ensure nosuid option set on /tmp partition (Scored) | a file has to be edited |
| 1.1.7 | Ensure nodev option set on /var/tmp partition (Scored) | a file has to be edited |
| 1.1.8 | Ensure nosuid option set on /var/tmp partition (Scored) | a file has to be edited |
| 1.1.9 | Ensure noexec option set on /var/tmp partition (Scored) | a file has to be edited |
| 1.1.13 | Ensure nodev option set on /home partition (Scored) | a file has to be edited |
| 1.1.14 | Ensure nodev option set on /run/shm partition (Scored) | a file has to be edited |
| 1.1.15 | Ensure nosuid option set on /run/shm partition (Scored) | a file has to be edited |
| 1.1.16 | Ensure noexec option set on /run/shm partition (Scored) | a file has to be edited |
| 1.3.2 | Ensure filesystem integrity is regularly checked (Scored) | it also needs file content or a setting that is not a command |
| 1.4.1 | Ensure permissions on bootloader config are configured (Scored) | it has alternatives or conditions |
| 1.4.2 | Ensure bootloader password is set (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.4.3 | Ensure authentication required for single user mode (Scored) | a mistake can block sign-in or start-up |
| 1.5.1 | Ensure core dumps are restricted (Scored) | it also needs file content or a setting that is not a command |
| 1.5.3 | Ensure address space layout randomization (ASLR) is enabled (Scored) | it also needs file content or a setting that is not a command |
| 1.5.4 | Ensure prelink is disabled (Scored) | it removes software, so check that nothing needs it |
| 1.6.1.1 | Ensure SELinux is not disabled in bootloader configuration (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 1.6.2.1 | Ensure AppArmor is not disabled in bootloader configuration (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 1.6.3 | Ensure SELinux or AppArmor are installed (Scored) | it has alternatives or conditions |
| 1.7.1.2 | Ensure local login warning banner is configured properly (Not Scored) | CIS marks it as Manual |
| 1.7.1.3 | Ensure remote login warning banner is configured properly (Not Scored) | CIS marks it as Manual |
| 1.7.1.4 | Ensure permissions on /etc/motd are configured (Not Scored) | CIS marks it as Manual |
| 1.7.1.6 | Ensure permissions on /etc/issue.net are configured (Not Scored) | CIS marks it as Manual |
| 1.7.2 | Ensure GDM login banner is configured (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.1.11 | Ensure openbsd-inetd is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.2.1.1 | Ensure time synchronization is in use (Not Scored) | CIS marks it as Manual; it has alternatives or conditions |
| 2.2.2 | Ensure X Window System is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.2.7 | Ensure NFS and RPC are not enabled (Scored) | it also needs file content or a setting that is not a command |
| 2.2.15 | Ensure mail transfer agent is configured for local-only mode (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.17 | Ensure NIS Server is not enabled (Scored) | part of it is file content or output, not a command |
| 2.3.1 | Ensure NIS Client is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure rsh client is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure talk client is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure LDAP client is not installed (Scored) | it removes software, so check that nothing needs it |
| 3.1.1 | Ensure IP forwarding is disabled (Scored) | it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.1.2 | Ensure packet redirect sending is disabled (Scored) | it also needs file content or a setting that is not a command |
| 3.2.1 | Ensure source routed packets are not accepted (Scored) | it also needs file content or a setting that is not a command |
| 3.2.2 | Ensure ICMP redirects are not accepted (Scored) | it also needs file content or a setting that is not a command |
| 3.2.3 | Ensure secure ICMP redirects are not accepted (Scored) | it also needs file content or a setting that is not a command |
| 3.2.4 | Ensure suspicious packets are logged (Scored) | it also needs file content or a setting that is not a command |
| 3.2.5 | Ensure broadcast ICMP requests are ignored (Scored) | it also needs file content or a setting that is not a command |
| 3.2.6 | Ensure bogus ICMP responses are ignored (Scored) | it also needs file content or a setting that is not a command |
| 3.2.7 | Ensure Reverse Path Filtering is enabled (Scored) | it also needs file content or a setting that is not a command |
| 3.2.8 | Ensure TCP SYN Cookies is enabled (Scored) | it also needs file content or a setting that is not a command |
| 3.3.1 | Ensure IPv6 router advertisements are not accepted (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it |
| 3.3.2 | Ensure IPv6 redirects are not accepted (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 3.3.3 | Ensure IPv6 is disabled (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 3.4.1 | Ensure TCP Wrappers is installed (Scored) | it has a placeholder to fill in |
| 3.4.2 | Ensure /etc/hosts.allow is configured (Scored) | it has a placeholder to fill in |
| 3.6.2 | Ensure default deny firewall policy (Scored) | a firewall change can cut off remote access |
| 3.6.3 | Ensure loopback traffic is configured (Scored) | a firewall change can cut off remote access |
| 3.6.4 | Ensure outbound and established connections are configured (Not Scored) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.6.5 | Ensure firewall rules exist for all open ports (Scored) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.7 | Ensure wireless interfaces are disabled (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.12 | Ensure use of privileged commands is collected (Scored) | a command was rejoined from several lines; it has a placeholder to fill in |
| 4.2.1.2 | Ensure logging is configured (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.4 | Ensure rsyslog is configured to send logs to a remote log host (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.5 | Ensure remote rsyslog messages are only accepted on designated log hosts. (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first |
| 4.2.2.2 | Ensure logging is configured (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.2.4 | Ensure syslog-ng is configured to send logs to a remote log host (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.2.5 | Ensure remote syslog-ng messages are only accepted on designated log hosts (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 4.2.3 | Ensure rsyslog or syslog-ng is installed (Scored) | it has alternatives or conditions |
| 5.3.1 | Ensure password creation requirements are configured (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.3.4 | Ensure password hashing algorithm is SHA-512 (Scored) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.4.1.1 | Ensure password expiration is 365 days or less (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.2 | Ensure minimum days between password changes is 7 or more (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.3 | Ensure password expiration warning days is 7 or more (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.4 | Ensure inactive password lock is 30 days or less (Scored) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.2 | Ensure system accounts are non-login (Scored) | it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.4.3 | Ensure default group for the root account is GID 0 (Scored) | a mistake can block sign-in or start-up |
| 6.1.7 | Ensure permissions on /etc/shadow- are configured (Scored) | it has alternatives or conditions |
| 6.1.9 | Ensure permissions on /etc/gshadow- are configured (Scored) | it has alternatives or conditions |
| 6.2.1 | Ensure password fields are not empty (Scored) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |

## Not in the scripts (110)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2 | Ensure separate partition exists for /tmp (Scored) | the benchmark gives no command |
| 1.1.5 | Ensure separate partition exists for /var (Scored) | the benchmark gives no command |
| 1.1.6 | Ensure separate partition exists for /var/tmp (Scored) | the benchmark gives no command |
| 1.1.10 | Ensure separate partition exists for /var/log (Scored) | the benchmark gives no command |
| 1.1.11 | Ensure separate partition exists for /var/log/audit (Scored) | the benchmark gives no command |
| 1.1.12 | Ensure separate partition exists for /home (Scored) | the benchmark gives no command |
| 1.1.17 | Ensure nodev option set on removable media partitions (Not Scored) | the benchmark gives no command |
| 1.1.18 | Ensure nosuid option set on removable media partitions (Not Scored) | the benchmark gives no command |
| 1.1.19 | Ensure noexec option set on removable media partitions (Not Scored) | the benchmark gives no command |
| 1.1.21 | Disable Automounting (Scored) | the benchmark gives no command |
| 1.2.1 | Ensure package manager repositories are configured (Not Scored) | the benchmark gives no command |
| 1.2.2 | Ensure GPG keys are configured (Not Scored) | the benchmark gives no command |
| 1.5.2 | Ensure XD/NX support is enabled (Not Scored) | the benchmark gives no command |
| 1.6.1.2 | Ensure the SELinux state is enforcing (Scored) | the benchmark gives no command |
| 1.6.1.3 | Ensure SELinux policy is configured (Scored) | the benchmark gives no command |
| 1.6.1.4 | Ensure no unconfined daemons exist (Scored) | the benchmark gives no command |
| 1.7.1.1 | Ensure message of the day is configured properly (Scored) | the benchmark gives no command |
| 1.8 | Ensure updates, patches, and additional security software are installed (Not Scored) | the benchmark gives no command |
| 2.1.1 | Ensure chargen services are not enabled (Scored) | the benchmark gives no command |
| 2.1.2 | Ensure daytime services are not enabled (Scored) | the benchmark gives no command |
| 2.1.3 | Ensure discard services are not enabled (Scored) | the benchmark gives no command |
| 2.1.4 | Ensure echo services are not enabled (Scored) | the benchmark gives no command |
| 2.1.5 | Ensure time services are not enabled (Scored) | the benchmark gives no command |
| 2.1.6 | Ensure rsh server is not enabled (Scored) | the benchmark gives no command |
| 2.1.7 | Ensure talk server is not enabled (Scored) | the benchmark gives no command |
| 2.1.8 | Ensure telnet server is not enabled (Scored) | the benchmark gives no command |
| 2.1.9 | Ensure tftp server is not enabled (Scored) | the benchmark gives no command |
| 2.1.10 | Ensure xinetd is not enabled (Scored) | the benchmark gives no command |
| 2.2.1.2 | Ensure ntp is configured (Scored) | the benchmark gives no command |
| 2.2.1.3 | Ensure chrony is configured (Scored) | the benchmark gives no command |
| 2.2.3 | Ensure Avahi Server is not enabled (Scored) | the benchmark gives no command |
| 2.2.4 | Ensure CUPS is not enabled (Scored) | the benchmark gives no command |
| 2.2.5 | Ensure DHCP Server is not enabled (Scored) | the benchmark gives no command |
| 2.2.9 | Ensure FTP Server is not enabled (Scored) | the benchmark gives no command |
| 2.2.11 | Ensure IMAP and POP3 server is not enabled (Scored) | the benchmark gives no command |
| 2.2.12 | Ensure Samba is not enabled (Scored) | the benchmark gives no command |
| 2.2.13 | Ensure HTTP Proxy Server is not enabled (Scored) | the benchmark gives no command |
| 2.2.16 | Ensure rsync service is not enabled (Scored) | the benchmark gives no command |
| 3.5.1 | Ensure DCCP is disabled (Not Scored) | the benchmark gives no command |
| 3.5.2 | Ensure SCTP is disabled (Not Scored) | the benchmark gives no command |
| 3.5.3 | Ensure RDS is disabled (Not Scored) | the benchmark gives no command |
| 3.5.4 | Ensure TIPC is disabled (Not Scored) | the benchmark gives no command |
| 4.1.1.1 | Ensure audit log storage size is configured (Not Scored) | the benchmark gives no command |
| 4.1.1.2 | Ensure system is disabled when audit logs are full (Scored) | the benchmark gives no command |
| 4.1.1.3 | Ensure audit logs are not automatically deleted (Scored) | the benchmark gives no command |
| 4.1.4 | Ensure events that modify date and time information are collected (Scored) | the benchmark gives no command |
| 4.1.5 | Ensure events that modify user/group information are collected (Scored) | the benchmark gives no command |
| 4.1.6 | Ensure events that modify the system's network environment are collected (Scored) | the benchmark gives no command |
| 4.1.7 | Ensure events that modify the system's Mandatory Access Controls are collected (Scored) | the benchmark gives no command |
| 4.1.8 | Ensure login and logout events are collected (Scored) | the benchmark gives no command |
| 4.1.9 | Ensure session initiation information is collected (Scored) | the benchmark gives no command |
| 4.1.10 | Ensure discretionary access control permission modification events are collected (Scored) | the benchmark gives no command |
| 4.1.11 | Ensure unsuccessful unauthorized file access attempts are collected (Scored) | the benchmark gives no command |
| 4.1.13 | Ensure successful file system mounts are collected (Scored) | the benchmark gives no command |
| 4.1.14 | Ensure file deletion events by users are collected (Scored) | the benchmark gives no command |
| 4.1.15 | Ensure changes to system administration scope (sudoers) is collected (Scored) | the benchmark gives no command |
| 4.1.16 | Ensure system administrator actions (sudolog) are collected (Scored) | the benchmark gives no command |
| 4.1.17 | Ensure kernel module loading and unloading is collected (Scored) | the benchmark gives no command |
| 4.1.18 | Ensure the audit configuration is immutable (Scored) | the benchmark gives no command |
| 4.2.1.1 | Ensure rsyslog Service is enabled (Scored) | the benchmark gives no command |
| 4.2.1.3 | Ensure rsyslog default file permissions configured (Scored) | the benchmark gives no command |
| 4.2.2.3 | Ensure syslog-ng default file permissions configured (Scored) | the benchmark gives no command |
| 4.3 | Ensure logrotate is configured (Not Scored) | the benchmark gives no command |
| 5.1.1 | Ensure cron daemon is enabled (Scored) | the benchmark gives no command |
| 5.2.2 | Ensure SSH Protocol is set to 2 (Scored) | the benchmark gives no command |
| 5.2.3 | Ensure SSH LogLevel is set to INFO (Scored) | the benchmark gives no command |
| 5.2.4 | Ensure SSH X11 forwarding is disabled (Scored) | the benchmark gives no command |
| 5.2.5 | Ensure SSH MaxAuthTries is set to 4 or less (Scored) | the benchmark gives no command |
| 5.2.6 | Ensure SSH IgnoreRhosts is enabled (Scored) | the benchmark gives no command |
| 5.2.7 | Ensure SSH HostbasedAuthentication is disabled (Scored) | the benchmark gives no command |
| 5.2.8 | Ensure SSH root login is disabled (Scored) | the benchmark gives no command |
| 5.2.9 | Ensure SSH PermitEmptyPasswords is disabled (Scored) | the benchmark gives no command |
| 5.2.10 | Ensure SSH PermitUserEnvironment is disabled (Scored) | the benchmark gives no command |
| 5.2.11 | Ensure only approved MAC algorithms are used (Scored) | the benchmark gives no command |
| 5.2.12 | Ensure SSH Idle Timeout Interval is configured (Scored) | the benchmark gives no command |
| 5.2.13 | Ensure SSH LoginGraceTime is set to one minute or less (Scored) | the benchmark gives no command |
| 5.2.14 | Ensure SSH access is limited (Scored) | the benchmark gives no command |
| 5.2.15 | Ensure SSH warning banner is configured (Scored) | the benchmark gives no command |
| 5.3.2 | Ensure lockout for failed password attempts is configured (Scored) | the benchmark gives no command |
| 5.3.3 | Ensure password reuse is limited (Scored) | the benchmark gives no command |
| 5.4.1.5 | Ensure all users last password change date is in the past (Scored) | the benchmark gives no command |
| 5.4.4 | Ensure default user umask is 027 or more restrictive (Scored) | the benchmark gives no command |
| 5.4.5 | Ensure default user shell timeout is 900 seconds or less (Scored) | the benchmark gives no command |
| 5.5 | Ensure root login is restricted to system console (Not Scored) | the benchmark gives no command |
| 5.6 | Ensure access to the su command is restricted (Scored) | the benchmark gives no command |
| 6.1.1 | Audit system file permissions (Not Scored) | the benchmark gives no command |
| 6.1.10 | Ensure no world writable files exist (Scored) | the benchmark gives no command |
| 6.1.11 | Ensure no unowned files or directories exist (Scored) | the benchmark gives no command |
| 6.1.12 | Ensure no ungrouped files or directories exist (Scored) | the benchmark gives no command |
| 6.1.13 | Audit SUID executables (Not Scored) | the benchmark gives no command |
| 6.1.14 | Audit SGID executables (Not Scored) | the benchmark gives no command |
| 6.2.2 | Ensure no legacy "+" entries exist in /etc/passwd (Scored) | the benchmark gives no command |
| 6.2.3 | Ensure no legacy "+" entries exist in /etc/shadow (Scored) | the benchmark gives no command |
| 6.2.4 | Ensure no legacy "+" entries exist in /etc/group (Scored) | the benchmark gives no command |
| 6.2.5 | Ensure root is the only UID 0 account (Scored) | the benchmark gives no command |
| 6.2.6 | Ensure root PATH Integrity (Scored) | the benchmark gives no command |
| 6.2.7 | Ensure all users' home directories exist (Scored) | the benchmark gives no command |
| 6.2.8 | Ensure users' home directories permissions are 750 or more restrictive (Scored) | the benchmark gives no command |
| 6.2.9 | Ensure users own their home directories (Scored) | the benchmark gives no command |
| 6.2.10 | Ensure users' dot files are not group or world writable (Scored) | the benchmark gives no command |
| 6.2.11 | Ensure no users have .forward files (Scored) | the benchmark gives no command |
| 6.2.12 | Ensure no users have .netrc files (Scored) | the benchmark gives no command |
| 6.2.13 | Ensure users' .netrc Files are not group or world accessible (Scored) | the benchmark gives no command |
| 6.2.14 | Ensure no users have .rhosts files (Scored) | the benchmark gives no command |
| 6.2.15 | Ensure all groups in /etc/passwd exist in /etc/group (Scored) | the benchmark gives no command |
| 6.2.16 | Ensure no duplicate UIDs exist (Scored) | the benchmark gives no command |
| 6.2.17 | Ensure no duplicate GIDs exist (Scored) | the benchmark gives no command |
| 6.2.18 | Ensure no duplicate user names exist (Scored) | the benchmark gives no command |
| 6.2.19 | Ensure no duplicate group names exist (Scored) | the benchmark gives no command |
| 6.2.20 | Ensure shadow group is empty (Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
