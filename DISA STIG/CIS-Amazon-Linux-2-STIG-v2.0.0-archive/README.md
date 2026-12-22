# CIS Amazon Linux 2 STIG Benchmark v2.0.0 (archived)

Working files for the CIS Amazon Linux 2 STIG Benchmark v2.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Amazon_Linux_2_STIG_Benchmark_v2.0.0_ARCHIVE.xlsx` | All 380 recommendations with their audit and remediation details |
| `CIS_Amazon_Linux_2_STIG_Benchmark_v2.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_amazon_linux_2_stig_v2.sh` | Shell script: 23 ready to run, 128 to review first |
| `l2_amazon_linux_2_stig_v2.sh` | Shell script: 2 ready to run, 9 to review first |
| `stig_amazon_linux_2_stig_v2.sh` | Shell script: 3 ready to run, 86 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 154 |
| L1 Server , L1 Workstation , STIG | 47 |
| L1 Server , L2 Workstation | 1 |
| L1 Server , L2 Workstation , STIG | 3 |
| L1 Server , STIG | 1 |
| L1 Workstation , L2 Server , STIG | 1 |
| L2 | 19 |
| L2 Server , L2 Workstation , STIG | 15 |
| STIG | 139 |

## Requirements

- Amazon Linux 2 STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_amazon_linux_2_stig_v2.sh --show                 # list the settings and their commands
sudo ./l1_amazon_linux_2_stig_v2.sh --apply           # run the ready settings
sudo ./l1_amazon_linux_2_stig_v2.sh --apply --only ID # run one setting, also a review one
./l1_amazon_linux_2_stig_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_amazon_linux_2_stig_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (220)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure mounting of cramfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.2 | Ensure mounting of squashfs filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.1.3 | Ensure mounting of udf filesystems is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.2 | Ensure /tmp is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.3 | Ensure noexec option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.4 | Ensure nodev option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.5 | Ensure nosuid option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.6 | Ensure /dev/shm is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.7 | Ensure noexec option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.8 | Ensure nodev option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.9 | Ensure nosuid option set on /dev/shm partition (Automated) | a file has to be edited |
| 1.1.12 | Ensure /var/tmp partition includes the noexec option (Automated) | a file has to be edited |
| 1.1.13 | Ensure /var/tmp partition includes the nodev option (Automated) | a file has to be edited |
| 1.1.14 | Ensure /var/tmp partition includes the nosuid option (Automated) | a file has to be edited |
| 1.1.18 | Ensure /home partition includes the nodev option (Automated) | a file has to be edited |
| 1.1.26 | Ensure all world-writable directories are group-owned. (Automated) | it has a placeholder to fill in |
| 1.1.27 | Disable Automounting (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.3.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.4.1 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; a long script had wrapped lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.4.2 | Ensure permissions on bootloader config are configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 1.4.4 | Ensure boot loader does not allow removable media (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 1.5.1 | Ensure core dumps are restricted (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.5.3 | Ensure address space layout randomization (ASLR) is enabled (Automated) | it also needs file content or a setting that is not a command |
| 1.5.4 | Ensure prelink is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.5.6 | Ensure the Ctrl-Alt-Delete key sequence is disabled. (Automated) | it also needs file content or a setting that is not a command |
| 1.5.8 | Ensure DNS is servers are configured (Automated) | it empties the DNS settings, so names stop working unless this machine resolves them itself |
| 1.5.9 | Ensure NIST FIPS-validated cryptography is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.6.1.2 | Ensure SELinux is not disabled in bootloader configuration (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.6.1.4 | Ensure the SELinux mode is enforcing or permissive (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.6.1.5 | Ensure the SELinux mode is enforcing (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.6.1.7 | Ensure SETroubleshoot is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.6.1.8 | Ensure the MCS Translation Service (mcstrans) is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.6.1.9 | Ensure non-privileged users are prevented from executing privileged functions (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.6.1.10 | Ensure system device files are labeled. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |
| 1.7.1 | Ensure message of the day is configured properly (Automated) | it has alternatives or conditions; a file has to be edited |
| 1.7.8 | Ensure the Standard Mandatory DoD Notice and Consent Banner are configured (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8.1 | Ensure GDM login banner is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8.2 | Ensure Standard Mandatory DoD Notice and Consent Banner displayed via a graphical user logon (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.8.3 | Ensure GDM session lock is enabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8.4 | Ensure the graphical user Ctrl-Alt-Delete key sequence is disabled (Automated) | it also needs file content or a setting that is not a command |
| 1.8.5 | Ensure users must authenticate users using MFA via a graphical user logon (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8.6 | Ensure GNOME Screensaver period of inactivity is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8.7 | Ensure screensaver lock-enabled is set (Automated) | it also needs file content or a setting that is not a command |
| 1.8.8 | Ensure overriding the screensaver lock-delay setting is prevented (Automated) | it also needs file content or a setting that is not a command |
| 1.8.9 | Ensure session idle-delay settings is enforced (Automated) | it also needs file content or a setting that is not a command |
| 1.8.10 | Ensure GNOME Idle activation is set (Automated) | it also needs file content or a setting that is not a command |
| 1.8.11 | Ensure the screensaver idle-activation-enabled setting (Automated) | it also needs file content or a setting that is not a command |
| 1.8.12 | Ensure GNOME Lock Delay is configured (Automated) | it also needs file content or a setting that is not a command |
| 1.8.15 | Ensure graphical user interface automounter is disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.9 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual |
| 2.1.1 | Ensure xinetd is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.1.1 | Ensure time synchronization is in use (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.2.1.3 | Ensure ntp is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.1.4 | Ensure internal information system clocks are synchronizing (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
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
| 2.2.16 | Ensure mail transfer agent is configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.17 | Ensure nfs-utils is not installed or the nfs-server service is masked (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.18 | Ensure rpcbind is not installed or the rpcbind services are masked (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.19 | Ensure rsync is not installed or the rsyncd service is masked (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.20 | Ensure the rsh package has been removed (Automated) | it removes software, so check that nothing needs it |
| 2.2.21 | Ensure the TFTP server has not been installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.25 | Ensure unrestricted mail relaying is prevented (Automated) | it also needs file content or a setting that is not a command |
| 2.3.1 | Ensure NIS Client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure rsh client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure talk client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure LDAP client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.4 | Ensure nonessential services are removed or masked (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.1.1 | Disable IPv6 (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 3.1.2 | Ensure wireless interfaces are disabled (Automated) | a long script had wrapped lines; it turns off Wi-Fi |
| 3.2.1 | Ensure IP forwarding is disabled (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.2.2 | Ensure packet redirect sending is disabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.1 | Ensure source routed packets are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 3.3.2 | Ensure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 3.3.3 | Ensure network interfaces are not in promiscuous mode (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.3.4 | Ensure secure ICMP redirects are not accepted (Automated) | it also needs file content or a setting that is not a command |
| 3.3.5 | Ensure suspicious packets are logged (Automated) | it also needs file content or a setting that is not a command |
| 3.3.6 | Ensure broadcast ICMP requests are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.3.7 | Ensure bogus ICMP responses are ignored (Automated) | it also needs file content or a setting that is not a command |
| 3.3.8 | Ensure Reverse Path Filtering is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.9 | Ensure TCP SYN Cookies is enabled (Automated) | it also needs file content or a setting that is not a command |
| 3.3.10 | Ensure IPv6 router advertisements are not accepted (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; computers that get their IPv6 address automatically can lose it |
| 3.5.1.2 | Ensure iptables-services not installed with firewalld (Automated) | it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.5.1.3 | Ensure nftables either not installed or masked with firewalld (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.5.1.4 | Ensure firewalld service enabled and running (Automated) | a firewall change can cut off remote access |
| 3.5.1.5 | Ensure firewalld default zone is set (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.1.6 | Ensure network interfaces are assigned to appropriate zone (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.1.7 | Ensure firewalld drops unnecessary services and ports (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.2.2 | Ensure firewalld is either not installed or masked with nftables (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.5.2.3 | Ensure iptables-services not installed with nftables (Automated) | it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.5.2.4 | Ensure iptables are flushed with nftables (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.2.5 | Ensure an nftables table exists (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.2.6 | Ensure nftables base chains exist (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.2.7 | Ensure nftables loopback traffic is configured (Automated) | it has alternatives or conditions; a firewall change can cut off remote access |
| 3.5.2.8 | Ensure nftables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.2.9 | Ensure nftables default deny firewall policy (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.5.2.10 | Ensure nftables service is enabled (Automated) | a firewall change can cut off remote access |
| 3.5.3.1.1 | Ensure iptables packages are installed (Automated) | a firewall change can cut off remote access |
| 3.5.3.1.2 | Ensure nftables is not installed with iptables (Automated) | it removes software, so check that nothing needs it |
| 3.5.3.1.3 | Ensure firewalld is either not installed or masked with iptables (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.5.3.2.1 | Ensure iptables loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.5.3.2.2 | Ensure iptables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.3.2.3 | Ensure iptables rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5.3.2.4 | Ensure iptables default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.5.3.2.5 | Ensure iptables rules are saved (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; the next step depends on what the command shows; a firewall change can cut off remote access |
| 3.5.3.2.6 | Ensure iptables is enabled and running (Automated) | a firewall change can cut off remote access |
| 3.5.3.3.1 | Ensure ip6tables loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.5.3.3.2 | Ensure ip6tables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.5.3.3.3 | Ensure ip6tables firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.5.3.3.4 | Ensure ip6tables default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.5.3.3.5 | Ensure ip6tables rules are saved (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; the next step depends on what the command shows; a firewall change can cut off remote access |
| 3.5.3.3.6 | Ensure ip6tables is enabled and running (Automated) | a firewall change can cut off remote access |
| 4.1.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.2.4 | Ensure system notification is sent out when volume is 75% full (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 4.1.2.7 | Ensure audit_backlog_limit is sufficient (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.1.2.10 | Ensure the auditing processing failures are handled. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.1.2.11 | Ensure off-load of audit logs. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.1.2.12 | Ensure action is taken when audisp-remote buffer is full (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.1.2.13 | Ensure off-loaded audit logs are labeled. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.1.3.10 | Ensure use of privileged commands is collected (Automated) | it has a placeholder to fill in |
| 4.1.3.15 | Ensure all uses of the passwd command are audited. (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.16 | Ensure auditing of the unix_chkpwd command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.17 | Ensure audit of the gpasswd command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.18 | Ensure audit all uses of chage (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.19 | Ensure audit all uses of the chsh command. (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.20 | Ensure audit the umount command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.21 | Ensure audit of postdrop command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.22 | Ensure audit of postqueue command. (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.23 | Ensure audit ssh-keysign command. (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.24 | Ensure audit of crontab command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.25 | Ensure audit of kmod command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.26 | Ensure audit of the rmdir syscall (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.27 | Ensure audit of unlink syscall (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.28 | Ensure audit unlinkat syscall (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.29 | Ensure audit pam_timestamp_check command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.30 | Ensure audit of the finit_module syscall (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.31 | Ensure audit of the create_module syscall (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.32 | Ensure auditing of all privileged functions (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.33 | Ensure audit of semanage command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.34 | Ensure audit of the setsebool command. (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.35 | Ensure audit of the chcon command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.36 | Ensure audit of the userhelper command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.37 | Ensure audit of the mount command and syscall (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.38 | Ensure audit of the su command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.39 | Ensure audit of setfiles command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.3.40 | Ensure audit all uses of the newgrp command (Automated) | it also needs file content or a setting that is not a command |
| 4.1.4.1 | Ensure Audit logs are owned by root and mode 0600 or less permissive (Automated) | it has a placeholder to fill in |
| 4.2.1.4 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 4.2.1.5 | Ensure rsyslog is configured to send logs to a remote log host (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 4.2.1.6 | Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it uses a value that you have to set first |
| 4.2.4 | Ensure permissions on all logfiles are configured (Manual) | CIS marks it as Manual |
| 5.1.1 | Ensure cron daemon is enabled and running (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.1.2 | Ensure permissions on /etc/crontab are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.1.3 | Ensure permissions on /etc/cron.hourly are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.1.4 | Ensure permissions on /etc/cron.daily are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.1.5 | Ensure permissions on /etc/cron.weekly are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.1.6 | Ensure permissions on /etc/cron.monthly are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.1.7 | Ensure permissions on /etc/cron.d are configured (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.1.8 | Ensure cron is restricted to authorized users (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.1.9 | Ensure at is restricted to authorized users (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 5.2.4 | Ensure users must provide password for escalation (Automated) | a file has to be edited; a mistake can block sign-in or start-up |
| 5.2.5 | Ensure users must re-authenticate for privilege escalation (Automated) | a file has to be edited; a mistake can block sign-in or start-up |
| 5.2.7 | Ensure sudo authentication timeout is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.3.1 | Ensure SSH is installed (Automated) | it can cut off remote access |
| 5.3.4 | Ensure permissions on SSH private host key files are configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.3.16 | Ensure only FIPS 140-2 ciphers are used for SSH (Automated) | it also needs file content or a setting that is not a command |
| 5.3.26 | Ensure RSA rhosts authentication is not allowed (Automated) | it also needs file content or a setting that is not a command |
| 5.3.27 | Ensure Printlastlog is enabled (Automated) | it also needs file content or a setting that is not a command |
| 5.3.28 | Ensure SSH IgnoreUserKnownHosts is enabled (Automated) | it also needs file content or a setting that is not a command |
| 5.3.30 | Ensure SSH does not permit GSSAPI (Automated) | it also needs file content or a setting that is not a command |
| 5.3.31 | Ensure SSH does not permit Kerberos authentication (Automated) | it also needs file content or a setting that is not a command |
| 5.3.32 | Ensure SSH performs checks of home directory configuration files (Automated) | it also needs file content or a setting that is not a command |
| 5.3.33 | Ensure SSH uses privilege separation (Automated) | it also needs file content or a setting that is not a command |
| 5.3.34 | Ensure SSH compressions setting is delayed (Automated) | it also needs file content or a setting that is not a command |
| 5.3.36 | Ensure no ".shosts" files exist on the system (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.3.37 | Ensure no "shosts.equiv" files exist on the system (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.4.3 | Ensure password hashing algorithm is SHA-512 (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.5.1.1 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.2 | Ensure minimum days between password changes is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.1.8 | Ensure password expiration is 60 Day maximum for existing passwords (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.5.2 | Ensure system accounts are secured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 5.5.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 5.5.5 | Ensure default user umask is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt |
| 5.5.7 | Ensure multi-factor authentication is enable for users (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.5.9 | Ensure local interactive user accounts umask is 077 (Automated) | it uses an example user name |
| 5.7 | Ensure access to the su command is restricted (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 6.1.15 | Ensure the file permissions ownership and group membership of system files and commands match the vendor values (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 6.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.4 | Ensure shadow group is empty (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 6.2.11 | Ensure all users' home directories exist (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.12 | Ensure users own their home directories (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.13 | Ensure users' home directories permissions are 750 or more restrictive (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.14 | Ensure users' dot files are not group or world writable (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.15 | Ensure no users have .forward files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.16 | Ensure no users have .netrc files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.17 | Ensure no users have .rhosts files (Automated) | a long script had wrapped lines; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 6.2.18 | Ensure there are no unnecessary accounts (Manual) | CIS marks it as Manual; it restarts the computer or removes data |
| 6.2.19 | Ensure all local interactive user home directories are group- owned (Automated) | it uses an example user name |
| 6.2.20 | Ensure that all files and directories contained in local interactive user home directories are owned by the user (Automated) | it has a placeholder to fill in; it uses an example user name; it comes with an example to adapt |
| 6.2.21 | Ensure local interactive user is a member of the group owner. (Automated) | it has a placeholder to fill in; it uses an example user name |
| 6.2.22 | Ensure users' files and directories within the home directory permissions are 750 or more restrictive (Automated) | it has a placeholder to fill in; it uses an example user name |
| 6.2.23 | Ensure local interactive users' dot files for are owned by the user or root. (Automated) | it uses an example user name; it comes with an example to adapt |
| 6.2.24 | Ensure local interactive users' dot files are group-owned by the users group or root. (Automated) | it has a placeholder to fill in; it uses an example user name |
| 6.2.25 | Ensure users' dot files have 0740 or less set. (Automated) | it has a placeholder to fill in; it uses an example user name; it comes with an example to adapt |

## Not in the scripts (132)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.10 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.11 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.15 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.16 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.1.17 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.19 | Ensure nosuid is set on users' home directories. (Automated) | the benchmark gives no command |
| 1.1.20 | Ensure removable media partitions include noexec option (Automated) | the benchmark gives no command |
| 1.1.21 | Ensure nodev option set on removable media partitions (Automated) | the benchmark gives no command |
| 1.1.22 | Ensure nosuid option set on removable media partitions (Automated) | the benchmark gives no command |
| 1.1.23 | Ensure noexec option is configured for NFS. (Automated) | the benchmark gives no command |
| 1.1.24 | Ensure nosuid option is set for NFS (Automated) | the benchmark gives no command |
| 1.1.28 | Disable USB Storage (Automated) | the benchmark gives no command |
| 1.2.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.2 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.2.3 | Ensure gpgcheck is globally activated (Automated) | the benchmark gives no command |
| 1.2.4 | Ensure software packages have been digitally signed by a Certificate Authority (CA) (Automated) | the benchmark gives no command |
| 1.2.5 | Ensure removal of software components after update (Automated) | the benchmark gives no command |
| 1.2.6 | Ensure the version of the operating system is an active vendor supported release (Manual) | the benchmark gives no command |
| 1.3.3 | Ensure AIDE is configured to verify ACLs (Manual) | the benchmark gives no command |
| 1.3.4 | Ensure AIDE is configured to verify XATTRS (Manual) | the benchmark gives no command |
| 1.3.5 | Ensure AIDE is configured to use FIPS 140-2 (Manual) | the benchmark gives no command |
| 1.4.3 | Ensure authentication required for single user mode (Automated) | the benchmark gives no command |
| 1.4.5 | Ensure version 7.2 or newer booted with a BIOS have a unique name for the grub superusers account (Manual) | the benchmark gives no command |
| 1.4.6 | Ensure version 7.2 or newer booted with UEFI have a unique name for the grub superusers account (Manual) | the benchmark gives no command |
| 1.5.2 | Ensure XD/NX support is enabled (Automated) | the benchmark gives no command |
| 1.5.5 | Ensure number of concurrent sessions is limited (Automated) | the benchmark gives no command |
| 1.6.1.3 | Ensure SELinux policy is configured (Automated) | the benchmark gives no command |
| 1.6.1.6 | Ensure no unconfined services exist (Automated) | the benchmark gives no command |
| 1.7.3 | Ensure the Standard Mandatory DoD Notice and Consent Banner are configured (Automated) | the benchmark gives no command |
| 1.8.13 | Ensure automatic logon via GUI is not allowed (Automated) | the benchmark gives no command |
| 1.8.14 | Ensure unrestricted logon is not allowed (Automated) | the benchmark gives no command |
| 1.11 | Ensure anti-virus is installed and running (Manual) | the benchmark gives no command |
| 1.12 | Ensure host-based intrusion detection tool is used (Manual) | the benchmark gives no command |
| 2.2.1.2 | Ensure chrony is configured (Automated) | the benchmark gives no command |
| 2.2.22 | Ensure TFTP daemon is configured to operate in secure mode (Automated) | the benchmark gives no command |
| 2.2.23 | Ensure default SNMP community strings don't exist (Automated) | the benchmark gives no command |
| 2.2.24 | Ensure NFS is configured to use RPCSEC_GSS (Automated) | the benchmark gives no command |
| 2.2.26 | Ensure ldap_tls_cacert is set for LDAP. (Automated) | the benchmark gives no command |
| 2.2.27 | Ensure ldap_id_use_start_tls is set for LDAP. (Automated) | the benchmark gives no command |
| 2.2.28 | Ensure ldap_tls_reqcert is set for LDAP (Automated) | the benchmark gives no command |
| 3.4.1 | Ensure DCCP is disabled (Automated) | the benchmark gives no command |
| 3.4.2 | Ensure SCTP is disabled (Automated) | the benchmark gives no command |
| 3.5.2.11 | Ensure nftables rules are permanent (Automated) | the benchmark gives no command |
| 3.5.4 | Ensure IP tunnels are not configured (Automated) | the benchmark gives no command |
| 4.1.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 4.1.2.2 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 4.1.2.3 | Ensure audit system is set to single when the disk is full. (Automated) | the benchmark gives no command |
| 4.1.2.5 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 4.1.2.6 | Ensure audit system action is defined for sending errors (Automated) | the benchmark gives no command |
| 4.1.2.8 | Ensure audit logs are stored on a different system. (Manual) | the benchmark gives no command |
| 4.1.2.9 | Ensure audit logs on separate system are encrypted. (Automated) | the benchmark gives no command |
| 4.1.3.1 | Ensure events that modify date and time information are collected (Automated) | the benchmark gives no command |
| 4.1.3.2 | Ensure system administrator command executions (sudo) are collected (Automated) | the benchmark gives no command |
| 4.1.3.3 | Ensure session initiation information is collected (Automated) | the benchmark gives no command |
| 4.1.3.4 | Ensure events that modify the system's Mandatory Access Controls are collected (Automated) | the benchmark gives no command |
| 4.1.3.5 | Ensure events that modify the system's network environment are collected (Automated) | the benchmark gives no command |
| 4.1.3.6 | Ensure successful file system mounts are collected (Automated) | the benchmark gives no command |
| 4.1.3.7 | Ensure kernel module loading and unloading is collected (Automated) | the benchmark gives no command |
| 4.1.3.8 | Ensure changes to system administration scope (sudoers) is collected (Automated) | the benchmark gives no command |
| 4.1.3.9 | Ensure file deletion events by users are collected (Automated) | the benchmark gives no command |
| 4.1.3.11 | Ensure unsuccessful unauthorized file access attempts are collected (Automated) | the benchmark gives no command |
| 4.1.3.12 | Ensure discretionary access control permission modification events are collected (Automated) | the benchmark gives no command |
| 4.1.3.13 | Ensure login and logout events are collected (Automated) | the benchmark gives no command |
| 4.1.3.14 | Ensure events that modify user/group information are collected (Automated) | the benchmark gives no command |
| 4.1.3.41 | Ensure the audit configuration is immutable (Automated) | the benchmark gives no command |
| 4.2.1.3 | Ensure rsyslog default file permissions configured (Automated) | the benchmark gives no command |
| 4.2.2.1 | Ensure journald is configured to send logs to rsyslog (Automated) | the benchmark gives no command |
| 4.2.2.2 | Ensure journald is configured to compress large log files (Automated) | the benchmark gives no command |
| 4.2.2.3 | Ensure journald is configured to write logfiles to persistent disk (Automated) | the benchmark gives no command |
| 4.2.3 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 5.2.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 5.2.3 | Ensure sudo log file exists (Automated) | the benchmark gives no command |
| 5.2.6 | Ensure the sudoers file restricts sudo access to authorized personnel (Automated) | the benchmark gives no command |
| 5.2.8 | Ensure users password required for privilege escalation when using sudo (Automated) | the benchmark gives no command |
| 5.3.6 | Ensure SSH access is limited (Automated) | the benchmark gives no command |
| 5.3.7 | Ensure SSH LogLevel is appropriate (Automated) | the benchmark gives no command |
| 5.3.8 | Ensure SSH X11 forwarding is disabled (Automated) | the benchmark gives no command |
| 5.3.9 | Ensure SSH MaxAuthTries is set to 4 or less (Automated) | the benchmark gives no command |
| 5.3.10 | Ensure SSH IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.3.11 | Ensure SSH HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.3.12 | Ensure SSH root login is disabled (Automated) | the benchmark gives no command |
| 5.3.13 | Ensure SSH PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 5.3.14 | Ensure SSH PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.3.15 | Ensure only strong Ciphers are used (Automated) | the benchmark gives no command |
| 5.3.17 | Ensure only strong MAC algorithms are used (Automated) | the benchmark gives no command |
| 5.3.18 | Ensure only strong Key Exchange algorithms are used (Automated) | the benchmark gives no command |
| 5.3.19 | Ensure SSH Idle Timeout Interval is configured (Automated) | the benchmark gives no command |
| 5.3.20 | Ensure SSH LoginGraceTime is set to one minute or less (Automated) | the benchmark gives no command |
| 5.3.21 | Ensure SSH warning banner is configured (Automated) | the benchmark gives no command |
| 5.3.22 | Ensure SSH PAM is enabled (Automated) | the benchmark gives no command |
| 5.3.23 | Ensure SSH AllowTcpForwarding is disabled (Automated) | the benchmark gives no command |
| 5.3.24 | Ensure SSH MaxStartups is configured (Automated) | the benchmark gives no command |
| 5.3.25 | Ensure SSH MaxSessions is limited (Automated) | the benchmark gives no command |
| 5.3.29 | Ensure SSH Protocol is set to 2 (Automated) | the benchmark gives no command |
| 5.3.35 | Ensure SSH X11UseLocalhost is enabled (Automated) | the benchmark gives no command |
| 5.4.1 | Ensure password creation requirements are configured (Automated) | the benchmark gives no command |
| 5.4.2 | Ensure lockout for failed password attempts is configured (Automated) | the benchmark gives no command |
| 5.4.4 | Ensure password reuse is limited (Automated) | the benchmark gives no command |
| 5.4.5 | Ensure system-auth is used when changing passwords (Automated) | the benchmark gives no command |
| 5.4.6 | Ensure no accounts are configured with blank or null passwords (Automated) | the benchmark gives no command |
| 5.4.7 | Ensure minimum and maximum requirements are set for password changes (Automated) | the benchmark gives no command |
| 5.4.8 | Ensure date and time of last successful logon (Automated) | the benchmark gives no command |
| 5.4.9 | Ensure multifactor authentication for access to privileged accounts (Automated) | the benchmark gives no command |
| 5.4.10 | Ensure certificate status checking for PKI authentication (Automated) | the benchmark gives no command |
| 5.4.11 | Ensure password prohibited reuse is at a minimum 5 (Automated) | the benchmark gives no command |
| 5.4.12 | Ensure accounts lock for a minimum of 15 minutes after three unsuccessful logon attempts within a 15-minute timeframe (Automated) | the benchmark gives no command |
| 5.4.13 | Ensure lockout for unsuccessful root logon attempts (Automated) | the benchmark gives no command |
| 5.5.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.5.1.6 | Ensure shadow file is configured to use only encrypted representations of passwords (Automated) | the benchmark gives no command |
| 5.5.1.7 | Ensure password expiration is 60 Day maximum for new users (Automated) | the benchmark gives no command |
| 5.5.1.9 | Ensure inactive password lock is 0 days (Automated) | the benchmark gives no command |
| 5.5.1.10 | Ensure delay between logon prompts on failure (Automated) | the benchmark gives no command |
| 5.5.4 | Ensure default user shell timeout is configured (Automated) | the benchmark gives no command |
| 5.5.6 | Ensure user and group account administration utilities are configured to store only encrypted representations of passwords (Automated) | the benchmark gives no command |
| 5.5.8 | Ensure Default user umask is 077 (Automated) | the benchmark gives no command |
| 5.5.10 | Ensure upon user creation a home directory is assigned. (Automated) | the benchmark gives no command |
| 5.6 | Ensure root login is restricted to system console (Manual) | the benchmark gives no command |
| 6.1.1 | Audit system file permissions (Manual) | the benchmark gives no command |
| 6.1.10 | Ensure no world writable files exist (Automated) | the benchmark gives no command |
| 6.1.11 | Ensure no unowned files or directories exist (Automated) | the benchmark gives no command |
| 6.1.12 | Ensure no ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.13 | Audit SUID executables (Manual) | the benchmark gives no command |
| 6.1.14 | Audit SGID executables (Manual) | the benchmark gives no command |
| 6.1.16 | Ensure all world-writable directorys are owned by root, sys, bin, or an application User Identifier (Manual) | the benchmark gives no command |
| 6.2.3 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.5 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.6 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 6.2.7 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.8 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.9 | Ensure root is the only UID 0 account (Automated) | the benchmark gives no command |
| 6.2.10 | Ensure root PATH Integrity (Automated) | the benchmark gives no command |
| 6.2.26 | Ensure local interactive users' dot files executable paths resolve to the users home directory. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
