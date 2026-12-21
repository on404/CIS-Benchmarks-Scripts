# CIS SUSE Linux Enterprise 12 Benchmark v3.0.0 (archived)

Working files for the CIS SUSE Linux Enterprise 12 Benchmark v3.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_SUSE_Linux_Enterprise_12_Benchmark_v3.0.0_ARCHIVE.xlsx` | All 214 recommendations with their audit and remediation details |
| `CIS_SUSE_Linux_Enterprise_12_Benchmark_v3.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_suse_linux_enterprise_12_v3.sh` | Shell script: 24 ready to run, 96 to review first |
| `l2_suse_linux_enterprise_12_v3.sh` | Shell script: 4 ready to run, 7 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 176 |
| L1 Server , L2 Workstation | 3 |
| L1 Workstation , L2 Server | 1 |
| L2 | 34 |

## Requirements

- SUSE Linux Enterprise 12 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_suse_linux_enterprise_12_v3.sh --show                 # list the settings and their commands
sudo ./l1_suse_linux_enterprise_12_v3.sh --apply           # run the ready settings
sudo ./l1_suse_linux_enterprise_12_v3.sh --apply --only ID # run one setting, also a review one
./l1_suse_linux_enterprise_12_v3.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_suse_linux_enterprise_12_v3.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (101)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of squashfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.2 | Ensure mounting of udf filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.2 | Ensure /tmp is configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited; it comes with an example to adapt |
| 1.1.3 | Ensure noexec option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.4 | Ensure nodev option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.5 | Ensure nosuid option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.6 | Ensure /dev/shm is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.7 | Ensure noexec option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.8 | Ensure nodev option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.9 | Ensure nosuid option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.12 | Ensure noexec option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.13 | Ensure nodev option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.14 | Ensure nosuid option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.18 | Ensure nodev option set on /home partition (Automated) | a file has to be edited |
| 1.3.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.4.1 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.5.1 | Ensure core dumps are restricted (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.5.3 | Ensure address space layout randomization (ASLR) is enabled (Automated) | it also needs file content or a setting that is not a command |
| 1.5.4 | Ensure prelink is disabled (Automated) | it removes software, so check that nothing needs it |
| 1.6.1.2 | Ensure AppArmor is enabled in the bootloader configuration (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.6.1.3 | Ensure all AppArmor Profiles are in enforce or complain mode (Automated) | it has alternatives or conditions |
| 1.7.1.1 | Ensure message of the day is configured properly (Automated) | it has alternatives or conditions; a file has to be edited |
| 1.8 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual |
| 1.9 | Ensure GDM is removed or login is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.1 | Ensure xinetd is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.1.1 | Ensure time synchronization is in use (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 2.2.1.2 | Ensure systemd-timesyncd is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it removes software, so check that nothing needs it |
| 2.2.1.3 | Ensure chrony is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it removes software, so check that nothing needs it |
| 2.2.1.4 | Ensure ntp is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it removes software, so check that nothing needs it |
| 2.2.2 | Ensure X11 Server components are not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.3 | Ensure Avahi Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.4 | Ensure CUPS is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.5 | Ensure DHCP Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.6 | Ensure LDAP server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.7 | Ensure DNS Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.8 | Ensure FTP Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.9 | Ensure HTTP server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.10 | Ensure IMAP and POP3 server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.11 | Ensure Samba is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.12 | Ensure HTTP Proxy Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.13 | Ensure net-snmp is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.14 | Ensure NIS server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.15 | Ensure telnet-server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.16 | Ensure nfs-utils is not installed or the nfs-server service is masked (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.17 | Ensure rpcbind is not installed or the rpcbind services are masked (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.18 | Ensure rsync is not installed or the rsyncd service is masked (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.19 | Ensure mail transfer agent is configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.3.1 | Ensure NIS Client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure rsh client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure talk client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure LDAP client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.4 | Ensure nonessential services are removed or masked (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes software, so check that nothing needs it |
| 3.1.1 | Disable IPv6 (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 3.1.2 | Ensure wireless interfaces are disabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.2.1 | Ensure IP forwarding is disabled (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.2.2 | Ensure packet redirect sending is disabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.1 | Ensure source routed packets are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 3.3.2 | Ensure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 3.3.3 | Ensure secure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.3.4 | Ensure suspicious packets are logged (Automated) | it also needs file content or a setting that is not a command |
| 3.3.5 | Ensure broadcast ICMP requests are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.3.6 | Ensure bogus ICMP responses are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.3.7 | Ensure Reverse Path Filtering is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.8 | Ensure TCP SYN Cookies is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.9 | Ensure IPv6 router advertisements are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; computers that get their IPv6 address automatically can lose it |
| 3.5.2.1 | Ensure loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.5.2.2 | Ensure outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.2.3 | Ensure firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5.2.4 | Ensure default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.5.3.1 | Ensure IPv6 loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.5.3.2 | Ensure IPv6 outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.3.3 | Ensure IPv6 firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5.3.4 | Ensure IPv6 default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 4.1.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.2.4 | Ensure audit_backlog_limit is sufficient (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.11 | Ensure use of privileged commands is collected (Automated) | it has a placeholder to fill in |
| 4.2.1.4 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.5 | Ensure rsyslog is configured to send logs to a remote log host (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.6 | Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first |
| 5.2.1 | Ensure cron daemon is enabled and running (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.2 | Ensure permissions on /etc/crontab are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.3 | Ensure permissions on /etc/cron.hourly are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.4 | Ensure permissions on /etc/cron.daily are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.5 | Ensure permissions on /etc/cron.weekly are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.6 | Ensure permissions on /etc/cron.monthly are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.7 | Ensure permissions on /etc/cron.d are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.8 | Ensure cron is restricted to authorized users (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.9 | Ensure at is restricted to authorized users (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.4.1 | Ensure password creation requirements are configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 5.4.3 | Ensure password reuse is limited (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 5.5.1.1 | Ensure password hashing algorithm is SHA-512 (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.5.1.2 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.3 | Ensure minimum days between password changes is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.4 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.5 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.2 | Ensure system accounts are secured (Automated) | it has a placeholder to fill in; the next step depends on what the command shows; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.5.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 5.7 | Ensure access to the su command is restricted (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 6.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |

## Not in the scripts (86)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.10 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.11 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.15 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.16 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.1.17 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.19 | Ensure noexec option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.20 | Ensure nodev option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.21 | Ensure nosuid option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.2.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.2.3 | Ensure gpgcheck is globally activated (Automated) | the benchmark gives no command |
| 1.4.3 | Ensure authentication required for single user mode (Automated) | the benchmark gives no command |
| 1.5.2 | Ensure XD/NX support is enabled (Manual) | the benchmark gives no command |
| 3.4.1 | Ensure DCCP is disabled (Automated) | the benchmark gives no command |
| 3.4.2 | Ensure SCTP is disabled (Automated) | the benchmark gives no command |
| 4.1.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 4.1.2.2 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 4.1.2.3 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 4.1.3 | Ensure events that modify date and time information are collected (Automated) | the benchmark gives no command |
| 4.1.4 | Ensure events that modify user/group information are collected (Automated) | the benchmark gives no command |
| 4.1.5 | Ensure events that modify the system's network environment are collected (Automated) | the benchmark gives no command |
| 4.1.6 | Ensure events that modify the system's Mandatory Access Controls are collected (Automated) | the benchmark gives no command |
| 4.1.7 | Ensure login and logout events are collected (Automated) | the benchmark gives no command |
| 4.1.8 | Ensure session initiation information is collected (Automated) | the benchmark gives no command |
| 4.1.9 | Ensure discretionary access control permission modification events are collected (Automated) | the benchmark gives no command |
| 4.1.10 | Ensure unsuccessful unauthorized file access attempts are collected (Automated) | the benchmark gives no command |
| 4.1.12 | Ensure successful file system mounts are collected (Automated) | the benchmark gives no command |
| 4.1.13 | Ensure file deletion events by users are collected (Automated) | the benchmark gives no command |
| 4.1.14 | Ensure changes to system administration scope (sudoers) is collected (Automated) | the benchmark gives no command |
| 4.1.15 | Ensure system administrator command executions (sudo) are collected (Automated) | the benchmark gives no command |
| 4.1.16 | Ensure kernel module loading and unloading is collected (Automated) | the benchmark gives no command |
| 4.1.17 | Ensure the audit configuration is immutable (Automated) | the benchmark gives no command |
| 4.2.1.3 | Ensure rsyslog default file permissions configured (Automated) | the benchmark gives no command |
| 4.2.2.1 | Ensure journald is configured to send logs to rsyslog (Automated) | the benchmark gives no command |
| 4.2.2.2 | Ensure journald is configured to compress large log files (Automated) | the benchmark gives no command |
| 4.2.2.3 | Ensure journald is configured to write logfiles to persistent disk (Automated) | the benchmark gives no command |
| 4.2.4 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 5.1.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 5.1.3 | Ensure sudo log file exists (Automated) | the benchmark gives no command |
| 5.3.4 | Ensure SSH Protocol is set to 2 (Automated) | the benchmark gives no command |
| 5.3.5 | Ensure SSH access is limited (Automated) | the benchmark gives no command |
| 5.3.6 | Ensure SSH LogLevel is appropriate (Automated) | the benchmark gives no command |
| 5.3.7 | Ensure SSH X11 forwarding is disabled (Automated) | the benchmark gives no command |
| 5.3.8 | Ensure SSH MaxAuthTries is set to 4 or less (Automated) | the benchmark gives no command |
| 5.3.9 | Ensure SSH IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.3.10 | Ensure SSH HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.3.11 | Ensure SSH root login is disabled (Automated) | the benchmark gives no command |
| 5.3.12 | Ensure SSH PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 5.3.13 | Ensure SSH PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.3.14 | Ensure only strong Ciphers are used (Automated) | the benchmark gives no command |
| 5.3.15 | Ensure only strong MAC algorithms are used (Automated) | the benchmark gives no command |
| 5.3.16 | Ensure only strong Key Exchange algorithms are used (Automated) | the benchmark gives no command |
| 5.3.17 | Ensure SSH Idle Timeout Interval is configured (Automated) | the benchmark gives no command |
| 5.3.18 | Ensure SSH LoginGraceTime is set to one minute or less (Automated) | the benchmark gives no command |
| 5.3.19 | Ensure SSH warning banner is configured (Automated) | the benchmark gives no command |
| 5.3.20 | Ensure SSH PAM is enabled (Automated) | the benchmark gives no command |
| 5.3.21 | Ensure SSH AllowTcpForwarding is disabled (Automated) | the benchmark gives no command |
| 5.3.22 | Ensure SSH MaxStartups is configured (Automated) | the benchmark gives no command |
| 5.3.23 | Ensure SSH MaxSessions is limited (Automated) | the benchmark gives no command |
| 5.4.2 | Ensure lockout for failed password attempts is configured (Automated) | the benchmark gives no command |
| 5.5.1.6 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.5.4 | Ensure default user shell timeout is configured (Automated) | the benchmark gives no command |
| 5.5.5 | Ensure default user umask is configured (Automated) | the benchmark gives no command |
| 5.6 | Ensure root login is restricted to system console (Manual) | the benchmark gives no command |
| 6.1.1 | Audit system file permissions (Manual) | the benchmark gives no command |
| 6.1.8 | Ensure no world writable files exist (Automated) | the benchmark gives no command |
| 6.1.9 | Ensure no unowned files or directories exist (Automated) | the benchmark gives no command |
| 6.1.10 | Ensure no ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.11 | Audit SUID executables (Manual) | the benchmark gives no command |
| 6.1.12 | Audit SGID executables (Manual) | the benchmark gives no command |
| 6.2.3 | Ensure root is the only UID 0 account (Automated) | the benchmark gives no command |
| 6.2.4 | Ensure root PATH Integrity (Automated) | the benchmark gives no command |
| 6.2.5 | Ensure all users' home directories exist (Automated) | the benchmark gives no command |
| 6.2.6 | Ensure users' home directories permissions are 750 or more restrictive (Automated) | the benchmark gives no command |
| 6.2.7 | Ensure users own their home directories (Automated) | the benchmark gives no command |
| 6.2.8 | Ensure users' dot files are not group or world writable (Automated) | the benchmark gives no command |
| 6.2.9 | Ensure no users have .forward files (Automated) | the benchmark gives no command |
| 6.2.10 | Ensure no users have .netrc files (Automated) | the benchmark gives no command |
| 6.2.11 | Ensure users' .netrc Files are not group or world accessible (Automated) | the benchmark gives no command |
| 6.2.12 | Ensure no users have .rhosts files (Automated) | the benchmark gives no command |
| 6.2.13 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.14 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.15 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.16 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.17 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 6.2.18 | Ensure shadow group is empty (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
