# CIS Amazon Linux 2014.09-2015.03 Benchmark v1.1.0 (archived)

Working files for the CIS Amazon Linux 2014.09-2015.03 Benchmark v1.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Amazon_Linux_2014.09-2015.03_Benchmark_v1.1.0_ARCHIVE.xlsx` | All 202 recommendations with their audit and remediation details |
| `CIS_Amazon_Linux_2014.09-2015.03_Benchmark_v1.1.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_amazon_linux_2014_09_2015_03_v1.sh` | Shell script: 32 ready to run, 71 to review first |
| `l2_amazon_linux_2014_09_2015_03_v1.sh` | Shell script: 3 ready to run, 19 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 162 |
| L2 | 40 |

## Requirements

- Amazon Linux 2014.09-2015.03 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_amazon_linux_2014_09_2015_03_v1.sh --show                 # list the settings and their commands
sudo ./l1_amazon_linux_2014_09_2015_03_v1.sh --apply           # run the ready settings
sudo ./l1_amazon_linux_2014_09_2015_03_v1.sh --apply --only ID # run one setting, also a review one
./l1_amazon_linux_2014_09_2015_03_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_amazon_linux_2014_09_2015_03_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (90)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2 | Set nodev option for /tmp Partition (Scored) | a file has to be edited |
| 1.1.4 | Set noexec option for /tmp Partition (Scored) | a file has to be edited |
| 1.1.6 | Bind Mount the /var/tmp directory to /tmp (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.1.10 | Add nodev Option to /home (Scored) | a file has to be edited |
| 1.1.14 | Add nodev Option to /dev/shm Partition (Scored) | a file has to be edited |
| 1.1.15 | Add nosuid Option to /dev/shm Partition (Scored) | a file has to be edited |
| 1.1.16 | Add noexec Option to /dev/shm Partition (Scored) | a file has to be edited |
| 1.1.17 | Set Sticky Bit on All World-Writable Directories (Scored) | part of it is file content or output, not a command |
| 1.2.3 | Obtain Software Package Updates with yum (Not Scored) | CIS marks it as Manual |
| 1.3.1 | Install AIDE (Scored) | the command is printed as normal text and may be cut short, so compare it with the PDF |
| 1.3.2 | Implement Periodic Execution of File Integrity (Scored) | it also needs file content or a setting that is not a command |
| 1.4.4 | Remove SETroubleshoot (Scored) | it removes software, so check that nothing needs it |
| 1.4.5 | Remove MCS Translation Service (mcstrans) (Scored) | it removes software, so check that nothing needs it |
| 1.5.3 | Set Boot Loader Password (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 2.1.1 | Remove telnet-server (Scored) | it removes software, so check that nothing needs it |
| 2.1.2 | Remove telnet Clients (Scored) | it removes software, so check that nothing needs it |
| 2.1.3 | Remove rsh-server (Scored) | it removes software, so check that nothing needs it |
| 2.1.4 | Remove rsh (Scored) | it removes software, so check that nothing needs it |
| 2.1.5 | Remove NIS Client (Scored) | it removes software, so check that nothing needs it |
| 2.1.6 | Remove NIS Server (Scored) | it removes software, so check that nothing needs it |
| 2.1.7 | Remove tftp (Scored) | it removes software, so check that nothing needs it |
| 2.1.8 | Remove tftp-server (Scored) | it removes software, so check that nothing needs it |
| 2.1.9 | Remove talk (Scored) | it removes software, so check that nothing needs it |
| 2.1.10 | Remove talk-server (Scored) | it removes software, so check that nothing needs it |
| 2.1.11 | Remove xinetd (Scored) | it removes software, so check that nothing needs it |
| 3.2 | Remove the X Window System (Scored) | it also needs file content or a setting that is not a command; a file has to be edited; it removes software, so check that nothing needs it |
| 3.3 | Disable Avahi Server (Scored) | a file has to be edited |
| 3.4 | Disable Print Server - CUPS (Not Scored) | CIS marks it as Manual |
| 3.5 | Remove DHCP Server (Scored) | it removes software, so check that nothing needs it |
| 3.7 | Remove LDAP (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 3.8 | Disable NFS and RPC (Not Scored) | CIS marks it as Manual |
| 3.9 | Remove DNS Server (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 3.10 | Remove FTP Server (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 3.11 | Remove HTTP Server (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 3.12 | Remove Dovecot (IMAP and POP3 services) (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 3.13 | Remove Samba (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 3.14 | Remove HTTP Proxy Server (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 3.15 | Remove SNMP Server (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 3.16 | Configure Mail Transfer Agent for Local-Only Mode (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 4.1.1 | Disable IP Forwarding (Scored) | it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 4.1.2 | Disable Send Packet Redirects (Scored) | it also needs file content or a setting that is not a command |
| 4.2.1 | Disable Source Routed Packet Acceptance (Scored) | it also needs file content or a setting that is not a command |
| 4.2.2 | Disable ICMP Redirect Acceptance (Scored) | it also needs file content or a setting that is not a command |
| 4.2.3 | Disable Secure ICMP Redirect Acceptance (Scored) | it also needs file content or a setting that is not a command |
| 4.2.4 | Log Suspicious Packets (Scored) | it also needs file content or a setting that is not a command |
| 4.2.5 | Enable Ignore Broadcast Requests (Scored) | it also needs file content or a setting that is not a command |
| 4.2.6 | Enable Bad Error Message Protection (Scored) | it also needs file content or a setting that is not a command |
| 4.2.7 | Enable RFC-recommended Source Route Validation (Scored) | it also needs file content or a setting that is not a command |
| 4.2.8 | Enable TCP SYN Cookies (Scored) | it also needs file content or a setting that is not a command |
| 4.3.1.1 | Disable IPv6 Router Advertisements (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it |
| 4.3.1.2 | Disable IPv6 Redirect Acceptance (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 4.3.2 | Disable IPv6 (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 4.4.1 | Install TCP Wrappers (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.4.2 | Create /etc/hosts.allow (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.4.4 | Create /etc/hosts.deny (Not Scored) | CIS marks it as Manual |
| 4.5.1 | Disable DCCP (Not Scored) | CIS marks it as Manual |
| 4.5.2 | Disable SCTP (Not Scored) | CIS marks it as Manual |
| 4.5.3 | Disable RDS (Not Scored) | CIS marks it as Manual |
| 4.5.4 | Disable TIPC (Not Scored) | CIS marks it as Manual |
| 4.6 | Enable iptables (Scored) | it has alternatives or conditions; a firewall change can cut off remote access |
| 5.1.3 | Configure /etc/rsyslog.conf (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 5.1.4 | Create and Set Permissions on rsyslog Log Files (Scored) | it has a placeholder to fill in |
| 5.1.5 | Configure rsyslog to Send Logs to a Remote Log Host (Scored) | part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it uses example details, such as a company name or email, to replace with your own |
| 5.1.6 | Accept Remote rsyslog Messages Only on Designated Log Hosts (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 5.2.4 | Record Events That Modify Date and Time Information (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 5.2.5 | Record Events That Modify User/Group Information (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 5.2.6 | Record Events That Modify the System's Network Environment (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 5.2.7 | Record Events That Modify the System's Mandatory Access Controls (Scored) | it also needs file content or a setting that is not a command |
| 5.2.8 | Collect Login and Logout Events (Scored) | part of it is file content or output, not a command |
| 5.2.9 | Collect Session Initiation Information (Scored) | part of it is file content or output, not a command |
| 5.2.10 | Collect Discretionary Access Control Permission Modification Events (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 5.2.11 | Collect Unsuccessful Unauthorized Access Attempts to Files (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 5.2.13 | Collect Successful File System Mounts (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 5.2.14 | Collect File Deletion Events by User (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 5.2.15 | Collect Changes to System Administration Scope (sudoers) (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 5.2.16 | Collect System Administrator Actions (sudolog) (Scored) | part of it is file content or output, not a command |
| 6.1.1 | Enable anacron Daemon (Scored) | the next step depends on what the command shows |
| 6.3.1 | Upgrade Password Hashing Algorithm to SHA-512 (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 6.3.3 | Set Lockout for Failed Password Attempts (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 7.1.1 | Set Password Expiration Days (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 7.1.2 | Set Password Change Minimum Number of Days (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 7.2 | Disable System Accounts (Scored) | it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 7.3 | Set Default Group for root Account (Scored) | a mistake can block sign-in or start-up |
| 7.5 | Lock Inactive User Accounts (Scored) | a file has to be edited; the next step depends on what the command shows |
| 8.3 | Set GNOME Warning Banner (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in |
| 9.1.2 | Verify Permissions on /etc/passwd (Scored) | a mistake can block sign-in or start-up |
| 9.1.6 | Verify User/Group Ownership on /etc/passwd (Scored) | a mistake can block sign-in or start-up |
| 9.1.13 | Find SUID System Executables (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; the next step depends on what the command shows |
| 9.1.14 | Find SGID System Executables (Not Scored) | CIS marks it as Manual |
| 9.2.1 | Ensure Password Fields are Not Empty (Scored) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |

## Not in the scripts (77)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Create Separate Partition for /tmp (Scored) | the benchmark gives no command |
| 1.1.3 | Set nosuid option for /tmp Partition (Scored) | the benchmark gives no command |
| 1.1.5 | Create Separate Partition for /var (Scored) | the benchmark gives no command |
| 1.1.7 | Create Separate Partition for /var/log (Scored) | the benchmark gives no command |
| 1.1.8 | Create Separate Partition for /var/log/audit (Scored) | the benchmark gives no command |
| 1.1.9 | Create Separate Partition for /home (Scored) | the benchmark gives no command |
| 1.1.11 | Add nodev Option to Removable Media Partitions (Not Scored) | the benchmark gives no command |
| 1.1.12 | Add noexec Option to Removable Media Partitions (Not Scored) | the benchmark gives no command |
| 1.1.13 | Add nosuid Option to Removable Media Partitions (Not Scored) | the benchmark gives no command |
| 1.1.18 | Disable Mounting of cramfs Filesystems (Not Scored) | the benchmark gives no command |
| 1.1.19 | Disable Mounting of freevxfs Filesystems (Not Scored) | the benchmark gives no command |
| 1.1.20 | Disable Mounting of jffs2 Filesystems (Not Scored) | the benchmark gives no command |
| 1.1.21 | Disable Mounting of hfs Filesystems (Not Scored) | the benchmark gives no command |
| 1.1.22 | Disable Mounting of hfsplus Filesystems (Not Scored) | the benchmark gives no command |
| 1.1.23 | Disable Mounting of squashfs Filesystems (Not Scored) | the benchmark gives no command |
| 1.1.24 | Disable Mounting of udf Filesystems (Not Scored) | the benchmark gives no command |
| 1.2.2 | Verify that gpgcheck is Globally Activated (Scored) | the benchmark gives no command |
| 1.2.4 | Verify Package Integrity Using RPM (Not Scored) | the benchmark gives no command |
| 1.4.1 | Enable SELinux in /etc/grub.conf (Scored) | the benchmark gives no command |
| 1.4.2 | Set the SELinux State (Scored) | the benchmark gives no command |
| 1.4.3 | Set the SELinux Policy (Scored) | the benchmark gives no command |
| 1.4.6 | Check for Unconfined Daemons (Scored) | the benchmark gives no command |
| 1.6.1 | Restrict Core Dumps (Scored) | the benchmark gives no command |
| 1.6.2 | Enable Randomized Virtual Memory Region Placement (Scored) | the benchmark gives no command |
| 1.7 | Use the Latest OS Release (Not Scored) | the benchmark gives no command |
| 3.1 | Set Daemon umask (Scored) | the benchmark gives no command |
| 3.6 | Configure Network Time Protocol (NTP) (Scored) | the benchmark gives no command |
| 5.2.1.1 | Configure Audit Log Storage Size (Not Scored) | the benchmark gives no command |
| 5.2.1.2 | Disable System on Audit Log Full (Not Scored) | the benchmark gives no command |
| 5.2.1.3 | Keep All Auditing Information (Scored) | the benchmark gives no command |
| 5.2.3 | Enable Auditing for Processes That Start Prior to auditd (Scored) | the benchmark gives no command |
| 5.2.17 | Collect Kernel Module Loading and Unloading (Scored) | the benchmark gives no command |
| 5.2.18 | Make the Audit Configuration Immutable (Scored) | the benchmark gives no command |
| 5.3 | Configure logrotate (Not Scored) | the benchmark gives no command |
| 6.2.1 | Set SSH Protocol to 2 (Scored) | the benchmark gives no command |
| 6.2.2 | Set LogLevel to INFO (Scored) | the benchmark gives no command |
| 6.2.4 | Disable SSH X11 Forwarding (Scored) | the benchmark gives no command |
| 6.2.5 | Set SSH MaxAuthTries to 4 or Less (Scored) | the benchmark gives no command |
| 6.2.6 | Set SSH IgnoreRhosts to Yes (Scored) | the benchmark gives no command |
| 6.2.7 | Set SSH HostbasedAuthentication to No (Scored) | the benchmark gives no command |
| 6.2.8 | Disable SSH Root Login (Scored) | the benchmark gives no command |
| 6.2.9 | Set SSH PermitEmptyPasswords to No (Scored) | the benchmark gives no command |
| 6.2.10 | Do Not Allow Users to Set Environment Options (Scored) | the benchmark gives no command |
| 6.2.11 | Use Only Approved Cipher in Counter Mode (Scored) | the benchmark gives no command |
| 6.2.12 | Set Idle Timeout Interval for User Login (Scored) | the benchmark gives no command |
| 6.2.13 | Limit Access via SSH (Scored) | the benchmark gives no command |
| 6.2.14 | Set SSH Banner (Scored) | the benchmark gives no command |
| 6.3.2 | Set Password Creation Requirement Parameters Using pam_cracklib (Scored) | the benchmark gives no command |
| 6.3.4 | Limit Password Reuse (Scored) | the benchmark gives no command |
| 6.4 | Restrict root Login to System Console (Not Scored) | the benchmark gives no command |
| 6.5 | Restrict Access to the su Command (Scored) | the benchmark gives no command |
| 7.1.3 | Set Password Expiring Warning Days (Scored) | the benchmark gives no command |
| 7.4 | Set Default umask for Users (Scored) | the benchmark gives no command |
| 8.2 | Remove OS Information from Login Warning Banners (Scored) | the benchmark gives no command |
| 9.1.1 | Verify System File Permissions (Not Scored) | the benchmark gives no command |
| 9.1.10 | Find World Writable Files (Not Scored) | the benchmark gives no command |
| 9.1.11 | Find Un-owned Files and Directories (Scored) | the benchmark gives no command |
| 9.1.12 | Find Un-grouped Files and Directories (Scored) | the benchmark gives no command |
| 9.2.2 | Verify No Legacy "+" Entries Exist in /etc/passwd File (Scored) | the benchmark gives no command |
| 9.2.3 | Verify No Legacy "+" Entries Exist in /etc/shadow File (Scored) | the benchmark gives no command |
| 9.2.4 | Verify No Legacy "+" Entries Exist in /etc/group File (Scored) | the benchmark gives no command |
| 9.2.5 | Verify No UID 0 Accounts Exist Other Than root (Scored) | the benchmark gives no command |
| 9.2.6 | Ensure root PATH Integrity (Scored) | the benchmark gives no command |
| 9.2.7 | Check Permissions on User Home Directories (Scored) | the benchmark gives no command |
| 9.2.8 | Check User Dot File Permissions (Scored) | the benchmark gives no command |
| 9.2.9 | Check Permissions on User .netrc Files (Scored) | the benchmark gives no command |
| 9.2.10 | Check for Presence of User .rhosts Files (Scored) | the benchmark gives no command |
| 9.2.11 | Check Groups in /etc/passwd (Scored) | the benchmark gives no command |
| 9.2.12 | Check That Users Are Assigned Valid Home Directories (Scored) | the benchmark gives no command |
| 9.2.13 | Check User Home Directory Ownership (Scored) | the benchmark gives no command |
| 9.2.14 | Check for Duplicate UIDs (Scored) | the benchmark gives no command |
| 9.2.15 | Check for Duplicate GIDs (Scored) | the benchmark gives no command |
| 9.2.16 | Check That Reserved UIDs Are Assigned to System Accounts (Scored) | the benchmark gives no command |
| 9.2.17 | Check for Duplicate User Names (Scored) | the benchmark gives no command |
| 9.2.18 | Check for Duplicate Group Names (Scored) | the benchmark gives no command |
| 9.2.19 | Check for Presence of User .netrc Files (Scored) | the benchmark gives no command |
| 9.2.20 | Check for Presence of User .forward Files (Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
