# CIS Versa OS Ubuntu 22.04 LTS Benchmark v1.0.0

Working files for the CIS Versa OS Ubuntu 22.04 LTS Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Versa_OS_Ubuntu_22.04_LTS_Benchmark_v1.0.0.xlsx` | All 287 recommendations with their audit and remediation details |
| `CIS_Versa_OS_Ubuntu_22.04_LTS_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_versa_os_ubuntu_22_04_lts_v1.sh` | Shell script: 39 ready to run, 91 to review first |
| `l2_versa_os_ubuntu_22_04_lts_v1.sh` | Shell script: 14 ready to run, 32 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 235 |
| L1 Server , L2 Workstation | 6 |
| L1 Workstation , L2 Server | 2 |
| L2 | 44 |

## Requirements

- Versa OS Ubuntu 22.04 LTS (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_versa_os_ubuntu_22_04_lts_v1.sh --show                 # list the settings and their commands
sudo ./l1_versa_os_ubuntu_22_04_lts_v1.sh --apply           # run the ready settings
sudo ./l1_versa_os_ubuntu_22_04_lts_v1.sh --apply --only ID # run one setting, also a review one
./l1_versa_os_ubuntu_22_04_lts_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_versa_os_ubuntu_22_04_lts_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (116)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.3 | Ensure hfs kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.7 | Ensure unused filesystems kernel modules are not available (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; a long script had wrapped lines; it has alternatives or conditions; it comes with an example to adapt |
| 1.1.2.1.2 | Ensure nodev option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.3 | Ensure nosuid option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.4 | Ensure noexec option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.2.2.1 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.3.1.2 | Ensure all AppArmor Profiles are not disabled (Automated) | it has alternatives or conditions |
| 1.5.2 | Ensure ptrace_scope is configured (Automated) | a long script had wrapped lines |
| 1.5.3 | Ensure prelink is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.5.4 | Ensure Automatic Error Reporting is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 1.6.1 | Ensure GDM is removed (Automated) | it removes software, so check that nothing needs it |
| 1.6.2 | Ensure GDM login banner is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.6.3 | Ensure GDM disable-user-list option is enabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.6.4 | Ensure GDM screen locks when the user is idle (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it comes with an example to adapt |
| 1.6.5 | Ensure GDM screen locks cannot be overridden (Automated) | part of it is file content or output, not a command; the next step depends on what the command shows |
| 1.6.6 | Ensure GDM automatic mounting of removable media is disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.6.7 | Ensure GDM disabling automatic mounting of removable media is not overridden (Automated) | it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.6.8 | Ensure GDM autorun-never is enabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.6.9 | Ensure GDM autorun-never is not overridden (Automated) | it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.6.10 | Ensure XDMCP is not enabled (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt |
| 1.6.11 | Ensure Xwayland is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt |
| 2.1.1 | Ensure autofs services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.2 | Ensure avahi daemon services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.3 | Ensure dhcp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.4 | Ensure dns server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.5 | Ensure dnsmasq services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.6 | Ensure ftp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.7 | Ensure ldap server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.8 | Ensure message access server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.9 | Ensure network file system services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.10 | Ensure nis server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.11 | Ensure print server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.12 | Ensure rpcbind services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.13 | Ensure rsync services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.14 | Ensure samba file server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.15 | Ensure snmp services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.16 | Ensure tftp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.17 | Ensure web proxy server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.18 | Ensure web server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.19 | Ensure xinetd services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.20 | Ensure X window server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.21 | Ensure mail transfer agents are configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.1.22 | Ensure only approved services are listening on a network interface (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.1 | Ensure nis client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.2 | Ensure rsh client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.3 | Ensure talk client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.4 | Ensure ldap client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.1.1 | Ensure a single time synchronization daemon is in use (Automated) | it removes software, so check that nothing needs it |
| 2.3.2.1 | Ensure systemd-timesyncd is enabled and running (Automated) | it has alternatives or conditions |
| 2.3.3.1 | Ensure chrony is configured with authorized timeserver (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command |
| 2.3.3.2 | Ensure chrony is running as user _chrony (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 2.3.3.3 | Ensure chrony is enabled and running (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.1.2 | Ensure wireless interfaces are not available (Automated) | it turns off Wi-Fi |
| 3.1.3 | Ensure bluetooth services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.3.1.1 | Ensure net.ipv4.ip_forward is configured (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.1.2 | Ensure net.ipv4.conf.all.forwarding is configured (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.1.3 | Ensure net.ipv4.conf.default.forwarding is configured (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2.1 | Ensure net.ipv6.conf.all.forwarding is configured (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2.2 | Ensure net.ipv6.conf.default.forwarding is configured (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2.7 | Ensure net.ipv6.conf.all.accept_ra is configured (Automated) | computers that get their IPv6 address automatically can lose it |
| 3.3.2.8 | Ensure net.ipv6.conf.default.accept_ra is configured (Automated) | computers that get their IPv6 address automatically can lose it |
| 4.1.1 | Ensure access to SSH private host key files is configured (Automated) | it can cut off remote access |
| 4.1.2 | Ensure access to SSH public host key files is configured (Automated) | a long script had wrapped lines; it can cut off remote access |
| 4.1.4 | Ensure sshd Banner is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 4.2.1 | Ensure sudo is installed (Automated) | it comes with an example to adapt |
| 4.2.6 | Ensure access to the su command is restricted (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 4.3.1.1 | Ensure minimum password days is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 4.3.1.2 | Ensure password expiration warning days is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 4.3.1.4 | Ensure all users last password change date is in the past (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.3.2.1 | Ensure root is the only UID 0 account (Automated) | a mistake can block sign-in or start-up |
| 4.3.2.2 | Ensure root is the only GID 0 account (Automated) | a mistake can block sign-in or start-up |
| 4.3.2.4 | Ensure root account access is controlled (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 4.3.2.6 | Ensure system accounts do not have a valid login shell (Automated) | a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 4.3.3.2 | Ensure default user umask is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command |
| 5.1.1.1.4 | Ensure journald Storage is configured (Automated) | a long script had wrapped lines |
| 5.1.1.1.5 | Ensure journald Compress is configured (Automated) | a long script had wrapped lines |
| 5.1.1.2.1 | Ensure systemd-journal-upload authentication is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 5.1.2.2 | Ensure rsyslog service is enabled and active (Automated) | it has alternatives or conditions |
| 5.1.2.3 | Ensure journald is configured to send logs to rsyslog (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 5.1.2.4 | Ensure rsyslog log file creation mode is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.5 | Ensure rsyslog logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.6 | Ensure rsyslog is configured to send logs to a remote log host (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.7 | Ensure rsyslog is not configured to receive logs from a remote client (Automated) | it also needs file content or a setting that is not a command |
| 5.2.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.2.3.1 | Ensure changes to system administration scope (sudoers) is collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.2 | Ensure events that modify the sudo log file are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.3 | Ensure events that modify date and time information are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 5.2.3.4 | Ensure events that modify the system's network environment are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 5.2.3.5 | Ensure use of privileged commands are collected (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited |
| 5.2.3.6 | Ensure unsuccessful file access attempts are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.7 | Ensure events that modify user/group information are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.8 | Ensure discretionary access control permission modification events are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.9 | Ensure successful file system mounts are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.10 | Ensure session initiation information is collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 5.2.3.11 | Ensure login and logout events are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.12 | Ensure file deletion events by users are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.13 | Ensure events that modify the system's Mandatory Access Controls are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 5.2.3.14 | Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.15 | Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.16 | Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.17 | Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.18 | Ensure kernel module loading unloading and modification is collected (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 5.2.3.19 | Ensure the running and on disk configuration is the same (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.3.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 5.3.3 | Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt |
| 6.1.5 | Ensure access to /etc/shadow is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.1.6 | Ensure access to /etc/shadow- is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.1.7 | Ensure access to /etc/gshadow is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.1.8 | Ensure access to /etc/gshadow- is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions |
| 6.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3 | Ensure shadow group is empty (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 6.2.8 | Ensure local interactive user home directories are configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 6.2.9 | Ensure local interactive user dot files access is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 7.6.1.5 | Ensure a Local Password Policy Is Configured (Automated) | part of it is file content or output, not a command |
| 7.6.1.6 | Ensure Login Lockout and Brute-Force Protection Are Enabled (Automated) | part of it is file content or output, not a command |

## Not in the scripts (118)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2.1.1 | Ensure /dev/shm is tmpfs or a separate partition (Automated) | the benchmark gives no command |
| 1.2.1.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.1.2 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 3.1.1 | Ensure IPv6 status is identified (Manual) | the benchmark gives no command |
| 4.1.3 | Ensure sshd access is configured (Automated) | the benchmark gives no command |
| 4.1.5 | Ensure sshd Ciphers are configured (Automated) | the benchmark gives no command |
| 4.1.6 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated) | the benchmark gives no command |
| 4.1.7 | Ensure sshd GSSAPIAuthentication is disabled (Automated) | the benchmark gives no command |
| 4.1.8 | Ensure sshd HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 4.1.9 | Ensure sshd IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 4.1.10 | Ensure sshd KexAlgorithms is configured (Automated) | the benchmark gives no command |
| 4.1.11 | Ensure sshd LogLevel is configured (Automated) | the benchmark gives no command |
| 4.1.12 | Ensure sshd MACs are configured (Automated) | the benchmark gives no command |
| 4.1.13 | Ensure sshd MaxAuthTries is configured (Automated) | the benchmark gives no command |
| 4.1.14 | Ensure sshd MaxSessions is configured (Automated) | the benchmark gives no command |
| 4.1.15 | Ensure sshd MaxStartups is configured (Automated) | the benchmark gives no command |
| 4.1.16 | Ensure sshd PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 4.1.17 | Ensure sshd PermitRootLogin is disabled (Automated) | the benchmark gives no command |
| 4.1.18 | Ensure sshd PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 4.1.19 | Ensure sshd UsePAM is enabled (Automated) | the benchmark gives no command |
| 4.2.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 4.2.3 | Ensure users must provide password for escalation (Automated) | the benchmark gives no command |
| 4.2.4 | Ensure re-authentication for privilege escalation is not disabled globally (Automated) | the benchmark gives no command |
| 4.2.5 | Ensure sudo timestamp_timeout is configured (Automated) | the benchmark gives no command |
| 4.3.1.3 | Ensure strong password hashing algorithm is configured (Automated) | the benchmark gives no command |
| 4.3.2.5 | Ensure root path integrity (Automated) | the benchmark gives no command |
| 4.3.3.1 | Ensure nologin is not listed in /etc/shells (Automated) | the benchmark gives no command |
| 5.1.1.1.2 | Ensure journald log file access is configured (Manual) | the benchmark gives no command |
| 5.1.1.1.3 | Ensure journald log file rotation is configured (Manual) | the benchmark gives no command |
| 5.1.2.8 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 5.2.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 5.2.2.2 | Ensure system warns when audit logs are low on space (Automated) | the benchmark gives no command |
| 6.1.11 | Ensure no files or directories without an owner and a group exist (Automated) | the benchmark gives no command |
| 6.1.12 | Ensure SUID and SGID files are reviewed (Manual) | the benchmark gives no command |
| 6.2.4 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.5 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.6 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.7 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 7.1.1.1 | Ensure Software Package Metadata Matches the Approved Release (Manual) | the benchmark gives no command |
| 7.1.1.2 | Ensure the Installed FlexVNF Package Version Is Verified (Automated) | the benchmark gives no command |
| 7.1.1.3 | Ensure Required FlexVNF Services Are Running After Installation (Automated) | the benchmark gives no command |
| 7.1.1.4 | Ensure the Installed OS Security Package Is Verified (Automated) | the benchmark gives no command |
| 7.1.1.5 | Ensure Release Notes and Upgrade Compatibility Are Reviewed (Manual) | the benchmark gives no command |
| 7.1.2.1 | Ensure Secure Upload Signature Verification Is Enabled (Manual) | the benchmark gives no command |
| 7.1.2.2 | Ensure a Matching Signature File Is Uploaded for Every Software Package (Automated) | the benchmark gives no command |
| 7.1.2.3 | Ensure Packages with Failed Signature Validation Are Not Retained (Automated) | the benchmark gives no command |
| 7.1.2.4 | Ensure Manual Package Placement Does Not Bypass Signature Validation (Manual) | the benchmark gives no command |
| 7.1.2.5 | Ensure Access to Secure Upload Settings Is Restricted (Manual) | the benchmark gives no command |
| 7.1.2.6 | Ensure Signature Validation Failure Is Periodically Tested (Manual) | the benchmark gives no command |
| 7.1.3.1 | Ensure VOS Software Images Are Obtained from Versa- Approved Sources (Manual) | the benchmark gives no command |
| 7.1.3.2 | Ensure OS SPacks Are Obtained from Versa-Approved Sources (Manual) | the benchmark gives no command |
| 7.1.3.3 | Ensure Package Downloads Use Authenticated and Encrypted Transfer (Manual) | the benchmark gives no command |
| 7.1.3.4 | Ensure Package Fetch URLs Are Restricted to an Approved Allowlist (Manual) | the benchmark gives no command |
| 7.1.3.5 | Ensure Unapproved and Obsolete Packages Are Removed from the Repository (Manual) | the benchmark gives no command |
| 7.1.3.6 | Ensure Software Repository and Upload Privileges Are Restricted (Manual) | the benchmark gives no command |
| 7.1.3.7 | Ensure Internal Software Mirrors Preserve Provenance and Immutability (Manual) | the benchmark gives no command |
| 7.2.1 | Ensure iptables FORWARD Default Policy Is Configured (Automated) | the benchmark gives no command |
| 7.2.2 | Ensure iptables OUTPUT Default Policy Is Configured (Automated) | the benchmark gives no command |
| 7.2.3 | Ensure iptables INPUT Default Policy Is Configured (Automated) | the benchmark gives no command |
| 7.2.4 | Ensure iptables Is Installed (Automated) | the benchmark gives no command |
| 7.3.1.1 | Ensure SNMPv1 Is Disabled (Automated) | the benchmark gives no command |
| 7.3.1.2 | Ensure SNMPv2c Is Disabled (Automated) | the benchmark gives no command |
| 7.3.1.3 | Ensure SNMP Community Entries Are Removed (Automated) | the benchmark gives no command |
| 7.3.1.4 | Ensure SNMPv1 and SNMPv2c Trap Profiles Are Removed (Automated) | the benchmark gives no command |
| 7.3.2.1 | Ensure SNMPv3 Is the Only Enabled Agent Version (Automated) | the benchmark gives no command |
| 7.3.2.2 | Ensure SNMPv3 Local USM Users Are Configured (Automated) | the benchmark gives no command |
| 7.3.3.1 | Ensure SHA Authentication Is Used for SNMPv3 USM Users (Automated) | the benchmark gives no command |
| 7.3.3.2 | Ensure Authentication Is Required for All SNMPv3 Access (Automated) | the benchmark gives no command |
| 7.3.4.1 | Ensure Auth Priv Is Required for SNMPv3 Access (Automated) | the benchmark gives no command |
| 7.3.4.2 | Ensure AES Privacy Is Used for SNMPv3 (Automated) | the benchmark gives no command |
| 7.3.4.3 | Ensure SNMPv3 Notifications Use Privacy Security Level (Automated) | the benchmark gives no command |
| 7.3.4.4 | Ensure SNMPv3 Privacy Secrets Are Strong, Unique, and Separate (Manual) | the benchmark gives no command |
| 7.4.1.1 | Ensure NTP Is Used for System Time Synchronization (Automated) | the benchmark gives no command |
| 7.4.1.2 | Ensure Multiple NTP Servers Are Configured (Automated) | the benchmark gives no command |
| 7.4.1.3 | Ensure NTP Version 4 Is Configured (Automated) | the benchmark gives no command |
| 7.4.1.4 | Ensure All Approved NTP Server Entries Are Enabled (Automated) | the benchmark gives no command |
| 7.4.1.5 | Ensure NTP Synchronization and Service Health Are Monitored (Automated) | the benchmark gives no command |
| 7.4.1.6 | Ensure NTP iburst Is Enabled for Approved Servers (Automated) | the benchmark gives no command |
| 7.4.2.1 | Ensure NTP Authentication Is Configured for Every Server (Automated) | the benchmark gives no command |
| 7.4.2.2 | Ensure NTP Authentication Keys Are Marked as Trusted (Automated) | the benchmark gives no command |
| 7.4.2.3 | Ensure NTP Authentication Keys Are Strong and Unique (Manual) | the benchmark gives no command |
| 7.4.3.1 | Ensure Only Approved Authoritative NTP Sources Are Configured (Manual) | the benchmark gives no command |
| 7.4.3.2 | Ensure NTP Uses an Approved Routing Instance or Management Network (Manual) | the benchmark gives no command |
| 7.4.3.3 | Ensure Network Policy Permits NTP Only to Approved Servers (Manual) | the benchmark gives no command |
| 7.5.1.1 | Ensure BGP Peer Authentication Is Configured Using MD5 (Automated) | the benchmark gives no command |
| 7.5.1.2 | Ensure OSPFv2 Interfaces Use MD5 Authentication (Automated) | the benchmark gives no command |
| 7.5.1.3 | Ensure OSPFv2 Simple Password Authentication Is Not Used (Automated) | the benchmark gives no command |
| 7.5.1.4 | Ensure Non-Peering OSPF Interfaces Are Configured as Passive (Manual) | the benchmark gives no command |
| 7.5.1.5 | Ensure RIPv2 Interfaces Use MD5 Authentication (Automated) | the benchmark gives no command |
| 7.5.1.6 | Ensure Unused Dynamic Routing Protocols Are Disabled (Automated) | the benchmark gives no command |
| 7.5.2.1 | Ensure BGP Import Policies Are Configured for External Peers (Automated) | the benchmark gives no command |
| 7.5.2.2 | Ensure BGP Export Policies Are Configured for External Peers (Automated) | the benchmark gives no command |
| 7.5.2.3 | Ensure BGP Prefix Limits Are Configured (Automated) | the benchmark gives no command |
| 7.5.2.4 | Ensure Route Redistribution Is Restricted by Explicit Policies (Automated) | the benchmark gives no command |
| 7.5.2.5 | Ensure Default Routes Are Advertised Only Where Authorized (Manual) | the benchmark gives no command |
| 7.5.3.1 | Ensure IKEv2 Is Used for IPsec VPN Profiles (Automated) | the benchmark gives no command |
| 7.5.3.2 | Ensure Certificate-Based Authentication Is Used for IPsec VPNs (Automated) | the benchmark gives no command |
| 7.5.3.3 | Ensure Certificate Revocation Checking Is Enabled (Automated) | the benchmark gives no command |
| 7.5.3.4 | Ensure Weak IKE Hash Algorithms Are Not Configured (Automated) | the benchmark gives no command |
| 7.5.3.5 | Ensure Weak IKE Encryption Algorithms Are Not Configured (Automated) | the benchmark gives no command |
| 7.5.3.6 | Ensure Strong Diffie-Hellman Groups Are Configured for IKE (Automated) | the benchmark gives no command |
| 7.5.3.7 | Ensure Weak IPsec ESP Transforms Are Not Configured (Automated) | the benchmark gives no command |
| 7.5.3.8 | Ensure Perfect Forward Secrecy Is Enabled for IPsec (Automated) | the benchmark gives no command |
| 7.5.3.9 | Ensure IPsec Anti-Replay Protection Is Enabled (Automated) | the benchmark gives no command |
| 7.5.3.10 | Ensure IPsec and IKE Rekey Timers Are Configured (Automated) | the benchmark gives no command |
| 7.5.3.11 | Ensure IKE Authentication and IPsec State-Change Alarms Are Enabled (Automated) | the benchmark gives no command |
| 7.5.3.12 | Ensure IPsec Peer Identity Validation Is Configured (Automated) | the benchmark gives no command |
| 7.6.1.1 | Ensure Each Administrator Uses a Unique Local Account (Manual) | the benchmark gives no command |
| 7.6.1.2 | Ensure Default Local Accounts Are Secured (Manual) | the benchmark gives no command |
| 7.6.1.3 | Ensure Unnecessary Local User Accounts Are Removed or Set to No Login (Manual) | the benchmark gives no command |
| 7.6.1.4 | Ensure Shell Login Is Restricted to Authorized System Administrators (Manual) | the benchmark gives no command |
| 7.6.2.1 | Ensure Least-Privilege Roles Are Assigned to All Users (Manual) | the benchmark gives no command |
| 7.6.2.2 | Ensure the Admin Role Is Restricted to Authorized Administrators (Manual) | the benchmark gives no command |
| 7.6.2.3 | Ensure Read-Only Personnel Use the Operator Role (Manual) | the benchmark gives no command |
| 7.6.3.1 | Ensure Centralized TACACS+ or RADIUS Authentication Is Configured (Automated) | the benchmark gives no command |
| 7.6.3.2 | Ensure Redundant External AAA Servers Are Configured (Automated) | the benchmark gives no command |
| 7.6.3.3 | Ensure External AAA Accounting Is Enabled (Automated) | the benchmark gives no command |
| 7.6.3.4 | Ensure AAA Server Reachability Uses an Approved Management Path (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
