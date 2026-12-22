# CIS IBM AIX 7 Benchmark v1.2.0

Working files for the CIS IBM AIX 7 Benchmark v1.2.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_AIX_7_Benchmark_v1.2.0.xlsx` | All 232 recommendations with their audit and remediation details |
| `CIS_IBM_AIX_7_Benchmark_v1.2.0.json` | The same recommendations as JSON |
| `l1_ibm_aix_7_v1.sh` | Shell script: 64 ready to run, 96 to review first |
| `l2_ibm_aix_7_v1.sh` | Shell script: 2 ready to run, 9 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 212 |
| L2 | 20 |

## Requirements

- IBM AIX 7 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ibm_aix_7_v1.sh --show                 # list the settings and their commands
sudo ./l1_ibm_aix_7_v1.sh --apply           # run the ready settings
sudo ./l1_ibm_aix_7_v1.sh --apply --only ID # run one setting, also a review one
./l1_ibm_aix_7_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ibm_aix_7_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (105)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Ensure system configuration is documented and verified regularly | a long script had wrapped lines |
| 2.2 | Ensure Trusted Execution Path is enabled | part of it is file content or output, not a command; it uses a value that you have to set first |
| 2.7 | Ensure unused symbolic links are removed | it deletes files outside the backup, so --undo cannot bring them back |
| 3.2 | Ensure world writable directories have the SVTX bit set | the next step depends on what the command shows; it uses a value that you have to set first |
| 3.3 | Ensure there are no system 'default group' writable files (objects) | the next step depends on what the command shows |
| 3.4 | Ensure world writable files are secured | a command was rejoined from several lines |
| 3.5 | Ensure there are no group staff writable files | a command was rejoined from several lines |
| 3.6 | Ensure no files or directories without an owner and a group exist | it has a placeholder to fill in; it has alternatives or conditions |
| 4.1.1.1 | Ensure access on root user smit.log is configured | part of it is file content or output, not a command |
| 4.1.1.3 | Ensure access on /etc/inetd.conf is configured | part of it is file content or output, not a command |
| 4.1.1.17 | Ensure access is configured for commands referenced by crontab entries | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows |
| 4.1.1.18 | Ensure local interactive user dot files access is configured | part of it is file content or output, not a command; a command was rejoined from several lines |
| 4.1.1.19 | Ensure SUID and SGID files are reviewed | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows |
| 4.1.2.1 | Ensure local user Home directories exists | a long script had wrapped lines |
| 4.1.2.2 | Ensure HOME directories are owned by root or the UID specified in /etc/passwd | a long script had wrapped lines; it has alternatives or conditions |
| 4.1.2.3 | Ensure Home directory write access is restricted to owner | a long script had wrapped lines; it restarts the computer or removes data |
| 4.1.2.4 | Ensure access on /audit and /etc/security/audit is configured | a long script had wrapped lines |
| 4.1.2.5 | Ensure access to /etc/security is configured | a long script had wrapped lines |
| 4.1.2.8 | Ensure access on /var/spool/cron/crontabs is configured | a long script had wrapped lines |
| 4.1.2.9 | Ensure access on /var/spool/cron/atjobs is configured | a long script had wrapped lines |
| 4.1.2.10 | Ensure all directories in root PATH access are configured | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows |
| 4.2.2 | Ensure NIS server services are not in use | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 4.2.4 | Ensure all entries in /etc/hosts.equiv are removed | a command was rejoined from several lines |
| 4.2.5 | Ensure that host based authentication files are not present | it deletes files outside the backup, so --undo cannot bring them back |
| 4.3.1.5 | Ensure rcnfs service is not in use | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 4.3.2.1 | Ensure inetd daemon is disabled when no additional services are required | part of it is file content or output, not a command; the next step depends on what the command shows |
| 4.3.2.2 | Ensure dhcp client services are not in use | it has alternatives or conditions |
| 4.3.2.3 | Ensure dhcp relay services are not in use | it has alternatives or conditions |
| 4.3.2.4 | Ensure dhcp server services are not in use | it has alternatives or conditions |
| 4.3.2.5 | Ensure gated is not in use | it has alternatives or conditions |
| 4.3.2.6 | Ensure hostmibd is not in use | it has alternatives or conditions |
| 4.3.2.8 | Ensure dns server services are not in use | it has alternatives or conditions |
| 4.3.2.11 | Ensure rwhod is not in use | it has alternatives or conditions |
| 4.3.2.12 | Ensure sendmail is not in use | it has alternatives or conditions |
| 4.3.2.13 | Ensure timed is not in use | it has alternatives or conditions |
| 4.3.4.1 | Ensure bootps daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.2 | Ensure chargen daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.3 | Ensure comsat daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.4 | Ensure daytime daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.5 | Ensure discard daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.6 | Ensure echo daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.7 | Ensure exec daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.8 | Ensure finger daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.9 | Ensure ftpd daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.10 | Ensure imap2 daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.11 | Ensure instsrv daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.12 | Ensure klogin daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.13 | Ensure kshell daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.14 | Ensure netstat daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.15 | Ensure ntalk daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.16 | Ensure pcnfsd daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.17 | Ensure pop3 daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.18 | Ensure rexd daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.20 | Ensure rquotad daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.21 | Ensure rstatd daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.22 | Ensure rsync daemon is not in use | part of it is file content or output, not a command; it has alternatives or conditions |
| 4.3.4.23 | Ensure rusersd daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.24 | Ensure rwalld daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.25 | Ensure shell daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.26 | Ensure sprayd daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.27 | Ensure talk daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.28 | Ensure telnetd daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.29 | Ensure tftpd daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.30 | Ensure time daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.31 | Ensure uucp daemon is not in use | part of it is file content or output, not a command |
| 4.3.4.32 | Ensure xmquery daemon is not in use | part of it is file content or output, not a command |
| 4.4.1.1 | Ensure NFS client mounts are disabled in /etc/filesystems | it also needs file content or a setting that is not a command |
| 4.4.1.2 | Ensure NFS server services are not in use | it also needs file content or a setting that is not a command |
| 4.4.1.4 | Ensure localhost aliases do not exist in /etc/exports | it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 4.6.1.1 | Ensure CDE is not installed | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; the next step depends on what the command shows |
| 4.6.1.6 | Ensure CDE remote GUI login is disabled | it also needs file content or a setting that is not a command |
| 4.6.1.9 | Ensure access to /etc/dt/config/Xconfig is configured | it also needs file content or a setting that is not a command |
| 4.6.1.10 | Ensure the file /etc/dt/config/Xservers is configured | it also needs file content or a setting that is not a command |
| 4.6.2.2 | Ensure ftpd login banner is configured | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 4.6.3.3 | Ensure sftp-server arguments are configured | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 4.6.3.4 | Ensure sshd access is configured | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.3.5 | Ensure sshd Banner is configured | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.3.6 | Ensure sshd Ciphers are configured | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.3.7 | Ensure sshd HostbasedAuthentication is disabled | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.3.8 | Ensure sshd IgnoreRhosts is enabled | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.3.10 | Ensure sshd LogLevel is configured | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.3.11 | Ensure sshd MACs are configured | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 4.6.3.12 | Ensure sshd MaxAuthTries is configured | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.3.13 | Ensure sshd PermitEmptyPasswords is disabled | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.3.14 | Ensure sshd PermitRootLogin is configured | a long script had wrapped lines; part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 4.6.3.15 | Ensure sshd PermitRootLogin is disabled | a long script had wrapped lines; part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 4.6.3.16 | Ensure sshd PermitUserEnvironment is disabled | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.4.1 | Ensure sendmail version information is hidden | it also needs file content or a setting that is not a command; a file has to be edited |
| 4.6.4.3 | Ensure access to /etc/mail/sendmail.cf is configured | part of it is file content or output, not a command |
| 4.7.1 | Ensure herald is configured | a command was rejoined from several lines |
| 4.7.6 | Unattended terminal session timeout is 900 seconds (or less) - readonly | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 4.8.1 | Ensure root access is controlled | part of it is file content or output, not a command |
| 4.8.6 | Ensure motd is configured | it also needs file content or a setting that is not a command |
| 5.1.2 | Ensure usernames and UIDs are unique | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.1.4 | Ensure an Inventory of Administrator accounts is established and maintained | part of it is file content or output, not a command; it comes with an example to adapt |
| 5.1.5 | Ensure an Inventory of user accounts is established and maintained | part of it is file content or output, not a command; it comes with an example to adapt |
| 5.2.4 | Ensure passwords are controlled by password attributes | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.2.8 | Ensure a strong password hashing algorithm is configured | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.3.10 | Ensure System Accounts cannot access system using ftp. | part of it is file content or output, not a command; the next step depends on what the command shows |
| 6.2.1 | Ensure at is restricted to authorized users | it has alternatives or conditions |
| 6.2.2 | Ensure access to crontab is configured | it has alternatives or conditions |
| 8.1.1 | Ensure /audit filesystem has been created and configured | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 8.1.2 | Ensure Audit bin(ary) audit event collection is configured | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 8.2.1 | Ensure syslog local logging is configured | a command was rejoined from several lines |
| 8.2.2 | Ensure syslog is configured to send logs to a remote log host | a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt |

## Not in the scripts (61)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.3.3.2 | Ensure SSH client and server packages are installed on AIX 7.2 | the benchmark gives no command |
| 1.3.4.1 | Ensure Secure by Default is selected during the installation | the benchmark gives no command |
| 2.3 | Ensure Trusted Execution (TE) policies are locked | the benchmark gives no command |
| 2.5 | Ensure Allowlist violations are enabled | the benchmark gives no command |
| 2.6 | Ensure regular scans for unauthorized applications | the benchmark gives no command |
| 4.1.1.6 | Ensure /etc/mail/submit.cf access is configured | the benchmark gives no command |
| 4.2.3 | Ensure legacy NIS markers are removed | the benchmark gives no command |
| 4.2.6 | Ensure legacy remote daemon support is not available | the benchmark gives no command |
| 4.3.2.9 | Ensure portmap is not in use | the benchmark gives no command |
| 4.3.3.1 | Ensure autoconf6 is not in use | the benchmark gives no command |
| 4.3.3.2 | Ensure ndpd-host is not in use | the benchmark gives no command |
| 4.3.3.3 | Ensure ndpd-router is not in use | the benchmark gives no command |
| 4.4.1.3 | Ensure NFS client mounts include nosuid and nodev options | the benchmark gives no command |
| 4.4.1.5 | Ensure NFS exports use allow lists | the benchmark gives no command |
| 4.4.1.6 | Ensure access by root over nfs is disabled or blocked | the benchmark gives no command |
| 4.4.1.7 | Ensure secure RPC authentication is enabled | the benchmark gives no command |
| 4.4.2.1 | Ensure File System Level encryption is enabled | the benchmark gives no command |
| 4.4.3.1 | Ensure only / permits device files. | the benchmark gives no command |
| 4.5.1 | Ensure sockthresh is configured | the benchmark gives no command |
| 4.5.2 | Ensure bcastping is disabled | the benchmark gives no command |
| 4.5.3 | Ensure clean_partial_conns is enabled | the benchmark gives no command |
| 4.5.4 | Ensure directed_broadcast is disabled | the benchmark gives no command |
| 4.5.5 | Ensure icmpaddressmask is disabled | the benchmark gives no command |
| 4.5.6 | Ensure ipforwarding is disabled | the benchmark gives no command |
| 4.5.7 | Ensure ip6forwarding is disabled | the benchmark gives no command |
| 4.5.8 | Ensure ipignoreredirects is enabled | the benchmark gives no command |
| 4.5.9 | Ensure ipsendredirects is disabled | the benchmark gives no command |
| 4.5.10 | Ensure ipsrcrouteforward is disabled | the benchmark gives no command |
| 4.5.11 | Ensure ipsrcrouterecv is disabled | the benchmark gives no command |
| 4.5.12 | Ensure ipsrcroutesend is disabled | the benchmark gives no command |
| 4.5.13 | Ensure ip6srcrouteforward is disabled | the benchmark gives no command |
| 4.5.14 | Ensure nfs_use_reserved_ports is enabled | the benchmark gives no command |
| 4.5.15 | Ensure nonlocsrcroute is disabled | the benchmark gives no command |
| 4.5.16 | Ensure tcp_pmtu_discover is disabled | the benchmark gives no command |
| 4.5.17 | Ensure tcp_tcpsecure is configured | the benchmark gives no command |
| 4.5.18 | Ensure udp_pmtu_discover is disabled | the benchmark gives no command |
| 4.5.19 | Ensure icmptimestamp is disabled | the benchmark gives no command |
| 4.6.1.2 | Ensure the cmsd service is not available | the benchmark gives no command |
| 4.6.1.3 | Ensure dtlogin service is not available | the benchmark gives no command |
| 4.6.1.4 | Ensure dtspc is not available | the benchmark gives no command |
| 4.6.1.7 | Ensure CDE screensaver lock is enabled | the benchmark gives no command |
| 4.6.1.8 | Ensure CDE login screen hostname is masked | the benchmark gives no command |
| 4.6.2.3 | Ensure ftpd umask is configured | the benchmark gives no command |
| 4.6.3.1 | Ensure latest version of openssh is installed | the benchmark gives no command |
| 4.6.3.2 | Ensure /etc/shosts.equiv and /etc/rhosts.equiv are removed | the benchmark gives no command |
| 4.6.3.9 | Ensure sshd KexAlgorithms is configured | the benchmark gives no command |
| 4.6.3.17 | Ensure sshd ReKeyLimit is configured | the benchmark gives no command |
| 4.6.3.18 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured | the benchmark gives no command |
| 4.6.4.2 | Ensure sendmail PrivacyOptions is configured | the benchmark gives no command |
| 4.7.5 | Ensure TMOUT is configured | the benchmark gives no command |
| 4.8.4 | Ensure default path does not include current working directory | the benchmark gives no command |
| 4.8.5 | Ensure root user path does not include current working directory | the benchmark gives no command |
| 5.1.1 | Ensure all local user accounts have a hashed password | the benchmark gives no command |
| 5.1.3 | Ensure group names and GIDs are unique | the benchmark gives no command |
| 5.1.6 | Ensure all local user accounts have valid stanzas in /etc/security/passwd | the benchmark gives no command |
| 6.1.1 | Ensure sudo is installed | the benchmark gives no command |
| 6.1.2 | Ensure sudo logging is active | the benchmark gives no command |
| 6.1.3 | Ensure sudo commands use pty | the benchmark gives no command |
| 7.1 | Ensure Fix Level Recommendation Tool Vulnerability Checker Script (FLRTVC) is regularly checked | the benchmark gives no command |
| 7.2 | Ensure system firmware updates are installed | the benchmark gives no command |
| 8.1.3 | Ensure modification to TE system is audited | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
