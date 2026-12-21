# CIS Ubuntu 12.04 LTS Server Benchmark v1.1.0 (archived)

Working files for the CIS Ubuntu 12.04 LTS Server Benchmark v1.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Ubuntu_12.04_LTS_Server_Benchmark_v1.1.0_ARCHIVE.xlsx` | All 180 recommendations with their audit and remediation details |
| `CIS_Ubuntu_12.04_LTS_Server_Benchmark_v1.1.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ubuntu_12_04_lts_server_v1.sh` | Shell script: 17 ready to run, 64 to review first |
| `l2_ubuntu_12_04_lts_server_v1.sh` | Shell script: 2 ready to run, 15 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 151 |
| L2 | 27 |
| L2 , L1 | 2 |

## Requirements

- Ubuntu 12.04 LTS Server (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ubuntu_12_04_lts_server_v1.sh --show                 # list the settings and their commands
sudo ./l1_ubuntu_12_04_lts_server_v1.sh --apply           # run the ready settings
sudo ./l1_ubuntu_12_04_lts_server_v1.sh --apply --only ID # run one setting, also a review one
./l1_ubuntu_12_04_lts_server_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ubuntu_12_04_lts_server_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (77)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Install Updates, Patches and Additional Security Software (Not Scored) | CIS marks it as Manual |
| 2.2 | Set nodev option for /tmp Partition (Scored) | a file has to be edited |
| 2.3 | Set nosuid option for /tmp Partition (Scored) | a file has to be edited |
| 2.4 | Set noexec option for /tmp Partition (Scored) | a file has to be edited |
| 2.6 | Bind Mount the /var/tmp directory to /tmp (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.10 | Add nodev Option to /home (Scored) | a file has to be edited |
| 2.14 | Add nodev Option to /run/shm Partition (Scored) | a file has to be edited |
| 2.15 | Add nosuid Option to /run/shm Partition (Scored) | a file has to be edited |
| 2.16 | Add noexec Option to /run/shm Partition (Scored) | a file has to be edited |
| 2.17 | Set Sticky Bit on All World-Writable Directories (Scored) | part of it is file content or output, not a command |
| 3.3 | Set Boot Loader Password (Scored) | part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 3.4 | Require Authentication for Single-User Mode (Scored) | a mistake can block sign-in or start-up |
| 4.4 | Disable Prelink (Scored) | it removes software, so check that nothing needs it |
| 4.5 | Activate AppArmor (Scored) | it also needs file content or a setting that is not a command; it removes software, so check that nothing needs it |
| 5.1.3 | Ensure rsh client is not installed (Scored) | it removes software, so check that nothing needs it |
| 5.1.5 | Ensure talk client is not installed (Scored) | it removes software, so check that nothing needs it |
| 6.1 | Ensure the X Window system is not installed (Scored) | it removes software, so check that nothing needs it |
| 6.2 | Ensure Avahi Server is not enabled (Scored) | part of it is file content or output, not a command |
| 6.3 | Ensure print server is not enabled (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command |
| 6.5 | Configure Network Time Protocol (NTP) (Scored) | it also needs file content or a setting that is not a command |
| 6.6 | Ensure LDAP is not enabled (Not Scored) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 6.7 | Ensure NFS and RPC are not enabled (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 6.8 | Ensure DNS Server is not enabled (Not Scored) | CIS marks it as Manual |
| 6.10 | Ensure HTTP Server is not enabled (Not Scored) | CIS marks it as Manual |
| 6.14 | Ensure SNMP Server is not enabled (Not Scored) | CIS marks it as Manual |
| 6.15 | Configure Mail Transfer Agent for Local-Only Mode (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 6.17 | Ensure Biosdevname is not enabled (Scored) | it removes software, so check that nothing needs it |
| 7.1.1 | Disable IP Forwarding (Scored) | it also needs file content or a setting that is not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 7.1.2 | Disable Send Packet Redirects (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 7.2.1 | Disable Source Routed Packet Acceptance (Scored) | it also needs file content or a setting that is not a command |
| 7.2.2 | Disable ICMP Redirect Acceptance (Scored) | it also needs file content or a setting that is not a command |
| 7.2.3 | Disable Secure ICMP Redirect Acceptance (Scored) | it also needs file content or a setting that is not a command |
| 7.2.4 | Log Suspicious Packets (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 7.2.5 | Enable Ignore Broadcast Requests (Scored) | it also needs file content or a setting that is not a command |
| 7.2.6 | Enable Bad Error Message Protection (Scored) | it also needs file content or a setting that is not a command |
| 7.2.7 | Enable RFC-recommended Source Route Validation (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 7.2.8 | Enable TCP SYN Cookies (Scored) | it also needs file content or a setting that is not a command |
| 7.3.1 | Disable IPv6 Router Advertisements (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; computers that get their IPv6 address automatically can lose it |
| 7.3.2 | Disable IPv6 Redirect Acceptance (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 7.3.3 | Disable IPv6 (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 7.4.1 | Install TCP Wrappers (Scored) | it has a placeholder to fill in |
| 7.4.2 | Create /etc/hosts.allow (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.4.4 | Create /etc/hosts.deny (Not Scored) | CIS marks it as Manual |
| 7.5.1 | Disable DCCP (Not Scored) | CIS marks it as Manual |
| 7.5.2 | Disable SCTP (Not Scored) | CIS marks it as Manual |
| 7.5.3 | Disable RDS (Not Scored) | CIS marks it as Manual |
| 7.5.4 | Disable TIPC (Not Scored) | CIS marks it as Manual |
| 7.6 | Deactivate Wireless Interfaces (Not Scored) | CIS marks it as Manual; it turns off Wi-Fi |
| 7.7 | Ensure Firewall is active (Scored) | it has alternatives or conditions; a firewall change can cut off remote access |
| 8.1.3 | Enable Auditing for Processes That Start Prior to auditd (Scored) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 8.1.4 | Record Events That Modify Date and Time Information (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 8.1.5 | Record Events That Modify User/Group Information (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 8.1.6 | Record Events That Modify the System's Network Environment (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 8.1.7 | Record Events That Modify the System's Mandatory Access Controls (Scored) | part of it is file content or output, not a command |
| 8.1.8 | Collect Login and Logout Events (Scored) | part of it is file content or output, not a command |
| 8.1.9 | Collect Session Initiation Information (Scored) | part of it is file content or output, not a command |
| 8.1.10 | Collect Discretionary Access Control Permission Modification Events (Scored) | part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited |
| 8.1.11 | Collect Unsuccessful Unauthorized Access Attempts to Files (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 8.1.12 | Collect Use of Privileged Commands (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 8.1.14 | Collect File Deletion Events by User (Scored) | part of it is file content or output, not a command; a file has to be edited |
| 8.1.15 | Collect Changes to System Administration Scope (sudoers) (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 8.1.16 | Collect System Administrator Actions (sudolog) (Scored) | part of it is file content or output, not a command |
| 8.2.3 | Configure /etc/rsyslog.conf (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 8.2.4 | Create and Set Permissions on rsyslog Log Files (Scored) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 8.2.5 | Configure rsyslog to Send Logs to a Remote Log Host (Scored) | part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it uses example details, such as a company name or email, to replace with your own |
| 8.2.6 | Accept Remote rsyslog Messages Only on Designated Log Hosts (Not Scored) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 8.3.2 | Implement Periodic Execution of File Integrity (Scored) | it also needs file content or a setting that is not a command; a file has to be edited |
| 9.2.3 | Limit Password Reuse (Scored) | it also needs file content or a setting that is not a command; it can cut off remote access |
| 10.1.1 | Set Password Expiration Days (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 10.1.2 | Set Password Change Minimum Number of Days (Scored) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 10.2 | Disable System Accounts (Scored) | it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 10.3 | Set Default Group for root Account (Scored) | a mistake can block sign-in or start-up |
| 10.5 | Lock Inactive User Accounts (Scored) | a file has to be edited; the next step depends on what the command shows |
| 11.1 | Set Warning Banner for Standard Login Services (Scored) | part of it is file content or output, not a command |
| 12.1 | Verify Permissions on /etc/passwd (Scored) | a mistake can block sign-in or start-up |
| 12.4 | Verify User/Group Ownership on /etc/passwd (Scored) | a mistake can block sign-in or start-up |
| 13.1 | Ensure Password Fields are Not Empty (Scored) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |

## Not in the scripts (84)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Create Separate Partition for /tmp (Scored) | the benchmark gives no command |
| 2.5 | Create Separate Partition for /var (Scored) | the benchmark gives no command |
| 2.7 | Create Separate Partition for /var/log (Scored) | the benchmark gives no command |
| 2.8 | Create Separate Partition for /var/log/audit (Scored) | the benchmark gives no command |
| 2.9 | Create Separate Partition for /home (Scored) | the benchmark gives no command |
| 2.11 | Add nodev Option to Removable Media Partitions (Not Scored) | the benchmark gives no command |
| 2.12 | Add noexec Option to Removable Media Partitions (Not Scored) | the benchmark gives no command |
| 2.13 | Add nosuid Option to Removable Media Partitions (Not Scored) | the benchmark gives no command |
| 2.18 | Disable Mounting of cramfs Filesystems (Not Scored) | the benchmark gives no command |
| 2.19 | Disable Mounting of freevxfs Filesystems (Not Scored) | the benchmark gives no command |
| 2.20 | Disable Mounting of jffs2 Filesystems (Not Scored) | the benchmark gives no command |
| 2.21 | Disable Mounting of hfs Filesystems (Not Scored) | the benchmark gives no command |
| 2.22 | Disable Mounting of hfsplus Filesystems (Not Scored) | the benchmark gives no command |
| 2.23 | Disable Mounting of squashfs Filesystems (Not Scored) | the benchmark gives no command |
| 2.24 | Disable Mounting of udf Filesystems (Not Scored) | the benchmark gives no command |
| 2.25 | Disable Automounting (Scored) | the benchmark gives no command |
| 4.1 | Restrict Core Dumps (Scored) | the benchmark gives no command |
| 4.2 | Enable XD/NX Support on 32-bit x86 Systems (Not Scored) | the benchmark gives no command |
| 4.3 | Enable Randomized Virtual Memory Region Placement (Scored) | the benchmark gives no command |
| 5.1.2 | Ensure rsh server is not enabled (Scored) | the benchmark gives no command |
| 5.1.4 | Ensure talk server is not enabled (Scored) | the benchmark gives no command |
| 5.1.6 | Ensure telnet server is not enabled (Scored) | the benchmark gives no command |
| 5.1.7 | Ensure tftp-server is not enabled (Scored) | the benchmark gives no command |
| 5.1.8 | Ensure xinetd is not enabled (Scored) | the benchmark gives no command |
| 5.2 | Ensure chargen is not enabled (Scored) | the benchmark gives no command |
| 5.3 | Ensure daytime is not enabled (Scored) | the benchmark gives no command |
| 5.5 | Ensure discard is not enabled (Scored) | the benchmark gives no command |
| 6.4 | Ensure DHCP Server is not enabled (Scored) | the benchmark gives no command |
| 6.9 | Ensure FTP Server is not enabled (Not Scored) | the benchmark gives no command |
| 6.11 | Ensure IMAP and POP server is not enabled (Not Scored) | the benchmark gives no command |
| 6.12 | Ensure Samba is not enabled (Not Scored) | the benchmark gives no command |
| 6.13 | Ensure HTTP Proxy Server is not enabled (Not Scored) | the benchmark gives no command |
| 6.16 | Ensure rsync service is not enabled (Scored) | the benchmark gives no command |
| 8.1.1.1 | Configure Audit Log Storage Size (Not Scored) | the benchmark gives no command |
| 8.1.1.2 | Disable System on Audit Log Full (Not Scored) | the benchmark gives no command |
| 8.1.1.3 | Keep All Auditing Information (Scored) | the benchmark gives no command |
| 8.1.17 | Collect Kernel Module Loading and Unloading (Scored) | the benchmark gives no command |
| 8.1.18 | Make the Audit Configuration Immutable (Scored) | the benchmark gives no command |
| 8.2.2 | Ensure the rsyslog Service is activated (Scored) | the benchmark gives no command |
| 9.1.1 | Enable cron Daemon (Scored) | the benchmark gives no command |
| 9.2.1 | Set Password Creation Requirement Parameters Using pam_cracklib (Scored) | the benchmark gives no command |
| 9.2.2 | Set Lockout for Failed Password Attempts (Not Scored) | the benchmark gives no command |
| 9.3.1 | Set SSH Protocol to 2 (Scored) | the benchmark gives no command |
| 9.3.2 | Set LogLevel to INFO (Scored) | the benchmark gives no command |
| 9.3.4 | Disable SSH X11 Forwarding (Scored) | the benchmark gives no command |
| 9.3.5 | Set SSH MaxAuthTries to 4 or Less (Scored) | the benchmark gives no command |
| 9.3.6 | Set SSH IgnoreRhosts to Yes (Scored) | the benchmark gives no command |
| 9.3.7 | Set SSH HostbasedAuthentication to No (Scored) | the benchmark gives no command |
| 9.3.8 | Disable SSH Root Login (Scored) | the benchmark gives no command |
| 9.3.9 | Set SSH PermitEmptyPasswords to No (Scored) | the benchmark gives no command |
| 9.3.10 | Do Not Allow Users to Set Environment Options (Scored) | the benchmark gives no command |
| 9.3.11 | Use Only Approved Cipher in Counter Mode (Scored) | the benchmark gives no command |
| 9.3.12 | Set Idle Timeout Interval for User Login (Scored) | the benchmark gives no command |
| 9.3.13 | Limit Access via SSH (Scored) | the benchmark gives no command |
| 9.3.14 | Set SSH Banner (Scored) | the benchmark gives no command |
| 9.4 | Restrict root Login to System Console (Not Scored) | the benchmark gives no command |
| 9.5 | Restrict Access to the su Command (Scored) | the benchmark gives no command |
| 10.1.3 | Set Password Expiring Warning Days (Scored) | the benchmark gives no command |
| 10.4 | Set Default umask for Users (Scored) | the benchmark gives no command |
| 11.2 | Remove OS Information from Login Warning Banners (Scored) | the benchmark gives no command |
| 11.3 | Set Graphical Warning Banner (Not Scored) | the benchmark gives no command |
| 12.7 | Find World Writable Files (Not Scored) | the benchmark gives no command |
| 12.8 | Find Un-owned Files and Directories (Scored) | the benchmark gives no command |
| 12.9 | Find Un-grouped Files and Directories (Scored) | the benchmark gives no command |
| 12.10 | Find SUID System Executables (Not Scored) | the benchmark gives no command |
| 12.11 | Find SGID System Executables (Not Scored) | the benchmark gives no command |
| 13.2 | Verify No Legacy "+" Entries Exist in /etc/passwd File (Scored) | the benchmark gives no command |
| 13.3 | Verify No Legacy "+" Entries Exist in /etc/shadow File (Scored) | the benchmark gives no command |
| 13.4 | Verify No Legacy "+" Entries Exist in /etc/group File (Scored) | the benchmark gives no command |
| 13.5 | Verify No UID 0 Accounts Exist Other Than root (Scored) | the benchmark gives no command |
| 13.7 | Check Permissions on User Home Directories (Scored) | the benchmark gives no command |
| 13.8 | Check User Dot File Permissions (Scored) | the benchmark gives no command |
| 13.9 | Check Permissions on User .netrc Files (Scored) | the benchmark gives no command |
| 13.10 | Check for Presence of User .rhosts Files (Scored) | the benchmark gives no command |
| 13.11 | Check Groups in /etc/passwd (Scored) | the benchmark gives no command |
| 13.12 | Check That Users Are Assigned Valid Home Directories (Scored) | the benchmark gives no command |
| 13.13 | Check User Home Directory Ownership (Scored) | the benchmark gives no command |
| 13.14 | Check for Duplicate UIDs (Scored) | the benchmark gives no command |
| 13.15 | Check for Duplicate GIDs (Scored) | the benchmark gives no command |
| 13.16 | Check for Duplicate User Names (Scored) | the benchmark gives no command |
| 13.17 | Check for Duplicate Group Names (Scored) | the benchmark gives no command |
| 13.18 | Check for Presence of User .netrc Files (Scored) | the benchmark gives no command |
| 13.19 | Check for Presence of User .forward Files (Scored) | the benchmark gives no command |
| 13.20 | Ensure shadow group is empty (Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
