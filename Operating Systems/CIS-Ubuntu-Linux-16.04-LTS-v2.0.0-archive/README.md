# CIS Ubuntu Linux 16.04 LTS Benchmark v2.0.0 (archived)

Working files for the CIS Ubuntu Linux 16.04 LTS Benchmark v2.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Ubuntu_Linux_16.04_LTS_Benchmark_v2.0.0_ARCHIVE.xlsx` | All 243 recommendations with their audit and remediation details |
| `CIS_Ubuntu_Linux_16.04_LTS_Benchmark_v2.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ubuntu_linux_16_04_lts_v2.sh` | Shell script: 29 ready to run, 123 to review first |
| `l2_ubuntu_linux_16_04_lts_v2.sh` | Shell script: 3 ready to run, 8 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 202 |
| L1 Server , L2 Workstation | 4 |
| L1 Workstation , L2 Server | 1 |
| L2 | 36 |

## Requirements

- Ubuntu Linux 16.04 LTS (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ubuntu_linux_16_04_lts_v2.sh --show                 # list the settings and their commands
sudo ./l1_ubuntu_linux_16_04_lts_v2.sh --apply           # run the ready settings
sudo ./l1_ubuntu_linux_16_04_lts_v2.sh --apply --only ID # run one setting, also a review one
./l1_ubuntu_linux_16_04_lts_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ubuntu_linux_16_04_lts_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (128)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of cramfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.3 | Ensure mounting of jffs2 filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.4 | Ensure mounting of hfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.5 | Ensure mounting of hfsplus filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.6 | Ensure mounting of udf filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.2 | Ensure /tmp is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.3 | Ensure nodev option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.4 | Ensure nosuid option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.5 | Ensure noexec option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.6 | Ensure /dev/shm is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.7 | Ensure nodev option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.8 | Ensure nosuid option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.9 | Ensure noexec option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.12 | Ensure /var/tmp partition includes the nodev option (Automated) | a file has to be edited |
| 1.1.13 | Ensure /var/tmp partition includes the nosuid option (Automated) | a file has to be edited |
| 1.1.14 | Ensure /var/tmp partition includes the noexec option (Automated) | a file has to be edited |
| 1.1.18 | Ensure /home partition includes the nodev option (Automated) | a file has to be edited |
| 1.1.23 | Disable Automounting (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.3.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.4.1 | Ensure permissions on bootloader config are not overridden (Automated) | a mistake can block sign-in or start-up |
| 1.4.2 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 1.4.4 | Ensure authentication required for single user mode (Automated) | a mistake can block sign-in or start-up |
| 1.5.2 | Ensure address space layout randomization (ASLR) is enabled (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command |
| 1.5.3 | Ensure prelink is disabled (Automated) | it removes software, so check that nothing needs it |
| 1.5.4 | Ensure core dumps are restricted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.6.1.2 | Ensure AppArmor is enabled in the bootloader configuration (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.6.1.3 | Ensure all AppArmor Profiles are in enforce or complain mode (Automated) | it has alternatives or conditions |
| 1.7.1 | Ensure message of the day is configured properly (Automated) | it has alternatives or conditions; a file has to be edited |
| 1.7.4 | Ensure permissions on /etc/motd are configured (Automated) | it has alternatives or conditions |
| 1.8.1 | Ensure GNOME Display Manager is removed (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.8.2 | Ensure GDM login banner is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8.3 | Ensure disable-user-list is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.9 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.1.1.2 | Ensure systemd-timesyncd is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.1.3 | Ensure chrony is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.1.4 | Ensure ntp is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.2 | Ensure X Window System is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.3 | Ensure Avahi Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.4 | Ensure CUPS is not installed (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.5 | Ensure DHCP Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.6 | Ensure LDAP server is not installed (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.7 | Ensure NFS is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.8 | Ensure DNS Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.9 | Ensure FTP Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.10 | Ensure HTTP server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.11 | Ensure IMAP and POP3 server are not installed (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.12 | Ensure Samba is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.13 | Ensure HTTP Proxy Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.14 | Ensure SNMP Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.15 | Ensure mail transfer agent is configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.1.16 | Ensure rsync service is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.17 | Ensure NIS Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.1 | Ensure NIS Client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.2 | Ensure rsh client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.3 | Ensure talk client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.5 | Ensure LDAP client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.6 | Ensure RPC is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3 | Ensure nonessential services are removed or masked (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.1.1 | Disable IPv6 (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 3.1.2 | Ensure wireless interfaces are disabled (Automated) | a long script had wrapped lines; it turns off Wi-Fi |
| 3.2.1 | Ensure packet redirect sending is disabled (Automated) | it also needs file content or a setting that is not a command |
| 3.2.2 | Ensure IP forwarding is disabled (Automated) | it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.1 | Ensure source routed packets are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 3.3.2 | Ensure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 3.3.3 | Ensure secure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.3.4 | Ensure suspicious packets are logged (Automated) | it also needs file content or a setting that is not a command |
| 3.3.5 | Ensure broadcast ICMP requests are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.3.6 | Ensure bogus ICMP responses are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.3.7 | Ensure Reverse Path Filtering is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.8 | Ensure TCP SYN Cookies is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.9 | Ensure IPv6 router advertisements are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; computers that get their IPv6 address automatically can lose it |
| 3.5.1.2 | Ensure iptables-persistent is not installed with ufw (Automated) | it removes software, so check that nothing needs it |
| 3.5.1.3 | Ensure ufw service is enabled (Automated) | a firewall change can cut off remote access |
| 3.5.1.4 | Ensure ufw loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.5.1.5 | Ensure ufw outbound connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.1.6 | Ensure ufw firewall rules exist for all open ports (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5.1.7 | Ensure ufw default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.5.2.2 | Ensure ufw is uninstalled or disabled with nftables (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.5.2.3 | Ensure iptables are flushed with nftables (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.2.4 | Ensure a nftables table exists (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.2.5 | Ensure nftables base chains exist (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.2.6 | Ensure nftables loopback traffic is configured (Automated) | it has alternatives or conditions; a firewall change can cut off remote access |
| 3.5.2.7 | Ensure nftables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.2.8 | Ensure nftables default deny firewall policy (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.2.9 | Ensure nftables service is enabled (Automated) | a firewall change can cut off remote access |
| 3.5.2.10 | Ensure nftables rules are permanent (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 3.5.3.1.1 | Ensure iptables packages are installed (Automated) | a firewall change can cut off remote access |
| 3.5.3.1.2 | Ensure nftables is not installed with iptables (Automated) | it removes software, so check that nothing needs it |
| 3.5.3.1.3 | Ensure ufw is uninstalled or disabled with iptables (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.5.3.2.1 | Ensure iptables default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.5.3.2.2 | Ensure iptables loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.5.3.2.3 | Ensure iptables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.3.2.4 | Ensure iptables firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5.3.3.1 | Ensure ip6tables default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.5.3.3.2 | Ensure ip6tables loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.5.3.3.3 | Ensure ip6tables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.3.3.4 | Ensure ip6tables firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 4.1.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.1.4 | Ensure audit_backlog_limit is sufficient (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.11 | Ensure use of privileged commands is collected (Automated) | it has a placeholder to fill in |
| 4.2.1.3 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.5 | Ensure rsyslog is configured to send logs to a remote log host (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 4.2.1.6 | Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first |
| 4.2.3 | Ensure permissions on all logfiles are configured (Automated) | a command was rejoined from several lines |
| 5.2.1 | Ensure sudo is installed (Automated) | it has alternatives or conditions |
| 5.4.1 | Ensure password creation requirements are configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 5.5.1.1 | Ensure minimum days between password changes is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.2 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.2 | Ensure system accounts are secured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.5.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 5.5.4 | Ensure default user umask is 027 or more restrictive (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows |
| 5.7 | Ensure access to the su command is restricted (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 6.1.6 | Ensure permissions on /etc/shadow are configured (Automated) | it has alternatives or conditions |
| 6.1.7 | Ensure permissions on /etc/shadow- are configured (Automated) | it has alternatives or conditions |
| 6.1.8 | Ensure permissions on /etc/gshadow are configured (Automated) | it has alternatives or conditions |
| 6.1.9 | Ensure permissions on /etc/gshadow- are configured (Automated) | it has alternatives or conditions |
| 6.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.2 | Ensure password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.4 | Ensure all users' home directories exist (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.5 | Ensure users own their home directories (Automated) | a long script had wrapped lines; it restarts the computer or removes data |
| 6.2.6 | Ensure users' home directories permissions are 750 or more restrictive (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.7 | Ensure users' dot files are not group or world writable (Automated) | a long script had wrapped lines; it restarts the computer or removes data |
| 6.2.8 | Ensure no users have .netrc files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.9 | Ensure no users have .forward files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.10 | Ensure no users have .rhosts files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |

## Not in the scripts (83)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.2 | Ensure mounting of freevxfs filesystems is disabled (Automated) | the benchmark gives no command |
| 1.1.10 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.11 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.15 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.16 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.1.17 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.19 | Ensure nodev option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.20 | Ensure nosuid option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.21 | Ensure noexec option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.24 | Disable USB Storage (Automated) | the benchmark gives no command |
| 1.2.1 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.5.1 | Ensure XD/NX support is enabled (Manual) | the benchmark gives no command |
| 1.8.4 | Ensure XDCMP is not enabled (Automated) | the benchmark gives no command |
| 3.4.1 | Ensure DCCP is disabled (Automated) | the benchmark gives no command |
| 3.4.2 | Ensure SCTP is disabled (Automated) | the benchmark gives no command |
| 3.4.3 | Ensure RDS is disabled (Automated) | the benchmark gives no command |
| 3.4.4 | Ensure TIPC is disabled (Automated) | the benchmark gives no command |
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
| 4.2.1.4 | Ensure rsyslog default file permissions configured (Automated) | the benchmark gives no command |
| 4.2.2.1 | Ensure journald is configured to send logs to rsyslog (Automated) | the benchmark gives no command |
| 4.2.2.2 | Ensure journald is configured to compress large log files (Automated) | the benchmark gives no command |
| 4.2.2.3 | Ensure journald is configured to write logfiles to persistent disk (Automated) | the benchmark gives no command |
| 4.3 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 4.4 | Ensure logrotate assigns appropriate permissions (Automated) | the benchmark gives no command |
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
| 5.4.2 | Ensure lockout for failed password attempts is configured (Automated) | the benchmark gives no command |
| 5.4.3 | Ensure password reuse is limited (Automated) | the benchmark gives no command |
| 5.4.4 | Ensure password hashing algorithm is SHA-512 (Automated) | the benchmark gives no command |
| 5.5.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.5.5 | Ensure default user shell timeout is 900 seconds or less (Automated) | the benchmark gives no command |
| 5.6 | Ensure root login is restricted to system console (Manual) | the benchmark gives no command |
| 6.1.1 | Audit system file permissions (Manual) | the benchmark gives no command |
| 6.1.10 | Ensure no world writable files exist (Automated) | the benchmark gives no command |
| 6.1.11 | Ensure no unowned files or directories exist (Automated) | the benchmark gives no command |
| 6.1.12 | Ensure no ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.13 | Audit SUID executables (Manual) | the benchmark gives no command |
| 6.1.14 | Audit SGID executables (Manual) | the benchmark gives no command |
| 6.2.3 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.11 | Ensure root is the only UID 0 account (Automated) | the benchmark gives no command |
| 6.2.12 | Ensure root PATH Integrity (Automated) | the benchmark gives no command |
| 6.2.13 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.14 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.15 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.16 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 6.2.17 | Ensure shadow group is empty (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
