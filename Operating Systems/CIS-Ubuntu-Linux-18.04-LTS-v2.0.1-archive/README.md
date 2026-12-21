# CIS Ubuntu Linux 18.04 LTS Benchmark v2.0.1 (archived)

Working files for the CIS Ubuntu Linux 18.04 LTS Benchmark v2.0.1 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Ubuntu_Linux_18.04_LTS_Benchmark_v2.0.1_ARCHIVE.xlsx` | All 241 recommendations with their audit and remediation details |
| `CIS_Ubuntu_Linux_18.04_LTS_Benchmark_v2.0.1_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ubuntu_linux_18_04_lts_v2.sh` | Shell script: 40 ready to run, 97 to review first |
| `l2_ubuntu_linux_18_04_lts_v2.sh` | Shell script: 3 ready to run, 8 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 200 |
| L1 Server , L2 Workstation | 4 |
| L1 Workstation , L2 Server | 1 |
| L2 | 36 |

## Requirements

- Ubuntu Linux 18.04 LTS (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ubuntu_linux_18_04_lts_v2.sh --show                 # list the settings and their commands
sudo ./l1_ubuntu_linux_18_04_lts_v2.sh --apply           # run the ready settings
sudo ./l1_ubuntu_linux_18_04_lts_v2.sh --apply --only ID # run one setting, also a review one
./l1_ubuntu_linux_18_04_lts_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ubuntu_linux_18_04_lts_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (102)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of cramfs filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.3 | Ensure mounting of jffs2 filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.4 | Ensure mounting of hfs filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.5 | Ensure mounting of hfsplus filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.6 | Ensure mounting of squashfs filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.7 | Ensure mounting of udf filesystems is disabled (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.8 | Ensure mounting of FAT filesystems is limited (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.2 | Ensure /tmp is configured (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.3 | Ensure nodev option set on /tmp partition (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.4 | Ensure nosuid option set on /tmp partition (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.5 | Ensure noexec option set on /tmp partition (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.8 | Ensure nodev option set on /var/tmp partition (Scored) | a file has to be edited |
| 1.1.9 | Ensure nosuid option set on /var/tmp partition (Scored) | a file has to be edited |
| 1.1.10 | Ensure noexec option set on /var/tmp partition (Scored) | a file has to be edited |
| 1.1.14 | Ensure nodev option set on /home partition (Scored) | a file has to be edited |
| 1.1.15 | Ensure nodev option set on /dev/shm partition (Scored) | a file has to be edited |
| 1.1.16 | Ensure nosuid option set on /dev/shm partition (Scored) | a file has to be edited |
| 1.1.17 | Ensure noexec option set on /dev/shm partition (Scored) | a file has to be edited |
| 1.1.22 | Disable Automounting (Scored) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.3.1 | Ensure sudo is installed (Scored) | it has alternatives or conditions |
| 1.4.2 | Ensure filesystem integrity is regularly checked (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.5.1 | Ensure permissions on bootloader config are configured (Scored) | it has alternatives or conditions |
| 1.5.2 | Ensure bootloader password is set (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 1.5.3 | Ensure authentication required for single user mode (Scored) | a mistake can block sign-in or start-up |
| 1.6.2 | Ensure address space layout randomization (ASLR) is enabled (Scored) | it also needs file content or a setting that is not a command |
| 1.6.3 | Ensure prelink is disabled (Scored) | it removes software, so check that nothing needs it |
| 1.6.4 | Ensure core dumps are restricted (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.7.1.2 | Ensure AppArmor is enabled in the bootloader configuration (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 1.7.1.3 | Ensure all AppArmor Profiles are in enforce or complain mode (Scored) | it has alternatives or conditions |
| 1.8.1.1 | Ensure message of the day is configured properly (Scored) | it has alternatives or conditions; a file has to be edited |
| 1.9 | Ensure updates, patches, and additional security software are installed (Not Scored) | CIS marks it as Manual; it has alternatives or conditions |
| 2.1.1 | Ensure xinetd is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.1.2 | Ensure openbsd-inetd is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.2.1.2 | Ensure systemd-timesyncd is configured (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.2 | Ensure X Window System is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.2.4 | Ensure CUPS is not enabled (Scored) | it has alternatives or conditions |
| 2.2.5 | Ensure DHCP Server is not enabled (Scored) | it has alternatives or conditions |
| 2.2.6 | Ensure LDAP server is not enabled (Scored) | it has alternatives or conditions |
| 2.2.11 | Ensure email services are not enabled (Scored) | it has alternatives or conditions |
| 2.2.15 | Ensure mail transfer agent is configured for local-only mode (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.3.1 | Ensure NIS Client is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure rsh client is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure talk client is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed (Scored) | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure LDAP client is not installed (Scored) | it removes software, so check that nothing needs it |
| 3.1.1 | Ensure packet redirect sending is disabled (Scored) | it also needs file content or a setting that is not a command |
| 3.1.2 | Ensure IP forwarding is disabled (Scored) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.2.1 | Ensure source routed packets are not accepted (Scored) | it also needs file content or a setting that is not a command |
| 3.2.2 | Ensure ICMP redirects are not accepted (Scored) | it also needs file content or a setting that is not a command |
| 3.2.3 | Ensure secure ICMP redirects are not accepted (Scored) | it also needs file content or a setting that is not a command |
| 3.2.4 | Ensure suspicious packets are logged (Scored) | it also needs file content or a setting that is not a command |
| 3.2.5 | Ensure broadcast ICMP requests are ignored (Scored) | it also needs file content or a setting that is not a command |
| 3.2.6 | Ensure bogus ICMP responses are ignored (Scored) | it also needs file content or a setting that is not a command |
| 3.2.7 | Ensure Reverse Path Filtering is enabled (Scored) | it also needs file content or a setting that is not a command |
| 3.2.8 | Ensure TCP SYN Cookies is enabled (Scored) | it also needs file content or a setting that is not a command |
| 3.2.9 | Ensure IPv6 router advertisements are not accepted (Scored) | it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it |
| 3.3.1 | Ensure TCP Wrappers is installed (Not Scored) | CIS marks it as Manual |
| 3.3.2 | Ensure /etc/hosts.allow is configured (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.3.3 | Ensure /etc/hosts.deny is configured (Not Scored) | CIS marks it as Manual |
| 3.5.1.1 | Ensure a Firewall package is installed (Scored) | it has alternatives or conditions |
| 3.5.2.1 | Ensure ufw service is enabled (Scored) | a firewall change can cut off remote access |
| 3.5.2.2 | Ensure default deny firewall policy (Scored) | a firewall change can cut off remote access |
| 3.5.2.3 | Ensure loopback traffic is configured (Scored) | a firewall change can cut off remote access |
| 3.5.2.4 | Ensure outbound connections are configured (Not Scored) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.2.5 | Ensure firewall rules exist for all open ports (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5.3.1 | Ensure iptables are flushed (Not Scored) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.3.2 | Ensure a table exists (Scored) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.3.3 | Ensure base chains exist (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.3.4 | Ensure loopback traffic is configured (Scored) | a firewall change can cut off remote access |
| 3.5.3.5 | Ensure outbound and established connections are configured (Not Scored) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.3.6 | Ensure default deny firewall policy (Scored) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.3.7 | Ensure nftables service is enabled (Scored) | a firewall change can cut off remote access |
| 3.5.3.8 | Ensure nftables rules are permanent (Scored) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 3.5.4.1.1 | Ensure default deny firewall policy (Scored) | a firewall change can cut off remote access |
| 3.5.4.1.2 | Ensure loopback traffic is configured (Scored) | a firewall change can cut off remote access |
| 3.5.4.1.3 | Ensure outbound and established connections are configured (Not Scored) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.4.1.4 | Ensure firewall rules exist for all open ports (Scored) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5.4.2.1 | Ensure IPv6 default deny firewall policy (Scored) | a firewall change can cut off remote access |
| 3.5.4.2.2 | Ensure IPv6 loopback traffic is configured (Scored) | a firewall change can cut off remote access |
| 3.5.4.2.3 | Ensure IPv6 outbound and established connections are configured (Not Scored) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.4.2.4 | Ensure IPv6 firewall rules exist for all open ports (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.6 | Ensure wireless interfaces are disabled (Scored) | it turns off Wi-Fi |
| 3.7 | Disable IPv6 (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.1.4 | Ensure audit_backlog_limit is sufficient (Scored) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.11 | Ensure use of privileged commands is collected (Scored) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 4.2.1.3 | Ensure logging is configured (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.5 | Ensure rsyslog is configured to send logs to a remote log host (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 4.2.1.6 | Ensure remote rsyslog messages are only accepted on designated log hosts. (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first |
| 4.2.3 | Ensure permissions on all logfiles are configured (Scored) | a command was rejoined from several lines |
| 5.1.1 | Ensure cron daemon is enabled (Scored) | it has alternatives or conditions |
| 5.3.1 | Ensure password creation requirements are configured (Scored) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 5.3.4 | Ensure password hashing algorithm is SHA-512 (Scored) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.4.1.1 | Ensure password expiration is 365 days or less (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.2 | Ensure minimum days between password changes is configured (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.3 | Ensure password expiration warning days is 7 or more (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.1.4 | Ensure inactive password lock is 30 days or less (Scored) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.2 | Ensure system accounts are secured (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 5.4.3 | Ensure default group for the root account is GID 0 (Scored) | a mistake can block sign-in or start-up |
| 5.6 | Ensure access to the su command is restricted (Scored) | it also needs file content or a setting that is not a command |
| 6.1.3 | Ensure permissions on /etc/gshadow- are configured (Scored) | it has alternatives or conditions |
| 6.2.1 | Ensure password fields are not empty (Scored) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |

## Not in the scripts (96)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.2 | Ensure mounting of freevxfs filesystems is disabled (Scored) | the benchmark gives no command |
| 1.1.6 | Ensure separate partition exists for /var (Scored) | the benchmark gives no command |
| 1.1.7 | Ensure separate partition exists for /var/tmp (Scored) | the benchmark gives no command |
| 1.1.11 | Ensure separate partition exists for /var/log (Scored) | the benchmark gives no command |
| 1.1.12 | Ensure separate partition exists for /var/log/audit (Scored) | the benchmark gives no command |
| 1.1.13 | Ensure separate partition exists for /home (Scored) | the benchmark gives no command |
| 1.1.18 | Ensure nodev option set on removable media partitions (Not Scored) | the benchmark gives no command |
| 1.1.19 | Ensure nosuid option set on removable media partitions (Not Scored) | the benchmark gives no command |
| 1.1.20 | Ensure noexec option set on removable media partitions (Not Scored) | the benchmark gives no command |
| 1.1.23 | Disable USB Storage (Scored) | the benchmark gives no command |
| 1.2.1 | Ensure package manager repositories are configured (Not Scored) | the benchmark gives no command |
| 1.2.2 | Ensure GPG keys are configured (Not Scored) | the benchmark gives no command |
| 1.3.2 | Ensure sudo commands use pty (Scored) | the benchmark gives no command |
| 1.3.3 | Ensure sudo log file exists (Scored) | the benchmark gives no command |
| 1.5.4 | Ensure interactive boot is not enabled (Not Scored) | the benchmark gives no command |
| 1.6.1 | Ensure XD/NX support is enabled (Scored) | the benchmark gives no command |
| 1.8.2 | Ensure GDM login banner is configured (Scored) | the benchmark gives no command |
| 2.2.1.3 | Ensure chrony is configured (Scored) | the benchmark gives no command |
| 2.2.1.4 | Ensure ntp is configured (Scored) | the benchmark gives no command |
| 3.4.1 | Ensure DCCP is disabled (Scored) | the benchmark gives no command |
| 3.4.2 | Ensure SCTP is disabled (Scored) | the benchmark gives no command |
| 3.4.3 | Ensure RDS is disabled (Scored) | the benchmark gives no command |
| 3.4.4 | Ensure TIPC is disabled (Scored) | the benchmark gives no command |
| 4.1.2.1 | Ensure audit log storage size is configured (Scored) | the benchmark gives no command |
| 4.1.2.2 | Ensure audit logs are not automatically deleted (Scored) | the benchmark gives no command |
| 4.1.2.3 | Ensure system is disabled when audit logs are full (Scored) | the benchmark gives no command |
| 4.1.3 | Ensure events that modify date and time information are collected (Scored) | the benchmark gives no command |
| 4.1.4 | Ensure events that modify user/group information are collected (Scored) | the benchmark gives no command |
| 4.1.5 | Ensure events that modify the system's network environment are collected (Scored) | the benchmark gives no command |
| 4.1.6 | Ensure events that modify the system's Mandatory Access Controls are collected (Scored) | the benchmark gives no command |
| 4.1.7 | Ensure login and logout events are collected (Scored) | the benchmark gives no command |
| 4.1.8 | Ensure session initiation information is collected (Scored) | the benchmark gives no command |
| 4.1.9 | Ensure discretionary access control permission modification events are collected (Scored) | the benchmark gives no command |
| 4.1.10 | Ensure unsuccessful unauthorized file access attempts are collected (Scored) | the benchmark gives no command |
| 4.1.12 | Ensure successful file system mounts are collected (Scored) | the benchmark gives no command |
| 4.1.13 | Ensure file deletion events by users are collected (Scored) | the benchmark gives no command |
| 4.1.14 | Ensure changes to system administration scope (sudoers) is collected (Scored) | the benchmark gives no command |
| 4.1.15 | Ensure system administrator actions (sudolog) are collected (Scored) | the benchmark gives no command |
| 4.1.16 | Ensure kernel module loading and unloading is collected (Scored) | the benchmark gives no command |
| 4.1.17 | Ensure the audit configuration is immutable (Scored) | the benchmark gives no command |
| 4.2.1.4 | Ensure rsyslog default file permissions configured (Scored) | the benchmark gives no command |
| 4.2.2.1 | Ensure journald is configured to send logs to rsyslog (Scored) | the benchmark gives no command |
| 4.2.2.2 | Ensure journald is configured to compress large log files (Scored) | the benchmark gives no command |
| 4.2.2.3 | Ensure journald is configured to write logfiles to persistent disk (Scored) | the benchmark gives no command |
| 4.3 | Ensure logrotate is configured (Not Scored) | the benchmark gives no command |
| 5.2.4 | Ensure SSH Protocol is not set to 1 (Scored) | the benchmark gives no command |
| 5.2.5 | Ensure SSH LogLevel is appropriate (Scored) | the benchmark gives no command |
| 5.2.6 | Ensure SSH X11 forwarding is disabled (Scored) | the benchmark gives no command |
| 5.2.7 | Ensure SSH MaxAuthTries is set to 4 or less (Scored) | the benchmark gives no command |
| 5.2.8 | Ensure SSH IgnoreRhosts is enabled (Scored) | the benchmark gives no command |
| 5.2.9 | Ensure SSH HostbasedAuthentication is disabled (Scored) | the benchmark gives no command |
| 5.2.10 | Ensure SSH root login is disabled (Scored) | the benchmark gives no command |
| 5.2.11 | Ensure SSH PermitEmptyPasswords is disabled (Scored) | the benchmark gives no command |
| 5.2.12 | Ensure SSH PermitUserEnvironment is disabled (Scored) | the benchmark gives no command |
| 5.2.13 | Ensure only strong Ciphers are used (Scored) | the benchmark gives no command |
| 5.2.14 | Ensure only strong MAC algorithms are used (Scored) | the benchmark gives no command |
| 5.2.15 | Ensure only strong Key Exchange algorithms are used (Scored) | the benchmark gives no command |
| 5.2.16 | Ensure SSH Idle Timeout Interval is configured (Scored) | the benchmark gives no command |
| 5.2.17 | Ensure SSH LoginGraceTime is set to one minute or less (Scored) | the benchmark gives no command |
| 5.2.18 | Ensure SSH access is limited (Scored) | the benchmark gives no command |
| 5.2.19 | Ensure SSH warning banner is configured (Scored) | the benchmark gives no command |
| 5.2.20 | Ensure SSH PAM is enabled (Scored) | the benchmark gives no command |
| 5.2.21 | Ensure SSH AllowTcpForwarding is disabled (Scored) | the benchmark gives no command |
| 5.2.22 | Ensure SSH MaxStartups is configured (Scored) | the benchmark gives no command |
| 5.2.23 | Ensure SSH MaxSessions is set to 4 or less (Scored) | the benchmark gives no command |
| 5.3.2 | Ensure lockout for failed password attempts is configured (Scored) | the benchmark gives no command |
| 5.3.3 | Ensure password reuse is limited (Scored) | the benchmark gives no command |
| 5.4.1.5 | Ensure all users last password change date is in the past (Scored) | the benchmark gives no command |
| 5.4.4 | Ensure default user umask is 027 or more restrictive (Scored) | the benchmark gives no command |
| 5.4.5 | Ensure default user shell timeout is 900 seconds or less (Scored) | the benchmark gives no command |
| 5.5 | Ensure root login is restricted to system console (Not Scored) | the benchmark gives no command |
| 6.1.1 | Audit system file permissions (Not Scored) | the benchmark gives no command |
| 6.1.10 | Ensure no world writable files exist (Scored) | the benchmark gives no command |
| 6.1.11 | Ensure no unowned files or directories exist (Scored) | the benchmark gives no command |
| 6.1.12 | Ensure no ungrouped files or directories exist (Scored) | the benchmark gives no command |
| 6.1.13 | Audit SUID executables (Not Scored) | the benchmark gives no command |
| 6.1.14 | Audit SGID executables (Not Scored) | the benchmark gives no command |
| 6.2.2 | Ensure no legacy "+" entries exist in /etc/passwd (Scored) | the benchmark gives no command |
| 6.2.3 | Ensure all users' home directories exist (Scored) | the benchmark gives no command |
| 6.2.4 | Ensure no legacy "+" entries exist in /etc/shadow (Scored) | the benchmark gives no command |
| 6.2.5 | Ensure no legacy "+" entries exist in /etc/group (Scored) | the benchmark gives no command |
| 6.2.6 | Ensure root is the only UID 0 account (Scored) | the benchmark gives no command |
| 6.2.7 | Ensure root PATH Integrity (Scored) | the benchmark gives no command |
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
