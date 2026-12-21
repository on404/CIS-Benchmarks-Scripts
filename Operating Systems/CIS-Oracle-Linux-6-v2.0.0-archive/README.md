# CIS Oracle Linux 6 Benchmark v2.0.0 (archived)

Working files for the CIS Oracle Linux 6 Benchmark v2.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Linux_6_Benchmark_v2.0.0_ARCHIVE.xlsx` | All 242 recommendations with their audit and remediation details |
| `CIS_Oracle_Linux_6_Benchmark_v2.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_oracle_linux_6_v2.sh` | Shell script: 46 ready to run, 95 to review first |
| `l2_oracle_linux_6_v2.sh` | Shell script: 3 ready to run, 6 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 203 |
| L1 Server , L2 Workstation | 4 |
| L1 Workstation , L2 Server | 1 |
| L2 | 34 |

## Requirements

- Oracle Linux 6 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oracle_linux_6_v2.sh --show                 # list the settings and their commands
sudo ./l1_oracle_linux_6_v2.sh --apply           # run the ready settings
sudo ./l1_oracle_linux_6_v2.sh --apply --only ID # run one setting, also a review one
./l1_oracle_linux_6_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oracle_linux_6_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (99)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of cramfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.2 | Ensure mounting of freevxfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.3 | Ensure mounting of jffs2 filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.4 | Ensure mounting of hfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.5 | Ensure mounting of hfsplus filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.6 | Ensure mounting of squashfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.7 | Ensure mounting of udf filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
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
| 1.4.1 | Ensure permissions on bootloader config are configured (Automated) | a mistake can block sign-in or start-up |
| 1.4.2 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.5.1 | Ensure core dumps are restricted (Automated) | it also needs file content or a setting that is not a command |
| 1.5.3 | Ensure address space layout randomization (ASLR) is enabled (Automated) | it also needs file content or a setting that is not a command |
| 1.5.4 | Ensure prelink is disabled (Automated) | it removes software, so check that nothing needs it |
| 1.6.1.4 | Ensure the SELinux mode is enforcing or permissive (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.6.1.5 | Ensure the SELinux mode is enforcing (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.6.1.7 | Ensure SETroubleshoot is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.6.1.8 | Ensure the MCS Translation Service (mcstrans) is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.7.1 | Ensure message of the day is configured properly (Automated) | it has alternatives or conditions; a file has to be edited |
| 1.8.1 | Ensure GNOME Display Manager is removed (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.8.2 | Ensure GDM login banner is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8.3 | Ensure last logged in user display is disabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.9 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual |
| 2.1.10 | Ensure xinetd is not enabled (Automated) | it has alternatives or conditions |
| 2.2.1.1 | Ensure time synchronization is in use (Manual) | CIS marks it as Manual; it has alternatives or conditions |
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
| 2.2.16 | Ensure nfs-utils is not installed or the nfs-server service is disabled (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.17 | Ensure rpcbind is not installed or the rpcbind service is disabled (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.18 | Ensure mail transfer agent is configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.3.1 | Ensure NIS Client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure rsh client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure talk client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure LDAP client is not installed (Automated) | it removes software, so check that nothing needs it |
| 3.1.1 | Disable IPv6 (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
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
| 3.4.2 | Ensure /etc/hosts.allow is configured (Automated) | it has a placeholder to fill in |
| 3.6.2.1 | Ensure IPv4 default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.6.2.2 | Ensure IPv4 loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.6.2.3 | Ensure IPv4 outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.6.2.4 | Ensure IPv4 firewall rules exist for all open ports (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.6.3.1 | Ensure IPv6 default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.6.3.2 | Ensure IPv6 loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.6.3.3 | Ensure IPv6 outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.6.3.4 | Ensure IPv6 firewall rules exist for all open ports (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 4.1.11 | Ensure use of privileged commands is collected (Automated) | it has a placeholder to fill in |
| 4.2.1.3 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.5 | Ensure rsyslog is configured to send logs to a remote log host (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.6 | Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first |
| 5.3.3 | Ensure permissions on SSH public host key files are configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.5.1.1 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.2 | Ensure minimum days between password changes is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.2 | Ensure system accounts are secured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 5.5.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 5.5.5 | Ensure default user umask is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a file has to be edited; it comes with an example to adapt |
| 6.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.8 | Ensure all users' home directories exist (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.9 | Ensure users own their home directories (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.10 | Ensure users' home directories permissions are 750 or more restrictive (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.11 | Ensure users' dot files are not group or world writable (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.12 | Ensure no users have .forward files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.13 | Ensure no users have .netrc files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.14 | Ensure no users have .rhosts files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |

## Not in the scripts (95)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2 | Ensure /tmp is configured (Automated) | the benchmark gives no command |
| 1.1.6 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.7 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.11 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.12 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.1.13 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.18 | Ensure nodev option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.19 | Ensure nosuid option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.20 | Ensure noexec option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.23 | Disable USB Storage (Automated) | the benchmark gives no command |
| 1.2.1 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure gpgcheck is globally activated (Automated) | the benchmark gives no command |
| 1.2.3 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.4.3 | Ensure authentication required for single user mode (Automated) | the benchmark gives no command |
| 1.4.4 | Ensure interactive boot is not enabled (Automated) | the benchmark gives no command |
| 1.5.2 | Ensure XD/NX support is enabled (Manual) | the benchmark gives no command |
| 1.6.1.2 | Ensure SELinux is not disabled in bootloader configuration (Automated) | the benchmark gives no command |
| 1.6.1.3 | Ensure SELinux policy is configured (Automated) | the benchmark gives no command |
| 1.6.1.6 | Ensure no unconfined daemons exist (Automated) | the benchmark gives no command |
| 1.8.4 | Ensure XDCMP is not enabled (Automated) | the benchmark gives no command |
| 2.2.1.2 | Ensure chrony is configured (Automated) | the benchmark gives no command |
| 2.2.1.3 | Ensure ntp is configured (Automated) | the benchmark gives no command |
| 3.5.1 | Ensure DCCP is disabled (Manual) | the benchmark gives no command |
| 3.5.2 | Ensure SCTP is disabled (Automated) | the benchmark gives no command |
| 3.5.3 | Ensure RDS is disabled (Automated) | the benchmark gives no command |
| 3.5.4 | Ensure TIPC is disabled (Automated) | the benchmark gives no command |
| 4.1.1.2 | Ensure augenrules is enabled (Automated) | the benchmark gives no command |
| 4.1.1.4 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | the benchmark gives no command |
| 4.1.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 4.1.2.2 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 4.1.2.3 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 4.1.2.4 | Ensure audit_backlog_limit is sufficient (Automated) | the benchmark gives no command |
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
| 4.2.1.4 | Ensure rsyslog default file permissions configured (Automated) | the benchmark gives no command |
| 4.2.3 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 5.2.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 5.2.3 | Ensure sudo log file exists (Automated) | the benchmark gives no command |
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
| 5.4.1 | Ensure password creation requirements are configured (Automated) | the benchmark gives no command |
| 5.4.2 | Ensure lockout for failed password attempts is configured (Automated) | the benchmark gives no command |
| 5.4.3 | Ensure password reuse is limited (Automated) | the benchmark gives no command |
| 5.4.4 | Ensure password hashing algorithm is SHA-512 (Automated) | the benchmark gives no command |
| 5.5.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.5.4 | Ensure default user shell timeout is configured (Automated) | the benchmark gives no command |
| 5.6 | Ensure root login is restricted to system console (Manual) | the benchmark gives no command |
| 5.7 | Ensure access to the su command is restricted (Automated) | the benchmark gives no command |
| 6.1.1 | Audit system file permissions (Manual) | the benchmark gives no command |
| 6.1.10 | Ensure no world writable files exist (Automated) | the benchmark gives no command |
| 6.1.11 | Ensure no unowned files or directories exist (Automated) | the benchmark gives no command |
| 6.1.12 | Ensure no ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.13 | Audit SUID executables (Manual) | the benchmark gives no command |
| 6.1.14 | Audit SGID executables (Manual) | the benchmark gives no command |
| 6.2.3 | Ensure no legacy "+" entries exist in /etc/passwd (Automated) | the benchmark gives no command |
| 6.2.4 | Ensure no legacy "+" entries exist in /etc/shadow (Automated) | the benchmark gives no command |
| 6.2.5 | Ensure no legacy "+" entries exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.6 | Ensure root is the only UID 0 account (Automated) | the benchmark gives no command |
| 6.2.7 | Ensure root PATH Integrity (Automated) | the benchmark gives no command |
| 6.2.15 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.16 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.17 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.18 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.19 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 6.2.20 | Ensure shadow group is empty (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
