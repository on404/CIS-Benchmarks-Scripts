# CIS Ubuntu Linux 20.04 LTS STIG Benchmark v2.0.0

Working files for the CIS Ubuntu Linux 20.04 LTS STIG Benchmark v2.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Ubuntu_Linux_20.04_LTS_STIG_Benchmark_v2.0.0.xlsx` | All 389 recommendations with their audit and remediation details |
| `CIS_Ubuntu_Linux_20.04_LTS_STIG_Benchmark_v2.0.0.json` | The same recommendations as JSON |
| `l1_ubuntu_linux_20_04_lts_stig_v2.sh` | Shell script: 28 ready to run, 159 to review first |
| `l2_ubuntu_linux_20_04_lts_stig_v2.sh` | Shell script: 12 ready to run, 37 to review first |
| `stig_ubuntu_linux_20_04_lts_stig_v2.sh` | Shell script: 29 ready to run, 43 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 206 |
| L1 Server , L1 Workstation , STIG | 21 |
| L1 Server , L2 Workstation | 4 |
| L1 Server , L2 Workstation , STIG | 1 |
| L1 Server , STIG | 1 |
| L1 Workstation , L2 Server , STIG | 1 |
| L2 | 45 |
| L2 Server , L2 Workstation , STIG | 10 |
| STIG | 100 |

## Requirements

- Ubuntu Linux 20.04 LTS STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ubuntu_linux_20_04_lts_stig_v2.sh --show                 # list the settings and their commands
sudo ./l1_ubuntu_linux_20_04_lts_stig_v2.sh --apply           # run the ready settings
sudo ./l1_ubuntu_linux_20_04_lts_stig_v2.sh --apply --only ID # run one setting, also a review one
./l1_ubuntu_linux_20_04_lts_stig_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ubuntu_linux_20_04_lts_stig_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (234)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure cramfs kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.1.2 | Ensure freevxfs kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.1.3 | Ensure hfs kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.1.4 | Ensure hfsplus kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.1.5 | Ensure jffs2 kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.1.6 | Ensure overlayfs kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.1.7 | Ensure squashfs kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.1.8 | Ensure udf kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.1.9 | Ensure usb-storage kernel module is not available (Automated) | a long script had wrapped lines |
| 1.1.2.1.1 | Ensure /tmp is a separate partition (Automated) | it also needs file content or a setting that is not a command |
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
| 1.2.1 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.3.1 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 1.3.3 | Ensure authentication required for single user mode (Automated) | a mistake can block sign-in or start-up |
| 1.4.2 | Ensure address space layout randomization (ASLR) is enabled (Automated) | part of it is file content or output, not a command |
| 1.4.3 | Ensure ptrace_scope is restricted (Automated) | part of it is file content or output, not a command |
| 1.4.4 | Ensure prelink is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.4.6 | Ensure Automatic Error Reporting is not enabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 1.4.8 | Ensure core dumps are restricted (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.5.1.2 | Ensure AppArmor is enabled in the bootloader configuration (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.5.1.3 | Ensure AppArmor is installed, enabled, and active (Automated) | it has alternatives or conditions |
| 1.5.1.4 | Ensure all AppArmor Profiles are in enforce or complain mode (Automated) | it has alternatives or conditions |
| 1.6.1 | Ensure message of the day is configured properly (Automated) | it has alternatives or conditions |
| 1.6.4 | Ensure permissions on /etc/motd are configured (Automated) | it has alternatives or conditions |
| 1.7.1 | Ensure GNOME Display Manager is removed (Automated) | it removes software, so check that nothing needs it |
| 1.7.2 | Ensure GDM login banner is configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.7.3 | Ensure GDM disable-user-list option is enabled (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.7.4 | Ensure GDM screen locks when the user is idle (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.7.5 | Ensure GDM screen locks cannot be overridden (Automated) | a long script had wrapped lines |
| 1.7.6 | Ensure GDM automatic mounting of removable media is disabled (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.7.8 | Ensure GDM disabling automatic mounting of removable media is not overridden (Automated) | a long script had wrapped lines |
| 1.7.9 | Ensure GDM autorun-never is enabled (Automated) | a long script had wrapped lines |
| 1.7.10 | Ensure GDM autorun-never is not overridden (Automated) | a long script had wrapped lines |
| 1.7.12 | Ensure Standard Mandatory DoD Notice and Consent Banner displayed via a graphical user logon (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.7.13 | Ensure the graphical user Ctrl-Alt-Delete key sequence is disabled (Automated) | it also needs file content or a setting that is not a command |
| 1.8.1 | Ensure vlock is installed (Automated) | it has alternatives or conditions |
| 1.8.2 | Ensure Endpoint Security for Linux Threat Prevention is installed (Automated) | it has alternatives or conditions |
| 2.1.1.1 | Ensure a single time synchronization daemon is in use (Automated) | it also needs file content or a setting that is not a command; it removes software, so check that nothing needs it |
| 2.1.2.1 | Ensure chrony is configured with authorized timeserver (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.2.2 | Ensure chrony is running as user _chrony (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.2.3 | Ensure chrony is enabled and running (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.3.1 | Ensure systemd-timesyncd configured with authorized timeserver (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 2.1.3.2 | Ensure systemd-timesyncd is enabled and running (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 2.1.4.1 | Ensure ntp access control is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.4.2 | Ensure ntp is configured with authorized timeserver (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.4.3 | Ensure ntp is running as user ntp (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 2.1.4.4 | Ensure ntp is enabled and running (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.5 | Ensure system clocks are synchronize to the authoritative time source when the time difference is greater than one second (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.1.6 | Ensure system clocks are synchronized with a time server designated for the appropriate DoD network (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.1.7 | Ensure system timezone is set to UTC or GMT (Automated) | it has a placeholder to fill in |
| 2.2.1 | Ensure X Window System is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.2 | Ensure Avahi Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.3 | Ensure CUPS is not installed (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.4 | Ensure DHCP Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.5 | Ensure LDAP server is not installed (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.6 | Ensure NFS is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.7 | Ensure DNS Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.8 | Ensure FTP Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.9 | Ensure HTTP server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.10 | Ensure IMAP and POP3 server are not installed (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.11 | Ensure Samba is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.12 | Ensure HTTP Proxy Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.13 | Ensure SNMP Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.14 | Ensure NIS Server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.15 | Ensure dnsmasq is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.16 | Ensure mail transfer agent is configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.2.17 | Ensure telnetd is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.18 | Ensure rsync service is either not installed or is masked (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.19 | Ensure rsh-server is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.1 | Ensure NIS Client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.2 | Ensure rsh client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.3 | Ensure talk client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.5 | Ensure LDAP client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.6 | Ensure RPC is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.4 | Ensure nonessential services are removed or masked (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.1.2 | Ensure wireless interfaces are disabled (Automated) | a long script had wrapped lines; it turns off Wi-Fi |
| 3.1.3 | Ensure bluetooth services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.2.1 | Ensure dccp kernel module is not available (Automated) | a long script had wrapped lines |
| 3.2.2 | Ensure sctp kernel module is not available (Automated) | a long script had wrapped lines |
| 3.2.3 | Ensure rds kernel module is not available (Automated) | a long script had wrapped lines |
| 3.2.4 | Ensure tipc kernel module is not available (Automated) | a long script had wrapped lines |
| 3.3.1 | Ensure ip forwarding is disabled (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2 | Ensure packet redirect sending is disabled (Automated) | part of it is file content or output, not a command |
| 3.3.3 | Ensure bogus icmp responses are ignored (Automated) | part of it is file content or output, not a command |
| 3.3.4 | Ensure broadcast icmp requests are ignored (Automated) | part of it is file content or output, not a command |
| 3.3.5 | Ensure icmp redirects are not accepted (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 3.3.6 | Ensure secure icmp redirects are not accepted (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 3.3.7 | Ensure reverse path filtering is enabled (Automated) | part of it is file content or output, not a command |
| 3.3.8 | Ensure tcp syn Cookies is enabled (Automated) | part of it is file content or output, not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.9 | Ensure source routed packets are not accepted (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 3.3.10 | Ensure suspicious packets are logged (Automated) | part of it is file content or output, not a command |
| 3.3.11 | Ensure ipv6 router advertisements are not accepted (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; computers that get their IPv6 address automatically can lose it |
| 3.4.1.2 | Ensure iptables-persistent is not installed with ufw (Automated) | it removes software, so check that nothing needs it |
| 3.4.1.3 | Ensure ufw service is enabled (Automated) | a firewall change can cut off remote access |
| 3.4.1.4 | Ensure ufw loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.1.5 | Ensure ufw outbound connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.1.6 | Ensure ufw firewall rules exist for all open ports (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.4.1.7 | Ensure ufw default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.4.1.8 | Ensure UFW rate-limits impacted network interfaces (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.4.2.2 | Ensure ufw is uninstalled or disabled with nftables (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.4.2.3 | Ensure iptables are flushed with nftables (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.2.4 | Ensure a nftables table exists (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.2.5 | Ensure nftables base chains exist (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.2.6 | Ensure nftables loopback traffic is configured (Automated) | it has alternatives or conditions; a firewall change can cut off remote access |
| 3.4.2.7 | Ensure nftables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.2.8 | Ensure nftables default deny firewall policy (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 3.4.2.9 | Ensure nftables service is enabled (Automated) | a firewall change can cut off remote access |
| 3.4.2.10 | Ensure nftables rules are permanent (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 3.4.3.1.1 | Ensure iptables packages are installed (Automated) | a firewall change can cut off remote access |
| 3.4.3.1.2 | Ensure nftables is not installed with iptables (Automated) | it removes software, so check that nothing needs it |
| 3.4.3.1.3 | Ensure ufw is uninstalled or disabled with iptables (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access |
| 3.4.3.2.1 | Ensure iptables default deny firewall policy (Automated) | a firewall change can cut off remote access |
| 3.4.3.2.2 | Ensure iptables loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.3.2.3 | Ensure iptables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.3.2.4 | Ensure iptables firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 3.4.3.3.1 | Ensure ip6tables default deny firewall policy (Automated) | it has alternatives or conditions; a firewall change can cut off remote access |
| 3.4.3.3.2 | Ensure ip6tables loopback traffic is configured (Automated) | a firewall change can cut off remote access |
| 3.4.3.3.3 | Ensure ip6tables outbound and established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 3.4.3.3.4 | Ensure ip6tables firewall rules exist for all open ports (Automated) | it has a placeholder to fill in; a firewall change can cut off remote access |
| 4.1.1.8 | Ensure crontab is restricted to authorized users (Automated) | it has alternatives or conditions |
| 4.1.2.1 | Ensure at is restricted to authorized users (Automated) | it has alternatives or conditions |
| 4.2.2 | Ensure permissions on /etc/ssh/sshd_config are configured (Automated) | a mistake can block sign-in or start-up |
| 4.2.3 | Ensure permissions on SSH private host key files are configured (Automated) | a long script had wrapped lines |
| 4.2.4 | Ensure permissions on SSH public host key files are configured (Automated) | a long script had wrapped lines |
| 4.2.24 | Ensure network connections associated with SSH traffic are terminated after a period of inactivity (Automated) | it also needs file content or a setting that is not a command |
| 4.2.25 | Ensure network connections associated with SSH traffic are terminated at the end of the session or 10 minutes of inactivity (Automated) | it also needs file content or a setting that is not a command |
| 4.2.26 | Ensure Standard Mandatory DoD Notice and Consent Banner displayed before granting any local or remote connection to the system (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 4.2.27 | Ensure only FIPS validated MAC algorithms are used (Automated) | it also needs file content or a setting that is not a command |
| 4.2.28 | Ensure only FIPS validated Ciphers are used (Automated) | it also needs file content or a setting that is not a command |
| 4.2.30 | Ensure X11UseLocalhost is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.3.1 | Ensure sudo is installed (Automated) | it comes with an example to adapt |
| 4.3.4 | Ensure only users who need access to security functions are part of sudo group (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.3.8 | Ensure access to the su command is restricted (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 4.4.1.1 | Ensure new and changed passwords use pwquality (Automated) | it also needs file content or a setting that is not a command |
| 4.4.1.2 | Ensure password creation requirements are configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.4.3.1 | Ensure lockout for failed password attempts is configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.4.3.2 | Ensure lockout for three or more failed password attempts is configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 4.4.9 | Ensure all current passwords uses the configured hashing algorithm (Manual) | CIS marks it as Manual; a long script had wrapped lines; a mistake can block sign-in or start-up |
| 4.5.1.1 | Ensure minimum days between password changes is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.5.1.2 | Ensure password expiration is 365 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.5.1.3 | Ensure password expiration warning days is 7 or more (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.5.1.4 | Ensure inactive password lock is 30 days or less (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.5.1.7 | Ensure temporary accounts expiration time of 72 hours or less (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 4.5.1.8 | Ensure root account is locked (Automated) | a mistake can block sign-in or start-up |
| 4.5.1.9 | Ensure password expiration is 60 days or less (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 4.5.1.10 | Ensure emergency accounts are removed or disabled after 72 hours (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 4.5.1.11 | Ensure immediate change to a permanent password (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 4.5.2 | Ensure system accounts are secured (Automated) | a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 4.5.3 | Ensure default group for the root account is GID 0 (Automated) | a mistake can block sign-in or start-up |
| 4.5.4 | Ensure default user umask is 027 or more restrictive (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows |
| 4.6 | Ensure /etc/ssl/certs only contains certificate files whose sha256 fingerprint match the fingerprint of DoD PKI-established certificate authorities (Automated) | it turns off every trusted certificate authority except DoD PKI, so HTTPS and apt stop working unless the DoD certificates are installed first |
| 5.1.1.1.2 | Ensure systemd-journal-remote is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.1.1.3 | Ensure systemd-journal-remote is enabled (Manual) | CIS marks it as Manual |
| 5.1.1.3 | Ensure journald is configured to compress large log files (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.1.4 | Ensure journald is configured to write logfiles to persistent disk (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.1.5 | Ensure journald is not configured to send logs to rsyslog (Manual) | CIS marks it as Manual; a file has to be edited |
| 5.1.2.3 | Ensure journald is configured to send logs to rsyslog (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.4 | Ensure rsyslog default file permissions are configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.5 | Ensure logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.6 | Ensure rsyslog is configured to send logs to a remote log host (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.2.7 | Ensure remote access methods are monitored (Automated) | it also needs file content or a setting that is not a command |
| 5.1.2.8 | Ensure rsyslog is not configured to receive logs from a remote client (Automated) | it also needs file content or a setting that is not a command |
| 5.1.3.4 | Ensure all logfiles have appropriate access configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.2.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.2.1.4 | Ensure audit_backlog_limit is sufficient (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.2.2.5 | Ensure shut down by default upon audit failure (Automated) | it also needs file content or a setting that is not a command |
| 5.2.2.7 | Ensure sufficient storage capacity to store at least one week worth of audit records (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.2.2.8 | Ensure audit event multiplexor is configured to off-load audit logs onto a different system or storage media from the system being audited (Automated) | it has a placeholder to fill in |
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
| 5.2.3.22 | Ensure successful and unsuccessful uses of the ssh- agent command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.3.23 | Ensure successful and unsuccessful uses of the ssh- keysign command are collected (Automated) | it can cut off remote access |
| 5.2.3.24 | Ensure successful and unsuccessful attempts to use the fdisk command are recorded (Automated) | it restarts the computer or removes data |
| 5.2.3.27 | Ensure successful and unsuccessful attempts to use the sudoedit command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.3.28 | Ensure successful and unsuccessful attempts to use the crontab command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.3.30 | Ensure successful and unsuccessful attempts to use the chage command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 5.2.3.31 | Ensure successful and unsuccessful attempts to use the newgrp command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.3.32 | Ensure successful and unsuccessful attempts to use the gpasswd command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.3.33 | Ensure successful and unsuccessful attempts to use the unix_update command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.3.34 | Ensure successful and unsuccessful attempts to use the apparmor_parser command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.3.35 | Ensure successful and unsuccessful attempts to use the passwd command are recorded (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 5.2.3.36 | Ensure the running and on disk configuration is the same (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.2.3.37 | Ensure the audit configuration is immutable (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 5.2.4.3 | Ensure audit log files are mode 0600 or more restrictive (Automated) | part of it is file content or output, not a command |
| 5.2.4.7 | Ensure only authorized users own audit configuration files (Automated) | a command was rejoined from several lines |
| 5.3.2 | Ensure aide script to check file integrity is the default (Manual) | CIS marks it as Manual |
| 5.3.3 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 5.3.5 | Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated) | part of it is file content or output, not a command |
| 6.1.5 | Ensure permissions on /etc/shadow are configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.1.6 | Ensure permissions on /etc/shadow- are configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.1.7 | Ensure permissions on /etc/gshadow are configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.1.8 | Ensure permissions on /etc/gshadow- are configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.1.11 | Ensure world writable files and directories are secured (Automated) | a long script had wrapped lines |
| 6.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.4 | Ensure shadow group is empty (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 6.2.11 | Ensure local interactive user home directories are configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 6.2.12 | Ensure local interactive user dot files access is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |

## Not in the scripts (86)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.10 | Ensure data-at-rest encryption is enabled (Manual) | the benchmark gives no command |
| 1.1.1.11 | Ensure data-at-rest employs cryptographic mechanisms to prevent unauthorized modification (Manual) | the benchmark gives no command |
| 1.1.2.2.1 | Ensure /dev/shm is a separate partition (Automated) | the benchmark gives no command |
| 1.1.2.3.1 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.2.4.1 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.2.5.1 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.2.6.1 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.2.7.1 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.2.2 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.2.3 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.4 | Ensure apt is configured to prevent installation without verification of a recognized and approved digital signature (Automated) | the benchmark gives no command |
| 1.2.5 | Ensure the Advance Package Tool removes all software components after updated versions have been installed (Automated) | the benchmark gives no command |
| 1.4.1 | Ensure XD/NX support is enabled (Manual) | the benchmark gives no command |
| 1.4.5 | Ensure maxlogins is 10 or less (Automated) | the benchmark gives no command |
| 1.7.11 | Ensure XDCMP is not enabled (Automated) | the benchmark gives no command |
| 1.9.1 | Ensure FIPS mode is enabled (Automated) | the benchmark gives no command |
| 3.1.1 | Ensure IPv6 status is identified (Manual) | the benchmark gives no command |
| 4.2.5 | Ensure SSH access is limited (Automated) | the benchmark gives no command |
| 4.2.6 | Ensure SSH LogLevel is appropriate (Automated) | the benchmark gives no command |
| 4.2.7 | Ensure SSH PAM is enabled (Automated) | the benchmark gives no command |
| 4.2.8 | Ensure SSH root login is disabled (Automated) | the benchmark gives no command |
| 4.2.9 | Ensure SSH HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 4.2.10 | Ensure SSH PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 4.2.11 | Ensure SSH PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 4.2.12 | Ensure SSH IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 4.2.13 | Ensure SSH X11 forwarding is disabled (Automated) | the benchmark gives no command |
| 4.2.14 | Ensure only strong Ciphers are used (Automated) | the benchmark gives no command |
| 4.2.15 | Ensure only strong MAC algorithms are used (Automated) | the benchmark gives no command |
| 4.2.16 | Ensure only strong Key Exchange algorithms are used (Automated) | the benchmark gives no command |
| 4.2.17 | Ensure SSH AllowTcpForwarding is disabled (Automated) | the benchmark gives no command |
| 4.2.18 | Ensure SSH warning banner is configured (Automated) | the benchmark gives no command |
| 4.2.19 | Ensure SSH MaxAuthTries is set to 4 or less (Automated) | the benchmark gives no command |
| 4.2.20 | Ensure SSH MaxStartups is configured (Automated) | the benchmark gives no command |
| 4.2.21 | Ensure SSH LoginGraceTime is set to one minute or less (Automated) | the benchmark gives no command |
| 4.2.22 | Ensure SSH MaxSessions is set to 10 or less (Automated) | the benchmark gives no command |
| 4.2.23 | Ensure SSH Idle Timeout Interval is configured (Automated) | the benchmark gives no command |
| 4.2.29 | Ensure only FIPS validated Key Exchange algorithms are used (Automated) | the benchmark gives no command |
| 4.3.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 4.3.3 | Ensure sudo log file exists (Automated) | the benchmark gives no command |
| 4.3.5 | Ensure users must provide password for privilege escalation (Automated) | the benchmark gives no command |
| 4.3.6 | Ensure re-authentication for privilege escalation is not disabled globally (Automated) | the benchmark gives no command |
| 4.3.7 | Ensure sudo authentication timeout is configured correctly (Automated) | the benchmark gives no command |
| 4.4.1.3 | Ensure maximum number of same consecutive characters in a password is configured (Automated) | the benchmark gives no command |
| 4.4.1.4 | Ensure the number of changed characters in a new password is configured (Automated) | the benchmark gives no command |
| 4.4.1.5 | Ensure preventing the use of dictionary words for passwords is configured (Automated) | the benchmark gives no command |
| 4.4.1.6 | Ensure password includes at least one upper-case character (Automated) | the benchmark gives no command |
| 4.4.1.7 | Ensure password includes at least one lower-case character (Automated) | the benchmark gives no command |
| 4.4.1.8 | Ensure password includes at least one numeric character (Automated) | the benchmark gives no command |
| 4.4.1.9 | Ensure password includes at least one special character (Automated) | the benchmark gives no command |
| 4.4.1.10 | Ensure change of at least 8 characters when passwords are changed (Automated) | the benchmark gives no command |
| 4.4.1.11 | Ensure password is at least 15 characters (Automated) | the benchmark gives no command |
| 4.4.2.1 | Ensure password reuse is limited (Automated) | the benchmark gives no command |
| 4.4.4.1 | Ensure strong password hashing algorithm is configured (Automated) | the benchmark gives no command |
| 4.4.4.2 | Ensure pam modules do not include nullok (Automated) | the benchmark gives no command |
| 4.4.5.1 | Ensure PAM prohibits the use of cached authentications after one day (Automated) | the benchmark gives no command |
| 4.4.6.3 | Ensure authenticated identity is mapped to the user or group account for PKI-based authentication (Automated) | the benchmark gives no command |
| 4.4.6.4 | Ensure smart card logins for multifactor authentication for local and network access (Automated) | the benchmark gives no command |
| 4.4.6.5 | Ensure certificates are validated by constructing a certification path to an accepted trust anchor (Automated) | the benchmark gives no command |
| 4.4.6.6 | Ensure Personal Identity Verification credentials are electronically verified (Automated) | the benchmark gives no command |
| 4.4.6.7 | Ensure PKI local cache of revocation data (Automated) | the benchmark gives no command |
| 4.4.7.1 | Ensure last successful account logon is displayed upon logon (Automated) | the benchmark gives no command |
| 4.4.8.1 | Ensure login delay after failed logon attempt (Automated) | the benchmark gives no command |
| 4.5.1.5 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 4.5.1.6 | Ensure ENCRYPT_METHOD is SHA512 (Automated) | the benchmark gives no command |
| 4.5.5 | Ensure default user shell timeout is configured (Automated) | the benchmark gives no command |
| 4.5.6 | Ensure default user umask is 077 or more restrictive (Automated) | the benchmark gives no command |
| 4.5.7 | Ensure nologin is not listed in /etc/shells (Automated) | the benchmark gives no command |
| 4.5.8 | Ensure default user shell timeout is 600 seconds or less (Automated) | the benchmark gives no command |
| 5.1.1.2 | Ensure journald service is enabled (Automated) | the benchmark gives no command |
| 5.1.1.6 | Ensure journald log rotation is configured per site policy (Manual) | the benchmark gives no command |
| 5.1.1.7 | Ensure journald default file permissions configured (Manual) | the benchmark gives no command |
| 5.2.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 5.2.2.2 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 5.2.2.3 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 5.2.2.4 | Ensure crontab scrip running to offload audit events of standalone systems (Manual) | the benchmark gives no command |
| 5.2.2.6 | Ensure security personnel are notified when storage volume reaches 75 percent utilization (Manual) | the benchmark gives no command |
| 5.3.4 | Ensure System Administrator are notified of changes to the baseline configuration or anomalies (Automated) | the benchmark gives no command |
| 6.1.12 | Ensure no unowned or ungrouped files or directories exist (Automated) | the benchmark gives no command |
| 6.1.13 | Ensure SUID and SGID files are reviewed (Manual) | the benchmark gives no command |
| 6.2.3 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 6.2.5 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 6.2.6 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 6.2.7 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 6.2.8 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 6.2.9 | Ensure root PATH Integrity (Automated) | the benchmark gives no command |
| 6.2.10 | Ensure root is the only UID 0 account (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
