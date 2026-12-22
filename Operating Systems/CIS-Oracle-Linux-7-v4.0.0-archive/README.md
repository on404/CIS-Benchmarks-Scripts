# CIS Oracle Linux 7 Benchmark v4.0.0 (archived)

Working files for the CIS Oracle Linux 7 Benchmark v4.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Linux_7_Benchmark_v4.0.0_ARCHIVE.xlsx` | All 301 recommendations with their audit and remediation details |
| `CIS_Oracle_Linux_7_Benchmark_v4.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_oracle_linux_7_v4.sh` | Shell script: 33 ready to run, 147 to review first |
| `l2_oracle_linux_7_v4.sh` | Shell script: 12 ready to run, 39 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 234 |
| L1 Server , L2 Workstation | 6 |
| L1 Workstation , L2 Server | 2 |
| L2 | 59 |

## Requirements

- Oracle Linux 7 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oracle_linux_7_v4.sh --show                 # list the settings and their commands
sudo ./l1_oracle_linux_7_v4.sh --apply           # run the ready settings
sudo ./l1_oracle_linux_7_v4.sh --apply --only ID # run one setting, also a review one
./l1_oracle_linux_7_v4.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oracle_linux_7_v4.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (180)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure cramfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.2 | Ensure freevxfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.3 | Ensure hfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.4 | Ensure hfsplus kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.5 | Ensure jffs2 kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.6 | Ensure squashfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.7 | Ensure udf kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.8 | Ensure usb-storage kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.2.1.1 | Ensure /tmp is a separate partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.1.2.1.2 | Ensure nodev option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.3 | Ensure nosuid option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.4 | Ensure noexec option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.2 | Ensure nodev option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.3 | Ensure nosuid option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.4 | Ensure noexec option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.3.2 | Ensure nodev option set on /home partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.3.3 | Ensure nosuid option set on /home partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.4.2 | Ensure nodev option set on /var partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.4.3 | Ensure nosuid option set on /var partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.2 | Ensure nodev option set on /var/tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.3 | Ensure nosuid option set on /var/tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.4 | Ensure noexec option set on /var/tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.2 | Ensure nodev option set on /var/log partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.3 | Ensure nosuid option set on /var/log partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.4 | Ensure noexec option set on /var/log partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.2 | Ensure nodev option set on /var/log/audit partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.3 | Ensure nosuid option set on /var/log/audit partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.4 | Ensure noexec option set on /var/log/audit partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.2.2 | Ensure gpgcheck is globally activated (Automated) | the next step depends on what the command shows; it comes with an example to adapt |
| 1.2.5 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.3.1 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.3.2 | Ensure permissions on bootloader config are configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 1.5.1.2 | Ensure SELinux is not disabled in bootloader configuration (Automated) | it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.5.1.4 | Ensure the SELinux mode is not disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.5.1.5 | Ensure the SELinux mode is enforcing (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.5.1.7 | Ensure the MCS Translation Service (mcstrans) is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.5.1.8 | Ensure SETroubleshoot is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.6.1 | Ensure message of the day is configured properly (Automated) | it has alternatives or conditions; a file has to be edited |
| 1.6.4 | Ensure access to /etc/motd is configured (Automated) | it has alternatives or conditions |
| 1.7.1 | Ensure GNOME Display Manager is removed (Automated) | it removes software, so check that nothing needs it |
| 1.7.2 | Ensure GDM login banner is configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.7.3 | Ensure GDM disable-user-list option is enabled (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.7.4 | Ensure GDM screen locks when the user is idle (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.7.5 | Ensure GDM screen locks cannot be overridden (Automated) | a long script had wrapped lines |
| 1.7.6 | Ensure GDM automatic mounting of removable media is disabled (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.7.7 | Ensure GDM disabling automatic mounting of removable media is not overridden (Automated) | a long script had wrapped lines |
| 1.7.8 | Ensure GDM autorun-never is enabled (Automated) | a long script had wrapped lines |
| 1.7.9 | Ensure GDM autorun-never is not overridden (Automated) | a long script had wrapped lines |
| 2.1.3 | Ensure chrony is not run as the root user (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.1 | Ensure autofs services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.2 | Ensure avahi daemon services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.3 | Ensure dhcp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.4 | Ensure dns server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.5 | Ensure dnsmasq services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.6 | Ensure samba file server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.7 | Ensure ftp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.8 | Ensure message access server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.9 | Ensure network file system services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.10 | Ensure nis server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.11 | Ensure print server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.12 | Ensure rpcbind services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.13 | Ensure rsync services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.14 | Ensure snmp services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.15 | Ensure telnet server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.16 | Ensure tftp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.17 | Ensure web proxy server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.18 | Ensure web server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.19 | Ensure xinetd services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.20 | Ensure X window server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.21 | Ensure mail transfer agents are configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.22 | Ensure only approved services are listening on a network interface (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.3.1 | Ensure ftp client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure ldap client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure nis client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure tftp client is not installed (Automated) | it removes software, so check that nothing needs it |
| 3.1.2 | Ensure wireless interfaces are disabled (Automated) | a long script had wrapped lines; it turns off Wi-Fi |
| 3.1.3 | Ensure bluetooth services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.2.1 | Ensure dccp kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.2.2 | Ensure tipc kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.2.3 | Ensure rds kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.2.4 | Ensure sctp kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.3.1 | Ensure ip forwarding is disabled (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2 | Ensure packet redirect sending is disabled (Automated) | part of it is file content or output, not a command |
| 3.3.3 | Ensure bogus icmp responses are ignored (Automated) | part of it is file content or output, not a command |
| 3.3.4 | Ensure broadcast icmp requests are ignored (Automated) | part of it is file content or output, not a command |
| 3.3.5 | Ensure icmp redirects are not accepted (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 3.3.6 | Ensure secure icmp redirects are not accepted (Automated) | part of it is file content or output, not a command |
| 3.3.7 | Ensure reverse path filtering is enabled (Automated) | part of it is file content or output, not a command |
| 3.3.8 | Ensure source routed packets are not accepted (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 3.3.9 | Ensure suspicious packets are logged (Automated) | part of it is file content or output, not a command |
| 3.3.10 | Ensure tcp syn cookies is enabled (Automated) | part of it is file content or output, not a command |
| 3.3.11 | Ensure ipv6 router advertisements are not accepted (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; computers that get their IPv6 address automatically can lose it |
| 3.4.1.2 | Ensure a single firewall configuration utility is in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.4.2.2 | Ensure firewalld service enabled and running (Automated) | a firewall change can cut off remote access |
| 3.4.2.3 | Ensure firewalld drops unnecessary services and ports (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.2.4 | Ensure network interfaces are assigned to appropriate zone (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.3.2 | Ensure iptables are flushed with nftables (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.3.3 | Ensure an nftables table exists (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.3.4 | Ensure nftables base chains exist (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.3.5 | Ensure nftables loopback traffic is configured (Automated) | it has alternatives or conditions; a firewall change can cut off remote access |
| 3.4.3.6 | Ensure nftables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.3.7 | Ensure nftables default deny firewall policy (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.3.8 | Ensure nftables service is enabled and active (Automated) | a firewall change can cut off remote access |
| 3.4.4.1.1 | Ensure iptables packages are installed (Automated) | a firewall change can cut off remote access |
| 3.4.4.2.1 | Ensure iptables loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.4.2.2 | Ensure iptables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.4.2.3 | Ensure iptables rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.4.4.2.4 | Ensure iptables default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.4.4.2.5 | Ensure iptables rules are saved (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; the next step depends on what the command shows; a firewall change can cut off remote access |
| 3.4.4.2.6 | Ensure iptables service is enabled and active (Automated) | a firewall change can cut off remote access |
| 3.4.4.3.1 | Ensure ip6tables loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.4.3.2 | Ensure ip6tables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.4.3.3 | Ensure ip6tables firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.4.4.3.4 | Ensure ip6tables default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.4.4.3.5 | Ensure ip6tables rules are saved (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; the next step depends on what the command shows; a firewall change can cut off remote access |
| 3.4.4.3.6 | Ensure ip6tables is enabled and active (Automated) | a firewall change can cut off remote access |
| 4.1.1.8 | Ensure crontab is restricted to authorized users (Automated) | it has alternatives or conditions |
| 4.1.2.1 | Ensure at is restricted to authorized users (Automated) | it has alternatives or conditions |
| 4.2.1 | Ensure permissions on /etc/ssh/sshd_config are configured (Automated) | a mistake can block sign-in or start-up |
| 4.2.2 | Ensure permissions on SSH private host key files are configured (Automated) | a long script had wrapped lines |
| 4.2.3 | Ensure permissions on SSH public host key files are configured (Automated) | a long script had wrapped lines |
| 4.2.4 | Ensure sshd access is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.3.7 | Ensure access to the su command is restricted (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 4.4.1.1 | Ensure latest version of pam is installed (Automated) | it has alternatives or conditions |
| 4.4.2.2.2 | Ensure password number of changed characters is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 4.4.2.2.3 | Ensure password length is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 4.4.2.2.4 | Ensure password complexity is configured (Manual) | CIS marks it as Manual; a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 4.4.2.2.5 | Ensure password same consecutive characters is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 4.4.2.2.6 | Ensure password maximum sequential characters is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 4.4.2.2.7 | Ensure password dictionary check is enabled (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 4.5.1.2 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.5.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.5.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.5.2.1 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 4.5.2.3 | Ensure system accounts are secured (Automated) | it has a placeholder to fill in; the next step depends on what the command shows; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 4.5.2.4 | Ensure root password is set (Automated) | a mistake can block sign-in or start-up |
| 4.5.3.3 | Ensure default user umask is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.1.1.2 | Ensure rsyslog service is enabled (Manual) | CIS marks it as Manual |
| 5.1.1.3 | Ensure journald is configured to send logs to rsyslog (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.1.4 | Ensure rsyslog default file permissions are configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.1.5 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.1.6 | Ensure rsyslog is configured to send logs to a remote log host (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.1.7 | Ensure rsyslog is not configured to receive logs from a remote client (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.1.2.1.1 | Ensure systemd-journal-remote is installed (Manual) | CIS marks it as Manual |
| 5.1.2.1.2 | Ensure systemd-journal-remote is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.1.3 | Ensure systemd-journal-remote is enabled (Manual) | CIS marks it as Manual |
| 5.1.2.3 | Ensure journald is configured to compress large log files (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.4 | Ensure journald is configured to write logfiles to persistent disk (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.5 | Ensure journald is not configured to send logs to rsyslog (Manual) | CIS marks it as Manual; a file has to be edited |
| 5.1.4 | Ensure all logfiles have appropriate access configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.2.1.2 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.2.1.3 | Ensure audit_backlog_limit is sufficient (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.2.3.1 | Ensure changes to system administration scope (sudoers) is collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.2 | Ensure actions as another user are always logged (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.3 | Ensure events that modify the sudo log file are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.4 | Ensure events that modify date and time information are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.2.3.5 | Ensure events that modify the system's network environment are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 5.2.3.6 | Ensure use of privileged commands are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a file has to be edited; it uses a value that you have to set first; it comes with an example to adapt |
| 5.2.3.7 | Ensure unsuccessful file access attempts are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.8 | Ensure events that modify user/group information are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.9 | Ensure discretionary access control permission modification events are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.10 | Ensure successful file system mounts are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.11 | Ensure session initiation information is collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 5.2.3.12 | Ensure login and logout events are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.13 | Ensure file deletion events by users are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.14 | Ensure events that modify the system's Mandatory Access Controls are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 5.2.3.15 | Ensure successful and unsuccessful attempts to use the chcon command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.16 | Ensure successful and unsuccessful attempts to use the setfacl command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.17 | Ensure successful and unsuccessful attempts to use the chacl command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.18 | Ensure successful and unsuccessful attempts to use the usermod command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.2.3.19 | Ensure kernel module loading unloading and modification is collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 5.2.3.20 | Ensure the audit configuration is immutable (Automated) | it has alternatives or conditions |
| 5.2.3.21 | Ensure the running and on disk configuration is the same (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.3.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 6.1.11 | Ensure world writable files and directories are secured (Automated) | a long script had wrapped lines |
| 6.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions |
| 6.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.10 | Ensure local interactive user home directories are configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 6.2.11 | Ensure local interactive user dot files access is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |

## Not in the scripts (76)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2.2.1 | Ensure /dev/shm is a separate partition (Automated) | the benchmark gives no command |
| 1.1.2.3.1 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.2.4.1 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.2.5.1 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.2.6.1 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.2.7.1 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.2.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.3 | Ensure repo_gpgcheck is globally activated (Manual) | the benchmark gives no command |
| 1.2.4 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.3.3 | Ensure authentication required for single user mode (Automated) | the benchmark gives no command |
| 1.4.3 | Ensure core dump backtraces are disabled (Automated) | the benchmark gives no command |
| 1.4.4 | Ensure core dump storage is disabled (Automated) | the benchmark gives no command |
| 1.5.1.3 | Ensure SELinux policy is configured (Automated) | the benchmark gives no command |
| 1.5.1.6 | Ensure no unconfined services exist (Automated) | the benchmark gives no command |
| 1.7.10 | Ensure XDMCP is not enabled (Automated) | the benchmark gives no command |
| 2.1.2 | Ensure chrony is configured (Automated) | the benchmark gives no command |
| 3.1.1 | Ensure IPv6 status is identified (Manual) | the benchmark gives no command |
| 3.4.3.9 | Ensure nftables rules are permanent (Automated) | the benchmark gives no command |
| 4.2.5 | Ensure sshd Banner is configured (Automated) | the benchmark gives no command |
| 4.2.6 | Ensure sshd Ciphers are configured (Automated) | the benchmark gives no command |
| 4.2.7 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated) | the benchmark gives no command |
| 4.2.8 | Ensure sshd DisableForwarding is enabled (Automated) | the benchmark gives no command |
| 4.2.9 | Ensure sshd GSSAPIAuthentication is disabled (Automated) | the benchmark gives no command |
| 4.2.10 | Ensure sshd HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 4.2.11 | Ensure sshd IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 4.2.12 | Ensure sshd KexAlgorithms is configured (Automated) | the benchmark gives no command |
| 4.2.13 | Ensure sshd LoginGraceTime is configured (Automated) | the benchmark gives no command |
| 4.2.14 | Ensure sshd LogLevel is configured (Automated) | the benchmark gives no command |
| 4.2.15 | Ensure sshd MACs are configured (Automated) | the benchmark gives no command |
| 4.2.16 | Ensure sshd MaxAuthTries is configured (Automated) | the benchmark gives no command |
| 4.2.17 | Ensure sshd MaxSessions is configured (Automated) | the benchmark gives no command |
| 4.2.18 | Ensure sshd MaxStartups is configured (Automated) | the benchmark gives no command |
| 4.2.19 | Ensure sshd PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 4.2.20 | Ensure sshd PermitRootLogin is disabled (Automated) | the benchmark gives no command |
| 4.2.21 | Ensure sshd PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 4.2.22 | Ensure sshd UsePAM is enabled (Automated) | the benchmark gives no command |
| 4.3.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 4.3.3 | Ensure sudo log file exists (Automated) | the benchmark gives no command |
| 4.3.4 | Ensure users must provide password for escalation (Automated) | the benchmark gives no command |
| 4.3.5 | Ensure re-authentication for privilege escalation is not disabled globally (Automated) | the benchmark gives no command |
| 4.3.6 | Ensure sudo authentication timeout is configured correctly (Automated) | the benchmark gives no command |
| 4.4.2.1.1 | Ensure pam_faillock module is enabled (Automated) | the benchmark gives no command |
| 4.4.2.1.2 | Ensure password failed attempts lockout is configured (Automated) | the benchmark gives no command |
| 4.4.2.1.3 | Ensure password unlock time is configured (Automated) | the benchmark gives no command |
| 4.4.2.1.4 | Ensure password failed attempts lockout includes root account (Automated) | the benchmark gives no command |
| 4.4.2.2.1 | Ensure pam_pwquality module is enabled (Automated) | the benchmark gives no command |
| 4.4.2.3.1 | Ensure pam_pwhistory module is enabled (Automated) | the benchmark gives no command |
| 4.4.2.3.2 | Ensure password history remember is configured (Automated) | the benchmark gives no command |
| 4.4.2.3.3 | Ensure password history is enforced for the root user (Automated) | the benchmark gives no command |
| 4.4.2.3.4 | Ensure pam_pwhistory includes use_authtok (Automated) | the benchmark gives no command |
| 4.4.2.4.1 | Ensure pam_unix does not include nullok (Automated) | the benchmark gives no command |
| 4.4.2.4.2 | Ensure pam_unix does not include remember (Automated) | the benchmark gives no command |
| 4.4.2.4.3 | Ensure pam_unix includes a strong password hashing algorithm (Automated) | the benchmark gives no command |
| 4.4.2.4.4 | Ensure pam_unix includes use_authtok (Automated) | the benchmark gives no command |
| 4.5.1.1 | Ensure strong password hashing algorithm is configured (Automated) | the benchmark gives no command |
| 4.5.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 4.5.2.2 | Ensure root user umask is configured (Automated) | the benchmark gives no command |
| 4.5.3.1 | Ensure nologin is not listed in /etc/shells (Automated) | the benchmark gives no command |
| 4.5.3.2 | Ensure default user shell timeout is configured (Automated) | the benchmark gives no command |
| 5.1.2.2 | Ensure journald service is enabled (Automated) | the benchmark gives no command |
| 5.1.2.6 | Ensure journald log rotation is configured per site policy (Manual) | the benchmark gives no command |
| 5.1.3 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 5.2.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 5.2.2.2 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 5.2.2.3 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 5.2.2.4 | Ensure system warns when audit logs are low on space (Automated) | the benchmark gives no command |
| 6.1.12 | Ensure no unowned or ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.13 | Ensure SUID and SGID files are reviewed (Manual) | the benchmark gives no command |
| 6.1.14 | Audit system file permissions (Manual) | the benchmark gives no command |
| 6.2.3 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.4 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.5 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.6 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.7 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 6.2.8 | Ensure root path integrity (Automated) | the benchmark gives no command |
| 6.2.9 | Ensure root is the only UID 0 account (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
