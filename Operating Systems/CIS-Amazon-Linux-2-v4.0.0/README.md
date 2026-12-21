# CIS Amazon Linux 2 Benchmark v4.0.0

Working files for the CIS Amazon Linux 2 Benchmark v4.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Amazon_Linux_2_Benchmark_v4.0.0.xlsx` | All 287 recommendations with their audit and remediation details |
| `CIS_Amazon_Linux_2_Benchmark_v4.0.0.json` | The same recommendations as JSON |
| `l1_amazon_linux_2_v4.sh` | Shell script: 38 ready to run, 133 to review first |
| `l2_amazon_linux_2_v4.sh` | Shell script: 13 ready to run, 35 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 225 |
| L2 | 62 |

## Requirements

- Amazon Linux 2 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_amazon_linux_2_v4.sh --show                 # list the settings and their commands
sudo ./l1_amazon_linux_2_v4.sh --apply           # run the ready settings
sudo ./l1_amazon_linux_2_v4.sh --apply --only ID # run one setting, also a review one
./l1_amazon_linux_2_v4.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_amazon_linux_2_v4.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (168)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.2 | Ensure hfs kernel module is not available | part of it is file content or output, not a command |
| 1.1.1.4 | Ensure overlay kernel module is not available | it can stop Snap packages or Docker from working |
| 1.1.1.5 | Ensure squashfs kernel module is not available | it can stop Snap packages or Docker from working |
| 1.1.1.7 | Ensure unused filesystems kernel modules are not available | part of it is file content or output, not a command; a command was rejoined from several lines; a long script had wrapped lines; it has alternatives or conditions; it comes with an example to adapt |
| 1.1.2.1.1 | Ensure /tmp is tmpfs or a separate partition | it also needs file content or a setting that is not a command |
| 1.1.2.1.2 | Ensure nodev option set on /tmp partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.3 | Ensure nosuid option set on /tmp partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.4 | Ensure noexec option set on /tmp partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.2 | Ensure nodev option set on /dev/shm partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.3 | Ensure nosuid option set on /dev/shm partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.4 | Ensure noexec option set on /dev/shm partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.3.2 | Ensure nodev option set on /home partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.3.3 | Ensure nosuid option set on /home partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.4.2 | Ensure nodev option set on /var partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.4.3 | Ensure nosuid option set on /var partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.2 | Ensure nodev option set on /var/tmp partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.3 | Ensure nosuid option set on /var/tmp partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.4 | Ensure noexec option set on /var/tmp partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.2 | Ensure nodev option set on /var/log partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.3 | Ensure nosuid option set on /var/log partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.4 | Ensure noexec option set on /var/log partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.2 | Ensure nodev option set on /var/log/audit partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.3 | Ensure nosuid option set on /var/log/audit partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.4 | Ensure noexec option set on /var/log/audit partition | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.2.2 | Ensure gpgcheck is globally activated | the next step depends on what the command shows; it comes with an example to adapt |
| 1.2.5 | Ensure updates, patches, and additional security software are installed | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.4.1.2 | Ensure SELinux is not disabled in bootloader configuration | it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.4.1.4 | Ensure the SELinux mode is not disabled | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it restarts the computer or removes data |
| 1.4.1.5 | Ensure the SELinux mode is enforcing | it also needs file content or a setting that is not a command; a file has to be edited; it restarts the computer or removes data |
| 1.4.1.6 | Ensure no unconfined services exist | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt |
| 1.4.1.7 | Ensure the MCS Translation Service (mcstrans) is not installed | it removes software, so check that nothing needs it |
| 1.5.2 | Ensure fs.protected_hardlinks is configured | the next step depends on what the command shows |
| 1.5.3 | Ensure fs.protected_symlinks is configured | the next step depends on what the command shows |
| 1.5.4 | Ensure fs.suid_dumpable is configured | the next step depends on what the command shows |
| 1.5.5 | Ensure kernel.dmesg_restrict is configured | the next step depends on what the command shows |
| 1.5.6 | Ensure kernel.kptr_restrict is configured | it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.5.7 | Ensure kernel.yama.ptrace_scope is configured | it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.5.8 | Ensure kernel.randomize_va_space is configured | the next step depends on what the command shows |
| 1.6.1 | Ensure message of the day is configured properly | it has alternatives or conditions |
| 1.6.4 | Ensure access to /etc/motd is configured | it has alternatives or conditions |
| 2.1.3 | Ensure chrony is not run as the root user | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.1 | Ensure autofs services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.2 | Ensure avahi daemon services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.3 | Ensure dhcp server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.4 | Ensure dns server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.5 | Ensure dnsmasq services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.6 | Ensure samba file server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.7 | Ensure ftp server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.8 | Ensure message access server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.9 | Ensure network file system services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.10 | Ensure nis server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.11 | Ensure print server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.12 | Ensure rpcbind services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.13 | Ensure rsync services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.14 | Ensure snmp services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.15 | Ensure telnet server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.16 | Ensure tftp server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.17 | Ensure web proxy server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.18 | Ensure web server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.19 | Ensure xinetd services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.20 | Ensure X window server services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.21 | Ensure mail transfer agents are configured for local-only mode | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.22 | Ensure only approved services are listening on a network interface | it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.3.1 | Ensure ftp client is not installed | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure ldap client is not installed | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure nis client is not installed | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure tftp client is not installed | it removes software, so check that nothing needs it |
| 3.1.2 | Ensure wireless interfaces are not available | a long script had wrapped lines; it turns off Wi-Fi |
| 3.1.3 | Ensure bluetooth services are not in use | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.3.1.1 | Ensure net.ipv4.ip_forward is configured | the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.1.2 | Ensure net.ipv4.conf.all.forwarding is configured | the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.1.3 | Ensure net.ipv4.conf.default.forwarding is configured | the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.1.4 | Ensure net.ipv4.conf.all.send_redirects is configured | the next step depends on what the command shows |
| 3.3.1.5 | Ensure net.ipv4.conf.default.send_redirects is configured | the next step depends on what the command shows |
| 3.3.1.6 | Ensure net.ipv4.icmp_ignore_bogus_error_responses is configured | the next step depends on what the command shows |
| 3.3.1.7 | Ensure net.ipv4.icmp_echo_ignore_broadcasts is configured | the next step depends on what the command shows |
| 3.3.1.8 | Ensure net.ipv4.conf.all.accept_redirects is configured | the next step depends on what the command shows |
| 3.3.1.9 | Ensure net.ipv4.conf.default.accept_redirects is configured | the next step depends on what the command shows |
| 3.3.1.10 | Ensure net.ipv4.conf.all.secure_redirects is configured | the next step depends on what the command shows |
| 3.3.1.11 | Ensure net.ipv4.conf.default.secure_redirects is configured | the next step depends on what the command shows |
| 3.3.1.12 | Ensure net.ipv4.conf.all.rp_filter is configured | the next step depends on what the command shows |
| 3.3.1.13 | Ensure net.ipv4.conf.default.rp_filter is configured | the next step depends on what the command shows |
| 3.3.1.14 | Ensure net.ipv4.conf.all.accept_source_route is configured | the next step depends on what the command shows |
| 3.3.1.15 | Ensure net.ipv4.conf.default.accept_source_route is configured | the next step depends on what the command shows |
| 3.3.1.16 | Ensure net.ipv4.conf.all.log_martians is configured | the next step depends on what the command shows |
| 3.3.1.17 | Ensure net.ipv4.conf.default.log_martians is configured | the next step depends on what the command shows |
| 3.3.1.18 | Ensure net.ipv4.tcp_syncookies is configured | the next step depends on what the command shows |
| 3.3.2.1 | Ensure net.ipv6.conf.all.forwarding is configured | the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2.2 | Ensure net.ipv6.conf.default.forwarding is configured | the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2.3 | Ensure net.ipv6.conf.all.accept_redirects is configured | the next step depends on what the command shows |
| 3.3.2.4 | Ensure net.ipv6.conf.default.accept_redirects is configured | the next step depends on what the command shows |
| 3.3.2.5 | Ensure net.ipv6.conf.all.accept_source_route is configured | the next step depends on what the command shows |
| 3.3.2.6 | Ensure net.ipv6.conf.default.accept_source_route is configured | the next step depends on what the command shows |
| 3.3.2.7 | Ensure net.ipv6.conf.all.accept_ra is configured | the next step depends on what the command shows; computers that get their IPv6 address automatically can lose it |
| 3.3.2.8 | Ensure net.ipv6.conf.default.accept_ra is configured | the next step depends on what the command shows; computers that get their IPv6 address automatically can lose it |
| 4.1.2 | Ensure firewalld.service state is configured | a firewall change can cut off remote access |
| 4.1.3 | Ensure network interface zone is configured | it comes with an example to adapt; a firewall change can cut off remote access |
| 4.1.4 | Ensure firewalld active zone target is configured | it comes with an example to adapt; a firewall change can cut off remote access |
| 4.1.5 | Ensure firewalld loopback traffic is configured | it has alternatives or conditions; a firewall change can cut off remote access |
| 4.1.6 | Ensure firewalld loopback source address traffic is configured | a long script had wrapped lines; a firewall change can cut off remote access |
| 4.1.7 | Ensure firewalld services and ports are configured | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 4.1.8 | Configure firewall to drop all traffic | a firewall change can cut off remote access |
| 5.1.1.8 | Ensure access to crontab is configured | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.1.2.1 | Ensure access to at is configured | it has alternatives or conditions |
| 5.2.2 | Ensure access to SSH private host key files is configured | a long script had wrapped lines; it has alternatives or conditions |
| 5.2.3 | Ensure access to SSH public host key files is configured | a long script had wrapped lines |
| 5.2.5 | Ensure sshd Banner is configured | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 5.3.7 | Ensure access to the su command is restricted | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 5.4.1.1 | Ensure latest version of pam is installed | it has alternatives or conditions |
| 5.4.2.2.2 | Ensure password number of changed characters is configured | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.4.2.2.3 | Ensure password length is configured | a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 5.4.2.2.4 | Ensure password complexity is configured | a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 5.4.2.2.5 | Ensure password same consecutive characters is configured | a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 5.4.2.2.6 | Ensure password dictionary check is enabled | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.4.2.4.1 | Ensure pam_unix does not include nullok | a mistake can block sign-in or start-up |
| 5.5.1.1 | Ensure password expiration is configured | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.5.1.2 | Ensure minimum password days is configured | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.5.1.3 | Ensure password expiration warning days is configured | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.5.1.5 | Ensure inactive password lock is configured | it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.5.2.1 | Ensure root is the only UID 0 account | a mistake can block sign-in or start-up |
| 5.5.2.2 | Ensure root is the only GID 0 account | a mistake can block sign-in or start-up |
| 5.5.2.4 | Ensure root account access is controlled | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.5.2.7 | Ensure system accounts do not have a valid login shell | a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.5.2.8 | Ensure accounts without a valid login shell are locked | a long script had wrapped lines; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.3.2 | Ensure default user shell timeout is configured | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.5.3.3 | Ensure default user umask is configured | a long script had wrapped lines; it also needs file content or a setting that is not a command |
| 6.1.1.3 | Ensure journald Compress is configured | a long script had wrapped lines; it has alternatives or conditions |
| 6.1.1.4 | Ensure journald Storage is configured | a long script had wrapped lines; it has alternatives or conditions |
| 6.1.1.5 | Ensure journald ForwardToSyslog is configured | a long script had wrapped lines; it has alternatives or conditions |
| 6.1.1.6 | Ensure journald log file rotation is configured | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows |
| 6.1.2.2 | Ensure rsyslog service is enabled and active | it has alternatives or conditions |
| 6.1.2.3 | Ensure rsyslog log file creation mode is configured | it also needs file content or a setting that is not a command; a file has to be edited |
| 6.1.2.4 | Ensure rsyslog logging is configured | it also needs file content or a setting that is not a command; a file has to be edited |
| 6.1.2.5 | Ensure rsyslog is configured to send logs to a remote log host | it also needs file content or a setting that is not a command; a file has to be edited |
| 6.1.2.6 | Ensure rsyslog is not configured to receive logs from a remote client | it also needs file content or a setting that is not a command |
| 6.1.3.1 | Ensure access to all logfiles has been configured | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 6.2.1.2 | Ensure auditing for processes that start prior to auditd is enabled | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 6.2.1.3 | Ensure audit_backlog_limit is sufficient | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 6.2.3.1 | Ensure changes to system administration scope (sudoers) is collected | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.2 | Ensure actions as another user are always logged | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.3 | Ensure events that modify the sudo log file are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.4 | Ensure events that modify date and time information are collected | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.5 | Ensure events that modify the system's network environment are collected | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.6 | Ensure use of privileged commands are collected | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited |
| 6.2.3.7 | Ensure unsuccessful file access attempts are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.8 | Ensure events that modify user/group information are collected | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.9 | Ensure discretionary access control permission modification events are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.10 | Ensure successful file system mounts are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.11 | Ensure session initiation information is collected | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.12 | Ensure login and logout events are collected | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.13 | Ensure file deletion events by users are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.14 | Ensure events that modify the system's Mandatory Access Controls are collected | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.15 | Ensure successful and unsuccessful attempts to use the chcon command are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.16 | Ensure successful and unsuccessful attempts to use the setfacl command are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.17 | Ensure successful and unsuccessful attempts to use the chacl command are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.18 | Ensure successful and unsuccessful attempts to use the usermod command are collected | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.19 | Ensure kernel module loading unloading and modification is collected | a long script had wrapped lines; it has alternatives or conditions |
| 6.2.3.20 | Ensure the audit configuration is loaded regardless of errors | it has alternatives or conditions |
| 6.2.3.21 | Ensure the audit configuration is immutable | it has alternatives or conditions |
| 6.2.3.22 | Ensure the running and on disk configuration is the same | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.2 | Ensure filesystem integrity is regularly checked | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 6.3.3 | Ensure cryptographic mechanisms are used to protect the integrity of audit tools | part of it is file content or output, not a command; a long script had wrapped lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 7.1.11 | Ensure world writable files and directories are secured | a long script had wrapped lines |
| 7.2.1 | Ensure accounts in /etc/passwd use shadowed passwords | it has alternatives or conditions |
| 7.2.2 | Ensure /etc/shadow password fields are not empty | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 7.2.8 | Ensure local interactive user home directories are configured | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 7.2.9 | Ensure local interactive user dot files access is configured | a long script had wrapped lines; a mistake can block sign-in or start-up |

## Not in the scripts (68)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2.2.1 | Ensure /dev/shm is tmpfs | the benchmark gives no command |
| 1.1.2.3.1 | Ensure separate partition exists for /home | the benchmark gives no command |
| 1.1.2.4.1 | Ensure separate partition exists for /var | the benchmark gives no command |
| 1.1.2.5.1 | Ensure separate partition exists for /var/tmp | the benchmark gives no command |
| 1.1.2.6.1 | Ensure separate partition exists for /var/log | the benchmark gives no command |
| 1.1.2.7.1 | Ensure separate partition exists for /var/log/audit | the benchmark gives no command |
| 1.2.1 | Ensure GPG keys are configured | the benchmark gives no command |
| 1.2.3 | Ensure repo_gpgcheck is globally activated | the benchmark gives no command |
| 1.2.4 | Ensure package manager repositories are configured | the benchmark gives no command |
| 1.3.1 | Ensure authentication required for single user mode | the benchmark gives no command |
| 1.4.1.3 | Ensure SELinux policy is configured | the benchmark gives no command |
| 1.5.9 | Ensure systemd-coredump ProcessSizeMax is configured | the benchmark gives no command |
| 1.5.10 | Ensure systemd-coredump Storage is configured | the benchmark gives no command |
| 2.1.2 | Ensure chrony is configured | the benchmark gives no command |
| 3.1.1 | Ensure IPv6 status is identified | the benchmark gives no command |
| 5.2.4 | Ensure sshd access is configured | the benchmark gives no command |
| 5.2.6 | Ensure sshd Ciphers are configured | the benchmark gives no command |
| 5.2.7 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured | the benchmark gives no command |
| 5.2.8 | Ensure sshd DisableForwarding is enabled | the benchmark gives no command |
| 5.2.9 | Ensure sshd GSSAPIAuthentication is disabled | the benchmark gives no command |
| 5.2.10 | Ensure sshd HostbasedAuthentication is disabled | the benchmark gives no command |
| 5.2.11 | Ensure sshd IgnoreRhosts is enabled | the benchmark gives no command |
| 5.2.12 | Ensure sshd KexAlgorithms is configured | the benchmark gives no command |
| 5.2.13 | Ensure sshd LoginGraceTime is configured | the benchmark gives no command |
| 5.2.14 | Ensure sshd LogLevel is configured | the benchmark gives no command |
| 5.2.15 | Ensure sshd MACs are configured | the benchmark gives no command |
| 5.2.16 | Ensure sshd MaxAuthTries is configured | the benchmark gives no command |
| 5.2.17 | Ensure sshd MaxSessions is configured | the benchmark gives no command |
| 5.2.18 | Ensure sshd MaxStartups is configured | the benchmark gives no command |
| 5.2.19 | Ensure sshd PermitEmptyPasswords is disabled | the benchmark gives no command |
| 5.2.20 | Ensure sshd PermitRootLogin is disabled | the benchmark gives no command |
| 5.2.21 | Ensure sshd PermitUserEnvironment is disabled | the benchmark gives no command |
| 5.2.22 | Ensure sshd UsePAM is enabled | the benchmark gives no command |
| 5.3.2 | Ensure sudo commands use pty | the benchmark gives no command |
| 5.3.3 | Ensure sudo log file exists | the benchmark gives no command |
| 5.3.4 | Ensure users must provide password for escalation | the benchmark gives no command |
| 5.3.5 | Ensure re-authentication for privilege escalation is not disabled globally | the benchmark gives no command |
| 5.3.6 | Ensure sudo authentication timeout is configured correctly | the benchmark gives no command |
| 5.4.2.1.1 | Ensure pam_faillock module is enabled | the benchmark gives no command |
| 5.4.2.1.2 | Ensure password failed attempts lockout is configured | the benchmark gives no command |
| 5.4.2.1.3 | Ensure password unlock time is configured | the benchmark gives no command |
| 5.4.2.1.4 | Ensure password failed attempts lockout includes root account | the benchmark gives no command |
| 5.4.2.2.1 | Ensure pam_pwquality module is enabled | the benchmark gives no command |
| 5.4.2.3.1 | Ensure pam_pwhistory module is enabled | the benchmark gives no command |
| 5.4.2.3.2 | Ensure password history remember is configured | the benchmark gives no command |
| 5.4.2.3.3 | Ensure password history is enforced for the root user | the benchmark gives no command |
| 5.4.2.3.4 | Ensure pam_pwhistory includes use_authtok | the benchmark gives no command |
| 5.4.2.4.2 | Ensure pam_unix does not include remember | the benchmark gives no command |
| 5.4.2.4.3 | Ensure pam_unix includes a strong password hashing algorithm | the benchmark gives no command |
| 5.4.2.4.4 | Ensure pam_unix includes use_authtok | the benchmark gives no command |
| 5.5.1.4 | Ensure strong password hashing algorithm is configured | the benchmark gives no command |
| 5.5.1.6 | Ensure all users last password change date is in the past | the benchmark gives no command |
| 5.5.2.5 | Ensure root path integrity | the benchmark gives no command |
| 5.5.2.6 | Ensure root user umask is configured | the benchmark gives no command |
| 5.5.3.1 | Ensure nologin is not listed in /etc/shells | the benchmark gives no command |
| 6.1.1.7 | Ensure journald log file access is configured | the benchmark gives no command |
| 6.1.2.7 | Ensure logrotate is configured | the benchmark gives no command |
| 6.2.2.1 | Ensure audit log storage size is configured | the benchmark gives no command |
| 6.2.2.2 | Ensure audit logs are not automatically deleted | the benchmark gives no command |
| 6.2.2.3 | Ensure system is disabled when audit logs are full | the benchmark gives no command |
| 6.2.2.4 | Ensure system warns when audit logs are low on space | the benchmark gives no command |
| 7.1.12 | Ensure no files or directories without an owner and a group exist | the benchmark gives no command |
| 7.1.13 | Ensure SUID and SGID files are reviewed | the benchmark gives no command |
| 7.2.3 | Ensure all groups in /etc/passwd exist in /etc/group | the benchmark gives no command |
| 7.2.4 | Ensure no duplicate UIDs exist | the benchmark gives no command |
| 7.2.5 | Ensure no duplicate GIDs exist | the benchmark gives no command |
| 7.2.6 | Ensure no duplicate user names exist | the benchmark gives no command |
| 7.2.7 | Ensure no duplicate group names exist | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
