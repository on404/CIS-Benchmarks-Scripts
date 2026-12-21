# CIS RHEL8 on IBM Z Linux Benchmark v1.0.0

Working files for the CIS RHEL8 on IBM Z Linux Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_RHEL8_on_IBM_Z_Linux_Benchmark_v1.0.0.xlsx` | All 265 recommendations with their audit and remediation details |
| `CIS_RHEL8_on_IBM_Z_Linux_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_rhel8_on_ibm_z_linux_v1.sh` | Shell script: 46 ready to run, 84 to review first |
| `l2_rhel8_on_ibm_z_linux_v1.sh` | Shell script: 8 ready to run, 13 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 201 |
| L1 Server , L2 Server | 1 |
| L1 Server , L2 Workstation | 4 |
| L1 Workstation , L2 Server | 1 |
| L2 | 58 |

## Requirements

- RHEL8 on IBM Z Linux (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_rhel8_on_ibm_z_linux_v1.sh --show                 # list the settings and their commands
sudo ./l1_rhel8_on_ibm_z_linux_v1.sh --apply           # run the ready settings
sudo ./l1_rhel8_on_ibm_z_linux_v1.sh --apply --only ID # run one setting, also a review one
./l1_rhel8_on_ibm_z_linux_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_rhel8_on_ibm_z_linux_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (96)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of cramfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.2 | Ensure mounting of vFAT filesystems is limited (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.3 | Ensure mounting of squashfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.4 | Ensure mounting of udf filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.2 | Ensure /tmp is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.3 | Ensure nodev option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.4 | Ensure nosuid option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.5 | Ensure noexec option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.8 | Ensure nodev option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.9 | Ensure nosuid option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.10 | Ensure noexec option set on /var/tmp partition (Automated) | a file has to be edited |
| 1.1.14 | Ensure nodev option set on /home partition (Automated) | a file has to be edited |
| 1.1.15 | Ensure nodev option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.16 | Ensure nosuid option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.17 | Ensure noexec option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.4.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.5.3 | Ensure boot loader password is set (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.6.1 | Ensure core dumps are restricted (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.6.2 | Ensure address space layout randomization (ASLR) is enabled (Automated) | it also needs file content or a setting that is not a command |
| 1.7.1.2 | Ensure SELinux is not disabled in boot loader configuration (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.7.1.6 | Ensure SETroubleshoot is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.7.1.7 | Ensure the MCS Translation Service (mcstrans) is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.8.1.1 | Ensure message of the day is configured properly (Automated) | it has alternatives or conditions; a file has to be edited |
| 1.9 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual |
| 1.10 | Ensure system-wide crypto policy is not legacy (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 1.11 | Ensure system-wide crypto policy is FUTURE or FIPS (Automated) | it has alternatives or conditions; FIPS mode can stop software and remote connections from working |
| 2.1.1 | Ensure xinetd is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.1.1 | Ensure time synchronization is in use (Manual) | CIS marks it as Manual |
| 2.2.2 | Ensure X Window System is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.20 | Ensure mail transfer agent is configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.3.1 | Ensure NIS Client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure LDAP client is not installed (Automated) | it removes software, so check that nothing needs it |
| 3.1.1 | Ensure IP forwarding is disabled (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.1.2 | Ensure packet redirect sending is disabled (Automated) | it also needs file content or a setting that is not a command |
| 3.1.4 | Enable VEPA mode traffic for OSA network devices (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.1.5 | Enable traffic isolation between OSA cards (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.2.1 | Ensure source routed packets are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.2.2 | Ensure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.2.3 | Ensure secure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.2.4 | Ensure suspicious packets are logged (Automated) | it also needs file content or a setting that is not a command |
| 3.2.7 | Ensure reverse path filtering is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.2.9 | Ensure IPv6 router advertisements are not accepted (Automated) | it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it |
| 3.3.2 | Disable forwarding of packets (Automated) | it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.4.1.1 | Ensure a Firewall package is installed (Automated) | it has alternatives or conditions |
| 3.4.2.1 | Ensure firewalld service is enabled and running (Automated) | a firewall change can cut off remote access |
| 3.4.2.3 | Ensure nftables is not enabled (Automated) | a firewall change can cut off remote access |
| 3.4.2.4 | Ensure default zone is set (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.2.5 | Ensure network interfaces are assigned to appropriate zone (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.2.6 | Ensure unnecessary services and ports are not accepted (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.3.1 | Ensure iptables are flushed (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.3.2 | Ensure a table exists (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.3.3 | Ensure base chains exist (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.3.4 | Ensure loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.3.5 | Ensure outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.3.6 | Ensure default deny firewall policy (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.3.7 | Ensure nftables service is enabled (Automated) | a firewall change can cut off remote access |
| 3.4.3.8 | Ensure nftables rules are permanent (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 3.4.4.1.1 | Ensure iptables packages are installed (Automated) | a firewall change can cut off remote access |
| 3.4.4.1.2 | Ensure nftables is not installed (Automated) | it removes software, so check that nothing needs it |
| 3.4.4.1.3 | Ensure firewalld is not installed or stopped and masked (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.4.4.2.1 | Ensure default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.4.4.2.2 | Ensure loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.4.2.3 | Ensure outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.4.2.4 | Ensure firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.4.4.3.1 | Ensure IPv6 default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.4.4.3.2 | Ensure IPv6 loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.4.3.3 | Ensure IPv6 outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.4.3.4 | Ensure IPv6 firewall rules exist for all open ports (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5 | Ensure wireless interfaces are disabled (Automated) | it turns off Wi-Fi |
| 3.6 | Disable IPv6 (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.13 | Ensure use of privileged commands is collected (Automated) | it has a placeholder to fill in |
| 4.2.1.4 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.5 | Ensure rsyslog is configured to send logs to a remote log host (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.6 | Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first |
| 4.2.3 | Ensure permissions on all logfiles are configured (Automated) | a command was rejoined from several lines |
| 4.4 | Ensure logging of login success or failure (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it uses a value that you have to set first |
| 5.2.4 | Ensure permissions on SSH public host key files are configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.3.1 | Create custom authselect profile (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.2 | Select authselect profile (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3 | Ensure authselect includes with-faillock (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.5.1.1 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.2 | Ensure minimum days between password changes is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.2 | Ensure system accounts are secured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 5.5.4 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 6.1.3 | Ensure permissions on /etc/shadow are configured (Automated) | it has alternatives or conditions |
| 6.1.5 | Ensure permissions on /etc/gshadow are configured (Automated) | it has alternatives or conditions |
| 6.1.7 | Ensure permissions on /etc/shadow- are configured (Automated) | it has alternatives or conditions |
| 6.1.9 | Ensure permissions on /etc/gshadow- are configured (Automated) | it has alternatives or conditions |
| 6.1.15 | Ensure udev rules have proper ownership (Manual) | CIS marks it as Manual |
| 6.2.1 | Ensure password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.3 | Enable timeout support for login shells (Automated) | it uses a value that you have to set first; a mistake can block sign-in or start-up |
| 7.2.2 | Enable SMART monitor (Manual) | CIS marks it as Manual |
| 7.3.3 | Ensure that unused PCI Devices are disabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |

## Not in the scripts (117)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.6 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.7 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.11 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.12 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.1.13 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.18 | Ensure nodev option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.19 | Ensure nosuid option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.20 | Ensure noexec option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.23 | Disable USB Storage (Automated) | the benchmark gives no command |
| 1.1.24 | Mount devices read-only that do not require write access (Optional) (Manual) | the benchmark gives no command |
| 1.2.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure gpgcheck is globally activated (Automated) | the benchmark gives no command |
| 1.2.3 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.3.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 1.3.3 | Ensure sudo log file exists (Automated) | the benchmark gives no command |
| 1.3.4 | Ensure sudo-specific activity logging (Manual) | the benchmark gives no command |
| 1.5.1 | Ensure a secure IPL configuration (Manual) | the benchmark gives no command |
| 1.5.4 | Ensure authentication required for single user mode (Automated) | the benchmark gives no command |
| 1.5.5 | Enable secure boot as IPL parameter (Manual) | the benchmark gives no command |
| 1.7.1.3 | Ensure SELinux policy is configured (Automated) | the benchmark gives no command |
| 1.7.1.4 | Ensure the SELinux state is set to 'enforcing' (Automated) | the benchmark gives no command |
| 1.7.1.5 | Ensure no unconfined services exist (Automated) | the benchmark gives no command |
| 1.7.1.8 | Ensure SELinux is not disabled in zIPL boot loader (Manual) | the benchmark gives no command |
| 1.8.2 | Ensure GDM login banner is configured (Automated) | the benchmark gives no command |
| 1.12 | Ensure that the kernel has loaded all s390-specific crypto modules (Manual) | the benchmark gives no command |
| 2.2.1.2 | Ensure chrony is configured (Automated) | the benchmark gives no command |
| 3.1.3 | Enable SMC-D pre-load libraries (Manual) | the benchmark gives no command |
| 3.3.1 | Ensure DCCP is disabled (Automated) | the benchmark gives no command |
| 3.3.3 | Ensure SCTP is disabled (Automated) | the benchmark gives no command |
| 3.3.4 | Ensure RDS is disabled (Automated) | the benchmark gives no command |
| 3.3.5 | Ensure TIPC is disabled (Automated) | the benchmark gives no command |
| 3.7 | Choose hardware-accelerated cipher suites for applications using SSL/TLS (Manual) | the benchmark gives no command |
| 4.1.1.3 | Enable auditing for processes that start prior to auditd (Automated) | the benchmark gives no command |
| 4.1.1.4 | Extend the audit backlog limit for the audit daemon (Automated) | the benchmark gives no command |
| 4.1.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 4.1.2.2 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 4.1.2.3 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 4.1.3 | Ensure changes to system administration scope (sudoers) is collected (Automated) | the benchmark gives no command |
| 4.1.4 | Ensure login and logout events are collected (Automated) | the benchmark gives no command |
| 4.1.5 | Ensure session initiation information is collected (Automated) | the benchmark gives no command |
| 4.1.6 | Ensure events that modify date and time information are collected (Automated) | the benchmark gives no command |
| 4.1.7 | Ensure events that modify the system's Mandatory Access Controls are collected (Automated) | the benchmark gives no command |
| 4.1.8 | Ensure events that modify the system's network environment are collected (Automated) | the benchmark gives no command |
| 4.1.9 | Ensure discretionary access control permission modification events are collected (Automated) | the benchmark gives no command |
| 4.1.10 | Ensure unsuccessful unauthorized file access attempts are collected (Automated) | the benchmark gives no command |
| 4.1.11 | Ensure events that modify user/group information are collected (Automated) | the benchmark gives no command |
| 4.1.12 | Ensure successful file system mounts are collected (Automated) | the benchmark gives no command |
| 4.1.14 | Ensure file deletion events by users are collected (Automated) | the benchmark gives no command |
| 4.1.15 | Ensure kernel module loading and unloading is collected (Automated) | the benchmark gives no command |
| 4.1.16 | Ensure system administrator actions (sudolog) are collected (Automated) | the benchmark gives no command |
| 4.1.17 | Ensure the audit configuration is immutable (Automated) | the benchmark gives no command |
| 4.2.1.3 | Ensure rsyslog default file permissions configured (Automated) | the benchmark gives no command |
| 4.2.2.1 | Ensure journald is configured to send logs to rsyslog (Automated) | the benchmark gives no command |
| 4.2.2.2 | Ensure journald is configured to compress large log files (Automated) | the benchmark gives no command |
| 4.2.2.3 | Ensure journald is configured to write logfiles to persistent disk (Automated) | the benchmark gives no command |
| 4.3 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 5.2.2 | Ensure SSH access is limited (Automated) | the benchmark gives no command |
| 5.2.5 | Ensure SSH LogLevel is appropriate (Automated) | the benchmark gives no command |
| 5.2.6 | Ensure SSH X11 forwarding is disabled (Automated) | the benchmark gives no command |
| 5.2.7 | Ensure SSH MaxAuthTries is set to 4 or less (Automated) | the benchmark gives no command |
| 5.2.8 | Ensure SSH IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.2.9 | Ensure SSH HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.2.10 | Ensure SSH root login is disabled (Automated) | the benchmark gives no command |
| 5.2.11 | Ensure SSH PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 5.2.12 | Ensure SSH PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.2.13 | Ensure SSH Idle Timeout Interval is configured (Automated) | the benchmark gives no command |
| 5.2.14 | Ensure SSH LoginGraceTime is set to one minute or less (Automated) | the benchmark gives no command |
| 5.2.15 | Ensure SSH warning banner is configured (Automated) | the benchmark gives no command |
| 5.2.16 | Ensure SSH PAM is enabled (Automated) | the benchmark gives no command |
| 5.2.17 | Ensure SSH AllowTcpForwarding is disabled (Automated) | the benchmark gives no command |
| 5.2.18 | Ensure SSH MaxStartups is configured (Automated) | the benchmark gives no command |
| 5.2.19 | Ensure SSH MaxSessions is set to 4 or less (Automated) | the benchmark gives no command |
| 5.4.1 | Ensure password creation requirements are configured (Automated) | the benchmark gives no command |
| 5.4.2 | Ensure lockout for failed password attempts is configured (Automated) | the benchmark gives no command |
| 5.4.3 | Ensure password reuse is limited (Automated) | the benchmark gives no command |
| 5.4.4 | Ensure password hashing algorithm is SHA-512 (Automated) | the benchmark gives no command |
| 5.5.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.5.3 | Ensure default user shell timeout is 900 seconds or less (Automated) | the benchmark gives no command |
| 5.5.5 | Ensure default user umask is 027 or more restrictive (Automated) | the benchmark gives no command |
| 5.6 | Ensure root login is restricted to system console (Manual) | the benchmark gives no command |
| 5.7 | Ensure access to the su command is restricted (Automated) | the benchmark gives no command |
| 6.1.1 | Audit system file permissions (Manual) | the benchmark gives no command |
| 6.1.10 | Ensure no world writable files exist (Automated) | the benchmark gives no command |
| 6.1.11 | Ensure no unowned files or directories exist (Automated) | the benchmark gives no command |
| 6.1.12 | Ensure no ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.13 | Audit SUID executables (Manual) | the benchmark gives no command |
| 6.1.14 | Audit SGID executables (Manual) | the benchmark gives no command |
| 6.2.2 | Ensure no legacy "+" entries exist in /etc/passwd (Automated) | the benchmark gives no command |
| 6.2.3 | Ensure root PATH Integrity (Automated) | the benchmark gives no command |
| 6.2.4 | Ensure no legacy "+" entries exist in /etc/shadow (Automated) | the benchmark gives no command |
| 6.2.5 | Ensure no legacy "+" entries exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.6 | Ensure root is the only UID 0 account (Automated) | the benchmark gives no command |
| 6.2.7 | Ensure users' home directories permissions are 750 or more restrictive (Automated) | the benchmark gives no command |
| 6.2.8 | Ensure users own their home directories (Automated) | the benchmark gives no command |
| 6.2.9 | Ensure users' dot files are not group or world writable (Automated) | the benchmark gives no command |
| 6.2.10 | Ensure no users have .forward files (Automated) | the benchmark gives no command |
| 6.2.11 | Ensure no users have .netrc files (Automated) | the benchmark gives no command |
| 6.2.12 | Ensure users' .netrc Files are not group or world accessible (Automated) | the benchmark gives no command |
| 6.2.13 | Ensure no users have .rhosts files (Automated) | the benchmark gives no command |
| 6.2.14 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.15 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.16 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.17 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.18 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 6.2.19 | Ensure shadow group is empty (Automated) | the benchmark gives no command |
| 6.2.20 | Ensure all users' home directories exist (Automated) | the benchmark gives no command |
| 7.1.1 | Ensure correct assignment of cryptographic coprocessors and domains for EP11 tokens (Manual) | the benchmark gives no command |
| 7.1.2 | Ensure correct control domain assignment (Manual) | the benchmark gives no command |
| 7.1.3 | Ensure access to cryptographic devices is allowed only through device nodes created by zcryptctl (Manual) | the benchmark gives no command |
| 7.1.4 | Configure redundant APQNs and make sure they are on different adapters (Manual) | the benchmark gives no command |
| 7.1.5 | Enable CPACF feature (Manual) | the benchmark gives no command |
| 7.2.1 | Ensure cio_ignore is configured (Manual) | the benchmark gives no command |
| 7.2.3 | Configure dm-crypt to use XTS-PAES with 256 bit keys (Manual) | the benchmark gives no command |
| 7.3.1 | Ensure UID uniqueness checking is active (Manual) | the benchmark gives no command |
| 7.3.2 | NVMe setting for data resilience (Manual) | the benchmark gives no command |
| 7.4.1 | Configure SMC-D for network traffic isolation (Manual) | the benchmark gives no command |
| 7.4.2 | Ensure RoCE card redundancy settings are configured properly (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
