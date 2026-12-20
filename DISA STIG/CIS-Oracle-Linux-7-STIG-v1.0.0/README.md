# CIS Oracle Linux 7 STIG Benchmark v1.0.0

Working files for the CIS Oracle Linux 7 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Linux_7_STIG_Benchmark_v1.0.0.xlsx` | All 243 recommendations with their audit and remediation details |
| `CIS_Oracle_Linux_7_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_oracle_linux_7_stig_v1.sh` | Shell script: 0 ready to run, 15 to review first |
| `cat2_oracle_linux_7_stig_v1.sh` | Shell script: 0 ready to run, 87 to review first |
| `cat3_oracle_linux_7_stig_v1.sh` | Shell script: 0 ready to run, 3 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 26 |
| CAT II | 204 |
| CAT III | 13 |

## Requirements

- Oracle Linux 7 STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_oracle_linux_7_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_oracle_linux_7_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_oracle_linux_7_stig_v1.sh --apply --only ID # run one setting, also a review one
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

**Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (105)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | OL07-00-010010 The Oracle Linux operating system must be configured so that the file permissions, ownership, and group membership of system files and commands match the vendor values. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.2 | OL07-00-010019 The Oracle Linux operating system must ensure cryptographic verification of vendor software packages. (Manual) | CIS marks it as Manual |
| 1.3 | OL07-00-010020 The Oracle Linux operating system must be configured so that the cryptographic hash of system files and commands matches vendor values. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |
| 1.4 | OL07-00-010030 The Oracle Linux operating system must display the Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.5 | OL07-00-010040 The Oracle Linux operating system must display the approved Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.7 | OL07-00-010060 The Oracle Linux operating system must enable a user session lock until that user re-establishes access using established identification and authentication procedures. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt |
| 1.8 | OL07-00-010062 The Oracle Linux operating system must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.9 | OL07-00-010061 The Oracle Linux operating system must uniquely identify and must authenticate users using multifactor authentication via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.10 | OL07-00-010063 The Oracle Linux operating system must disable the login screen user list for graphical user interfaces. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited |
| 1.11 | OL07-00-010070 The Oracle Linux operating system must initiate a screensaver after a 15-minute period of inactivity for graphical user interfaces. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited |
| 1.12 | OL07-00-010081 The Oracle Linux operating system must prevent a user from overriding the screensaver lock-delay setting for the graphical user interface. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.13 | OL07-00-010082 The Oracle Linux operating system must prevent a user from overriding the session idle-delay setting for the graphical user interface. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.14 | OL07-00-010100 The Oracle Linux operating system must initiate a session lock for the screensaver after a period of inactivity for graphical user interfaces. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.15 | OL07-00-010101 The Oracle Linux operating system must prevent a user from overriding the screensaver idle-activation-enabled setting for the graphical user interface. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.16 | OL07-00-010110 The Oracle Linux operating system must initiate a session lock for graphical user interfaces when the screensaver is activated. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.27 | OL07-00-010199 The Oracle Linux operating system must be configured to prevent overwriting of custom authentication configuration settings by the authconfig utility. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.33 | OL07-00-010240 The Oracle Linux operating system must be configured so that passwords are restricted to a 24 hours/1 day minimum lifetime. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.34 | OL07-00-010260 The Oracle Linux operating system must be configured so that existing passwords are restricted to a 60-day maximum lifetime. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.35 | OL07-00-010271 The Oracle Linux operating system must automatically expire temporary accounts within 72 hours. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.38 | OL07-00-010291 The Oracle Linux operating system must not have accounts configured with blank or null passwords. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.43 | OL07-00-010339 The Oracle Linux operating system must specify the default "include" directory for the /etc/sudoers file. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.44 | OL07-00-010340 The Oracle Linux operating system must be configured so that users must provide a password for privilege escalation. (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 1.47 | OL07-00-010343 The Oracle Linux operating system must require re-authentication when using the "sudo" command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.48 | OL07-00-010344 The Oracle Linux operating system must not be configured to bypass password requirements for privilege escalation. (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 1.49 | OL07-00-010350 The Oracle Linux operating system must be configured so users must re-authenticate for privilege escalation. (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 1.50 | OL07-00-010375 The Oracle Linux operating system must restrict access to the kernel message buffer. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.57 | OL07-00-010482 Oracle Linux operating systems version 7.2 or newer with a Basic Input/Output System (BIOS) must require authentication upon booting into single-user and maintenance modes. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 1.58 | OL07-00-010483 Oracle Linux operating systems version 7.2 or newer booted with a BIOS must have a unique name for the grub superusers account when booting into single-user and maintenance modes. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.59 | OL07-00-010491 Oracle Linux operating systems version 7.2 or newer using Unified Extensible Firmware Interface (UEFI) must require authentication upon booting into single-user and maintenance modes. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 1.60 | OL07-00-010492 Oracle Linux operating systems version 7.2 or newer booted with United Extensible Firmware Interface (UEFI) must have a unique name for the grub superusers account when booting into single-user mode and maintenance. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.61 | OL07-00-010500 The Oracle Linux operating system must uniquely identify and must authenticate organizational users (or processes acting on behalf of organizational users) using multifactor authentication. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.62 | OL07-00-020000 The Oracle Linux operating system must not have the rsh-server package installed. (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.63 | OL07-00-020010 The Oracle Linux operating system must not have the ypserv package installed. (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.64 | OL07-00-020020 The Oracle Linux operating system must prevent nonprivileged users from executing privileged functions to include disabling, circumventing, or altering implemented security safeguards/countermeasures. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.65 | OL07-00-020021 The Oracle Linux operating system must confine SELinux users to roles that conform to least privilege. (Manual) | CIS marks it as Manual |
| 1.66 | OL07-00-020022 The Oracle Linux operating system must not allow privileged accounts to utilize SSH. (Manual) | CIS marks it as Manual |
| 1.67 | OL07-00-020023 The Oracle Linux operating system must elevate the SELinux context when an administrator calls the sudo command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 1.68 | OL07-00-020028 The Oracle Linux operating system must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual) | CIS marks it as Manual |
| 1.69 | OL07-00-020029 The Oracle Linux operating system must use a file integrity tool to verify correct operation of all security functions. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 1.74 | OL07-00-020100 The Oracle Linux operating system must be configured to disable USB mass storage. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.75 | OL07-00-020101 The Oracle Linux operating system must be configured so that the Datagram Congestion Control Protocol (DCCP) kernel module is disabled unless required. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.76 | OL07-00-020110 The Oracle Linux operating system must disable the file system automounter unless required. (Manual) | CIS marks it as Manual |
| 1.77 | OL07-00-020111 The Oracle Linux operating system must disable the graphical user interface automounter unless required. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.81 | OL07-00-020230 The Oracle Linux operating system must be configured so that the x86 Ctrl-Alt-Delete key sequence is disabled on the command line. (Manual) | CIS marks it as Manual |
| 1.82 | OL07-00-020231 The Oracle Linux operating system must be configured so the x86 Ctrl-Alt-Delete key sequence is disabled in the Graphical User Interface. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.89 | OL07-00-020320 The Oracle Linux operating system must be configured so that all files and directories have a valid owner. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.90 | OL07-00-020330 The Oracle Linux operating system must be configured so that all files and directories have a valid group owner. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.92 | OL07-00-020620 The Oracle Linux operating system must be configured so that all local interactive users have a home directory assigned and defined in the /etc/passwd file. (Manual) | CIS marks it as Manual; it uses an example user name |
| 1.93 | OL07-00-020630 The Oracle Linux operating system must be configured so that all local interactive user home directories have mode 0750 or less permissive. (Manual) | CIS marks it as Manual; it uses an example user name; it comes with an example to adapt |
| 1.94 | OL07-00-020640 The Oracle Linux operating system must be configured so that all local interactive user home directories are owned by their respective users. (Manual) | CIS marks it as Manual; it uses an example user name |
| 1.95 | OL07-00-020650 The Oracle Linux operating system must be configured so that all local interactive user home directories are group-owned by the home directory owners primary group. (Manual) | CIS marks it as Manual; it uses an example user name |
| 1.96 | OL07-00-020660 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories have a valid owner. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name |
| 1.97 | OL07-00-020670 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories are group-owned by a group of which the home directory owner is a member. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name |
| 1.98 | OL07-00-020680 The Oracle Linux operating system must be configured so that all files and directories contained in local interactive user home directories have a mode of 0750 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name |
| 1.99 | OL07-00-020690 The Oracle Linux operating system must be configured so that all local initialization files for interactive users are owned by the home directory user or root. (Manual) | CIS marks it as Manual; it uses an example user name |
| 1.100 | OL07-00-020700 The Oracle Linux operating system must be configured so that all local initialization files for local interactive users are be group-owned by the users primary group or root. (Manual) | CIS marks it as Manual; it uses an example user name |
| 1.101 | OL07-00-020710 The Oracle Linux operating system must be configured so that all local initialization files have mode 0740 or less permissive. (Manual) | CIS marks it as Manual; it uses an example user name |
| 1.103 | OL07-00-020730 The Oracle Linux operating system must be configured so that local initialization files do not execute world-writable programs. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.104 | OL07-00-020900 The Oracle Linux operating system must be configured so that all system device files are correctly labeled to prevent unauthorized modification. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |
| 1.113 | OL07-00-021100 The Oracle Linux operating system must have cron logging implemented. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.114 | OL07-00-021110 The Oracle Linux operating system must be configured so that the cron.allow file, if it exists, is owned by root. (Manual) | CIS marks it as Manual |
| 1.115 | OL07-00-021120 The Oracle Linux operating system must be configured so that the cron.allow file, if it exists, is group-owned by root. (Manual) | CIS marks it as Manual |
| 1.116 | OL07-00-021300 The Oracle Linux operating system must disable Kernel core dumps unless needed. (Manual) | CIS marks it as Manual |
| 1.120 | OL07-00-021340 The Oracle Linux operating system must use a separate file system for /tmp (or equivalent). (Manual) | CIS marks it as Manual; it has alternatives or conditions; a file has to be edited |
| 1.121 | OL07-00-021350 The Oracle Linux operating system must implement NIST FIPS-validated cryptography for the following: to provision digital signatures, to generate cryptographic hashes, and to protect data requiring data-at-rest protections in accordance with applicable federal laws, Executive Orders, directives, policies, regulations, and standards. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.126 | OL07-00-021710 The Oracle Linux operating system must not have the telnet-server package installed. (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.127 | OL07-00-030000 The Oracle Linux operating system must be configured so that auditing is configured to produce records containing information to establish what type of events occurred, where the events occurred, the source of the events, and the outcome of the events. These audit records must also identify individual identities of group account users. (Manual) | CIS marks it as Manual |
| 1.128 | OL07-00-030010 The Oracle Linux operating system must shut down upon audit processing failure, unless availability is an overriding concern. If availability is a concern, the system must alert the designated staff (System Administrator [SA] and Information System Security Officer [ISSO] at a minimum) in the event of an audit processing failure. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.129 | OL07-00-030201 The Oracle Linux operating system must be configured to off-load audit logs onto a different system or storage media from the system being audited. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.130 | OL07-00-030210 The Oracle Linux operating system must take appropriate action when the remote logging buffer is full. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.131 | OL07-00-030211 The Oracle Linux operating system must label all off-loaded audit logs before sending them to the central log server. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.136 | OL07-00-030330 The Oracle Linux operating system must initiate an action to notify the System Administrator (SA) and Information System Security Officer (ISSO), at a minimum, when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.166 | OL07-00-030805 OL 7 must audit any script or executable called by cron as root or by any privileged user. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.176 | OL07-00-030874 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.184 | OL07-00-040160 The Oracle Linux operating system must be configured so that all network connections associated with a communication session are terminated at the end of the session or after 15 minutes of inactivity from the user at a command prompt, except to fulfill documented and validated mission requirements. (Manual) | CIS marks it as Manual |
| 1.189 | OL07-00-040201 The Oracle Linux operating system must implement virtual address space randomization. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.190 | OL07-00-040300 The Oracle Linux operating system must be configured so that all networked systems have SSH installed. (Manual) | CIS marks it as Manual; it can cut off remote access |
| 1.191 | OL07-00-040310 The Oracle Linux operating system must be configured so that all networked systems use SSH for confidentiality and integrity of transmitted and received information as well as information during preparation for transmission. (Manual) | CIS marks it as Manual |
| 1.201 | OL07-00-040410 The Oracle Linux operating system must be configured so that the SSH public host key files have mode 0644 or less permissive. (Manual) | CIS marks it as Manual |
| 1.202 | OL07-00-040420 The Oracle Linux operating system must be configured so the SSH private host key files have mode 0640 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.208 | OL07-00-040500 The Oracle Linux operating system must, for networked systems, synchronize clocks with a server that is synchronized to one of the redundant United States Naval Observatory (USNO) time servers, a time server designated for the appropriate DoD network (NIPRNet/SIPRNet), and/or the Global Positioning System (GPS). (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.209 | OL07-00-040510 The Oracle Linux operating system must protect against or limit the effects of Denial of Service (DoS) attacks by validating the operating system is implementing rate-limiting measures on impacted network interfaces. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.210 | OL07-00-040520 The Oracle Linux operating system must enable an application firewall, if available. (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 1.212 | OL07-00-040540 The Oracle Linux operating system must not contain .shosts files. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.213 | OL07-00-040550 The Oracle Linux operating system must not contain shosts.equiv files. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.214 | OL07-00-040600 For Oracle Linux operating systems using DNS resolution, at least two name servers must be configured. (Manual) | CIS marks it as Manual |
| 1.215 | OL07-00-040610 The Oracle Linux operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.216 | OL07-00-040611 The Oracle Linux operating system must use a reverse-path filter for IPv4 network traffic when possible on all interfaces. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.217 | OL07-00-040612 The Oracle Linux operating system must use a reverse-path filter for IPv4 network traffic when possible by default. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.218 | OL07-00-040620 The Oracle Linux operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets by default. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.219 | OL07-00-040630 The Oracle Linux operating system must not respond to Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.220 | OL07-00-040640 The Oracle Linux operating system must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.221 | OL07-00-040641 The Oracle Linux operating system must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.222 | OL07-00-040650 The Oracle Linux operating system must not allow interfaces to perform Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects by default. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.223 | OL07-00-040660 The Oracle Linux operating system must not send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.225 | OL07-00-040680 The Oracle Linux operating system must be configured to prevent unrestricted mail relaying. (Manual) | CIS marks it as Manual |
| 1.226 | OL07-00-040690 The Oracle Linux operating system must not have a File Transfer Protocol (FTP) server package installed unless needed. (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.227 | OL07-00-040700 The Oracle Linux operating system must not have the Trivial File Transfer Protocol (TFTP) server package installed if not required for operational support. (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.228 | OL07-00-040710 The Oracle Linux operating system must be configured so that remote X connections are disabled, unless to fulfill documented and validated mission requirements. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.230 | OL07-00-040712 The Oracle Linux operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.232 | OL07-00-040730 The Oracle Linux operating system must not have a graphical display manager installed unless approved. (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it; it turns off the graphical desktop |
| 1.233 | OL07-00-040740 The Oracle Linux operating system must not be performing packet forwarding unless the system is a router. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.238 | OL07-00-040830 The Oracle Linux operating system must not forward IPv6 source-routed packets. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.239 | OL07-00-041001 The Oracle Linux operating system must have the required packages for multifactor authentication installed. (Manual) | CIS marks it as Manual |
| 1.243 | OL07-00-910055 The Oracle Linux operating system must protect audit information from unauthorized read, modification, or deletion. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |

## Not in the scripts (138)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.6 | OL07-00-010050 The Oracle Linux operating system must display the Standard Mandatory DoD Notice and Consent Banner before granting local or remote access to the system via a command line user logon. (Manual) | the benchmark gives no command |
| 1.17 | OL07-00-010118 The Oracle Linux operating system must be configured so that /etc/pam.d/passwd implements /etc/pam.d/system-auth when changing passwords. (Manual) | the benchmark gives no command |
| 1.18 | OL07-00-010119 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are established, pwquality must be used. (Manual) | the benchmark gives no command |
| 1.19 | OL07-00-010120 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are established, the new password must contain at least one upper-case character. (Manual) | the benchmark gives no command |
| 1.20 | OL07-00-010130 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are established, the new password must contain at least one lower-case character. (Manual) | the benchmark gives no command |
| 1.21 | OL07-00-010140 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are assigned, the new password must contain at least one numeric character. (Manual) | the benchmark gives no command |
| 1.22 | OL07-00-010150 The Oracle Linux operating system must be configured so that when passwords are changed or new passwords are established, the new password must contain at least one special character. (Manual) | the benchmark gives no command |
| 1.23 | OL07-00-010160 The Oracle Linux operating system must be configured so that when passwords are changed a minimum of eight of the total number of characters must be changed. (Manual) | the benchmark gives no command |
| 1.24 | OL07-00-010170 The Oracle Linux operating system must be configured so that when passwords are changed a minimum of four character classes must be changed. (Manual) | the benchmark gives no command |
| 1.25 | OL07-00-010180 The Oracle Linux operating system must be configured so that when passwords are changed the number of repeating consecutive characters must not be more than three characters. (Manual) | the benchmark gives no command |
| 1.26 | OL07-00-010190 The Oracle Linux operating system must be configured so that when passwords are changed the number of repeating characters of the same character class must not be more than four characters. (Manual) | the benchmark gives no command |
| 1.28 | OL07-00-010200 The Oracle Linux operating system must be configured so that the PAM system service is configured to store only encrypted representations of passwords. (Manual) | the benchmark gives no command |
| 1.29 | OL07-00-010210 The Oracle Linux operating system must be configured to use the shadow file to store only encrypted representations of passwords. (Manual) | the benchmark gives no command |
| 1.30 | OL07-00-010220 The Oracle Linux operating system must be configured so that user and group account administration utilities are configured to store only encrypted representations of passwords. (Manual) | the benchmark gives no command |
| 1.31 | OL07-00-010230 The Oracle Linux operating system must be configured so that passwords for new users are restricted to a 24 hours/1 day minimum lifetime. (Manual) | the benchmark gives no command |
| 1.32 | OL07-00-010250 The Oracle Linux operating system must be configured so that passwords for new users are restricted to a 60-day maximum lifetime. (Manual) | the benchmark gives no command |
| 1.36 | OL07-00-010280 The Oracle Linux operating system must be configured so that passwords are a minimum of 15 characters in length. (Manual) | the benchmark gives no command |
| 1.37 | OL07-00-010290 The Oracle Linux operating system must not allow accounts configured with blank or null passwords. (Manual) | the benchmark gives no command |
| 1.39 | OL07-00-010300 The Oracle Linux operating system must be configured so that the SSH daemon does not allow authentication using an empty password. (Manual) | the benchmark gives no command |
| 1.40 | OL07-00-010310 The Oracle Linux operating system must disable account identifiers (individuals, groups, roles, and devices) if the password expires. (Manual) | the benchmark gives no command |
| 1.41 | OL07-00-010320 The Oracle Linux operating system must be configured to lock accounts for a minimum of 15 minutes after three unsuccessful logon attempts within a 15-minute timeframe. (Manual) | the benchmark gives no command |
| 1.42 | OL07-00-010330 The Oracle Linux operating system must lock the associated account after three unsuccessful root logon attempts are made within a 15-minute period. (Manual) | the benchmark gives no command |
| 1.45 | OL07-00-010341 The Oracle Linux operating system must restrict privilege elevation to authorized personnel. (Manual) | the benchmark gives no command |
| 1.46 | OL07-00-010342 The Oracle Linux operating system must use the invoking user's password for privilege escalation when using "sudo". (Manual) | the benchmark gives no command |
| 1.51 | OL07-00-010430 The Oracle Linux operating system must be configured so that the delay between logon prompts following a failed console logon attempt is at least four seconds. (Manual) | the benchmark gives no command |
| 1.52 | OL07-00-010440 The Oracle Linux operating system must not allow an unattended or automatic logon to the system via a graphical user interface. (Manual) | the benchmark gives no command |
| 1.53 | OL07-00-010450 The Oracle Linux operating system must not allow an unrestricted logon to the system. (Manual) | the benchmark gives no command |
| 1.54 | OL07-00-010460 The Oracle Linux operating system must not allow users to override SSH environment variables. (Manual) | the benchmark gives no command |
| 1.55 | OL07-00-010470 The Oracle Linux operating system must not allow a non-certificate trusted host SSH logon to the system. (Manual) | the benchmark gives no command |
| 1.56 | OL07-00-010481 The Oracle Linux operating system must require authentication upon booting into single-user and maintenance modes. (Manual) | the benchmark gives no command |
| 1.70 | OL07-00-020030 The Oracle Linux operating system must be configured so that a file integrity tool verifies the baseline operating system configuration at least weekly. (Manual) | the benchmark gives no command |
| 1.71 | OL07-00-020040 The Oracle Linux operating system must be configured so that designated personnel are notified if baseline configurations are changed in an unauthorized manner. (Manual) | the benchmark gives no command |
| 1.72 | OL07-00-020050 The Oracle Linux operating system must prevent the installation of software, patches, service packs, device drivers, or operating system components from a repository without verification they have been digitally signed using a certificate that is issued by a Certificate Authority (CA) that is recognized and approved by the organization. (Manual) | the benchmark gives no command |
| 1.73 | OL07-00-020060 The Oracle Linux operating system must prevent the installation of software, patches, service packs, device drivers, or operating system components of local packages without verification they have been digitally signed using a certificate that is issued by a Certificate Authority (CA) that is recognized and approved by the organization. (Manual) | the benchmark gives no command |
| 1.78 | OL07-00-020200 The Oracle Linux operating system must remove all software components after updated versions have been installed. (Manual) | the benchmark gives no command |
| 1.79 | OL07-00-020210 The Oracle Linux operating system must enable SELinux. (Manual) | the benchmark gives no command |
| 1.80 | OL07-00-020220 The Oracle Linux operating system must enable the SELinux targeted policy. (Manual) | the benchmark gives no command |
| 1.83 | OL07-00-020240 The Oracle Linux operating system must define default permissions for all authenticated users in such a way that the user can only read and modify their own files. (Manual) | the benchmark gives no command |
| 1.84 | OL07-00-020250 The Oracle Linux operating system must be a vendor supported release. (Manual) | the benchmark gives no command |
| 1.85 | OL07-00-020260 The Oracle Linux operating system security patches and updates must be installed and up to date. (Manual) | the benchmark gives no command |
| 1.86 | OL07-00-020270 The Oracle Linux operating system must not have unnecessary accounts. (Manual) | the benchmark gives no command |
| 1.87 | OL07-00-020300 The Oracle Linux operating system must be configured so that all Group Identifiers (GIDs) referenced in the /etc/passwd file are defined in the /etc/group file. (Manual) | the benchmark gives no command |
| 1.88 | OL07-00-020310 The Oracle Linux operating system must be configured so that the root account must be the only account having unrestricted access to the system. (Manual) | the benchmark gives no command |
| 1.91 | OL07-00-020610 The Oracle Linux operating system must be configured so that all local interactive user accounts, upon creation, are assigned a home directory. (Manual) | the benchmark gives no command |
| 1.102 | OL07-00-020720 The Oracle Linux operating system must be configured so that all local interactive user initialization files executable search paths contain only paths that resolve to the users home directory. (Manual) | the benchmark gives no command |
| 1.105 | OL07-00-021000 The Oracle Linux operating system must be configured so that file systems containing user home directories are mounted to prevent files with the setuid and setgid bit set from being executed. (Manual) | the benchmark gives no command |
| 1.106 | OL07-00-021010 The Oracle Linux operating system must prevent files with the setuid and setgid bit set from being executed on file systems that are used with removable media. (Manual) | the benchmark gives no command |
| 1.107 | OL07-00-021020 The Oracle Linux operating system must prevent files with the setuid and setgid bit set from being executed on file systems that are being imported via Network File System (NFS). (Manual) | the benchmark gives no command |
| 1.108 | OL07-00-021021 The Oracle Linux operating system must prevent binary files from being executed on file systems that are being imported via Network File System (NFS). (Manual) | the benchmark gives no command |
| 1.109 | OL07-00-021024 The Oracle Linux operating system must mount /dev/shm with secure options. (Manual) | the benchmark gives no command |
| 1.110 | OL07-00-021030 The Oracle Linux operating system must be configured so that all world-writable directories are group-owned by root, sys, bin, or an application group. (Manual) | the benchmark gives no command |
| 1.111 | OL07-00-021031 The Oracle Linux operating system must be configured so that all world-writable directories are owned by root, sys, bin, or an application user. (Manual) | the benchmark gives no command |
| 1.112 | OL07-00-021040 The Oracle Linux operating system must set the umask value to 077 for all local interactive user accounts. (Manual) | the benchmark gives no command |
| 1.117 | OL07-00-021310 The Oracle Linux operating system must be configured so that a separate file system is used for user home directories (such as /home or an equivalent). (Manual) | the benchmark gives no command |
| 1.118 | OL07-00-021320 The Oracle Linux operating system must use a separate file system for /var. (Manual) | the benchmark gives no command |
| 1.119 | OL07-00-021330 The Oracle Linux operating system must use a separate file system for the system audit data path large enough to hold at least one week of audit data. (Manual) | the benchmark gives no command |
| 1.122 | OL07-00-021600 The Oracle Linux operating system must be configured so that the file integrity tool is configured to verify Access Control Lists (ACLs). (Manual) | the benchmark gives no command |
| 1.123 | OL07-00-021610 The Oracle Linux operating system must be configured so that the file integrity tool is configured to verify extended attributes. (Manual) | the benchmark gives no command |
| 1.124 | OL07-00-021620 The Oracle Linux operating system must use a file integrity tool that is configured to use FIPS 140-2 approved cryptographic hashes for validating file contents and directories. (Manual) | the benchmark gives no command |
| 1.125 | OL07-00-021700 The Oracle Linux operating system must not allow removable media to be used as the boot loader unless approved. (Manual) | the benchmark gives no command |
| 1.132 | OL07-00-030300 The Oracle Linux operating system must off-load audit records onto a different system or media from the system being audited. (Manual) | the benchmark gives no command |
| 1.133 | OL07-00-030310 The Oracle Linux operating system must encrypt the transfer of audit records off-loaded onto a different system or media from the system being audited. (Manual) | the benchmark gives no command |
| 1.134 | OL07-00-030320 The Oracle Linux operating system must be configured so that the audit system takes appropriate action when the audit storage volume is full. (Manual) | the benchmark gives no command |
| 1.135 | OL07-00-030321 The Oracle Linux operating system must be configured so that the audit system takes appropriate action when there is an error sending audit records to a remote system. (Manual) | the benchmark gives no command |
| 1.137 | OL07-00-030340 The Oracle Linux operating system must immediately notify the System Administrator (SA) and Information System Security Officer (ISSO) (at a minimum) via email when the threshold for the repository maximum audit record storage capacity is reached. (Manual) | the benchmark gives no command |
| 1.138 | OL07-00-030350 The Oracle Linux operating system must immediately notify the System Administrator (SA) and Information System Security Officer (ISSO) (at a minimum) when the threshold for the repository maximum audit record storage capacity is reached. (Manual) | the benchmark gives no command |
| 1.139 | OL07-00-030360 The Oracle Linux operating system must audit all executions of privileged functions. (Manual) | the benchmark gives no command |
| 1.140 | OL07-00-030370 The Oracle Linux operating system must audit all uses of the chown, fchown, fchownat, and lchown syscalls. (Manual) | the benchmark gives no command |
| 1.141 | OL07-00-030410 The Oracle Linux operating system must audit all uses of the chmod, fchmod, and fchmodat syscalls. (Manual) | the benchmark gives no command |
| 1.142 | OL07-00-030440 The Oracle Linux operating system must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr syscalls. (Manual) | the benchmark gives no command |
| 1.143 | OL07-00-030510 The Oracle Linux operating system must audit all uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate syscalls. (Manual) | the benchmark gives no command |
| 1.144 | OL07-00-030560 The Oracle Linux operating system must audit all uses of the semanage command. (Manual) | the benchmark gives no command |
| 1.145 | OL07-00-030570 The Oracle Linux operating system must audit all uses of the setsebool command. (Manual) | the benchmark gives no command |
| 1.146 | OL07-00-030580 The Oracle Linux operating system must audit all uses of the chcon command. (Manual) | the benchmark gives no command |
| 1.147 | OL07-00-030590 The Oracle Linux operating system must audit all uses of the setfiles command. (Manual) | the benchmark gives no command |
| 1.148 | OL07-00-030610 The Oracle Linux operating system must generate audit records for all unsuccessful account access events. (Manual) | the benchmark gives no command |
| 1.149 | OL07-00-030620 The Oracle Linux operating system must generate audit records for all successful account access events. (Manual) | the benchmark gives no command |
| 1.150 | OL07-00-030630 The Oracle Linux operating system must audit all uses of the passwd command. (Manual) | the benchmark gives no command |
| 1.151 | OL07-00-030640 The Oracle Linux operating system must audit all uses of the unix_chkpwd command. (Manual) | the benchmark gives no command |
| 1.152 | OL07-00-030650 The Oracle Linux operating system must audit all uses of the gpasswd command. (Manual) | the benchmark gives no command |
| 1.153 | OL07-00-030660 The Oracle Linux operating system must audit all uses of the chage command. (Manual) | the benchmark gives no command |
| 1.154 | OL07-00-030670 The Oracle Linux operating system must audit all uses of the userhelper command. (Manual) | the benchmark gives no command |
| 1.155 | OL07-00-030680 The Oracle Linux operating system must audit all uses of the su command. (Manual) | the benchmark gives no command |
| 1.156 | OL07-00-030690 The Oracle Linux operating system must audit all uses of the sudo command. (Manual) | the benchmark gives no command |
| 1.157 | OL07-00-030700 The Oracle Linux operating system must audit all uses of the sudoers file and all files in the /etc/sudoers.d/ directory. (Manual) | the benchmark gives no command |
| 1.158 | OL07-00-030710 The Oracle Linux operating system must audit all uses of the newgrp command. (Manual) | the benchmark gives no command |
| 1.159 | OL07-00-030720 The Oracle Linux operating system must audit all uses of the chsh command. (Manual) | the benchmark gives no command |
| 1.160 | OL07-00-030740 The Oracle Linux operating system must audit all uses of the mount command and syscall. (Manual) | the benchmark gives no command |
| 1.161 | OL07-00-030750 The Oracle Linux operating system must audit all uses of the umount command. (Manual) | the benchmark gives no command |
| 1.162 | OL07-00-030760 The Oracle Linux operating system must audit all uses of the postdrop command. (Manual) | the benchmark gives no command |
| 1.163 | OL07-00-030770 The Oracle Linux operating system must audit all uses of the postqueue command. (Manual) | the benchmark gives no command |
| 1.164 | OL07-00-030780 The Oracle Linux operating system must audit all uses of the ssh-keysign command. (Manual) | the benchmark gives no command |
| 1.165 | OL07-00-030800 The Oracle Linux operating system must audit all uses of the crontab command. (Manual) | the benchmark gives no command |
| 1.167 | OL07-00-030810 The Oracle Linux operating system must audit all uses of the pam_timestamp_check command. (Manual) | the benchmark gives no command |
| 1.168 | OL07-00-030819 The Oracle Linux operating system must audit all uses of the create_module syscall. (Manual) | the benchmark gives no command |
| 1.169 | OL07-00-030820 The Oracle Linux operating system must audit all uses of the init_module and finit_module syscalls. (Manual) | the benchmark gives no command |
| 1.170 | OL07-00-030830 The Oracle Linux operating system must audit all uses of the delete_module syscall. (Manual) | the benchmark gives no command |
| 1.171 | OL07-00-030840 The Oracle Linux operating system must audit all uses of the kmod command. (Manual) | the benchmark gives no command |
| 1.172 | OL07-00-030870 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Manual) | the benchmark gives no command |
| 1.173 | OL07-00-030871 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Manual) | the benchmark gives no command |
| 1.174 | OL07-00-030872 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Manual) | the benchmark gives no command |
| 1.175 | OL07-00-030873 The Oracle Linux operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Manual) | the benchmark gives no command |
| 1.177 | OL07-00-030910 The Oracle Linux operating system must audit all uses of the unlink, unlinkat, rename, renameat, and rmdir syscalls. (Manual) | the benchmark gives no command |
| 1.178 | OL07-00-031000 The Oracle Linux operating system must send rsyslog output to a log aggregation server. (Manual) | the benchmark gives no command |
| 1.179 | OL07-00-031010 The Oracle Linux operating system must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation. (Manual) | the benchmark gives no command |
| 1.180 | OL07-00-032000 The Oracle Linux operating system must use a virus scan program. (Manual) | the benchmark gives no command |
| 1.181 | OL07-00-040000 The Oracle Linux operating system must limit the number of concurrent sessions to 10 for all accounts and/or account types. (Manual) | the benchmark gives no command |
| 1.182 | OL07-00-040100 The Oracle Linux operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management Component Local Service Assessment (PPSM CLSA) and vulnerability assessments. (Manual) | the benchmark gives no command |
| 1.183 | OL07-00-040110 The Oracle Linux 7 operating system must implement DoD-approved encryption to protect the confidentiality of SSH connections. (Manual) | the benchmark gives no command |
| 1.185 | OL07-00-040170 The Oracle Linux operating system must display the Standard Mandatory DoD Notice and Consent Banner immediately prior to, or as part of, remote access logon prompts. (Manual) | the benchmark gives no command |
| 1.186 | OL07-00-040180 The Oracle Linux operating system must implement cryptography to protect the integrity of Lightweight Directory Access Protocol (LDAP) authentication communications. (Manual) | the benchmark gives no command |
| 1.187 | OL07-00-040190 The Oracle Linux operating system must implement cryptography to protect the integrity of Lightweight Directory Access Protocol (LDAP) communications. (Manual) | the benchmark gives no command |
| 1.188 | OL07-00-040200 The Oracle Linux operating system must implement cryptography to protect the integrity of Lightweight Directory Access Protocol (LDAP) communications. (Manual) | the benchmark gives no command |
| 1.192 | OL07-00-040320 The Oracle Linux operating system must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Manual) | the benchmark gives no command |
| 1.193 | OL07-00-040330 The Oracle Linux operating system must be configured so that the SSH daemon does not allow authentication using RSA rhosts authentication. (Manual) | the benchmark gives no command |
| 1.194 | OL07-00-040340 The Oracle Linux operating system must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Manual) | the benchmark gives no command |
| 1.195 | OL07-00-040350 The Oracle Linux operating system must be configured so that the SSH daemon does not allow authentication using rhosts authentication. (Manual) | the benchmark gives no command |
| 1.196 | OL07-00-040360 The Oracle Linux operating system must display the date and time of the last successful account logon upon an SSH logon. (Manual) | the benchmark gives no command |
| 1.197 | OL07-00-040370 The Oracle Linux operating system must not permit direct logons to the root account using remote access via SSH. (Manual) | the benchmark gives no command |
| 1.198 | OL07-00-040380 The Oracle Linux operating system must be configured so that the SSH daemon does not allow authentication using known hosts authentication. (Manual) | the benchmark gives no command |
| 1.199 | OL07-00-040390 The Oracle Linux operating system must be configured so that the SSH daemon is configured to only use the SSHv2 protocol. (Manual) | the benchmark gives no command |
| 1.200 | OL07-00-040400 The Oracle Linux operating system must be configured so that the SSH daemon is configured to only use Message Authentication Codes (MACs) employing FIPS 140-2 approved cryptographic hash algorithms. (Manual) | the benchmark gives no command |
| 1.203 | OL07-00-040430 The Oracle Linux operating system must be configured so that the SSH daemon does not permit Generic Security Service Application Program Interface (GSSAPI) authentication unless needed. (Manual) | the benchmark gives no command |
| 1.204 | OL07-00-040440 The Oracle Linux operating system must be configured so that the SSH daemon does not permit Kerberos authentication unless needed. (Manual) | the benchmark gives no command |
| 1.205 | OL07-00-040450 The Oracle Linux operating system must be configured so that the SSH daemon performs strict mode checking of home directory configuration files. (Manual) | the benchmark gives no command |
| 1.206 | OL07-00-040460 The Oracle Linux operating system must be configured so that the SSH daemon uses privilege separation. (Manual) | the benchmark gives no command |
| 1.207 | OL07-00-040470 The Oracle Linux operating system must be configured so that the SSH daemon does not allow compression or only allows compression after successful authentication. (Manual) | the benchmark gives no command |
| 1.211 | OL07-00-040530 The Oracle Linux operating system must display the date and time of the last successful account logon upon logon. (Manual) | the benchmark gives no command |
| 1.224 | OL07-00-040670 Network interfaces configured on The Oracle Linux operating system must not be in promiscuous mode. (Manual) | the benchmark gives no command |
| 1.229 | OL07-00-040711 The Oracle Linux operating system SSH daemon must prevent remote hosts from connecting to the proxy display. (Manual) | the benchmark gives no command |
| 1.231 | OL07-00-040720 The Oracle Linux operating system must be configured so that if the Trivial File Transfer Protocol (TFTP) server is required, the TFTP daemon is configured to operate in secure mode. (Manual) | the benchmark gives no command |
| 1.234 | OL07-00-040750 The Oracle Linux operating system must be configured so that the Network File System (NFS) is configured to use RPCSEC_GSS. (Manual) | the benchmark gives no command |
| 1.235 | OL07-00-040800 SNMP community strings on the Oracle Linux operating system must be changed from the default. (Manual) | the benchmark gives no command |
| 1.236 | OL07-00-040810 The Oracle Linux operating system access control program must be configured to grant or deny system access to specific hosts and services. (Manual) | the benchmark gives no command |
| 1.237 | OL07-00-040820 The Oracle Linux operating system must not have unauthorized IP tunnels configured. (Manual) | the benchmark gives no command |
| 1.240 | OL07-00-041002 The Oracle Linux operating system must implement multifactor authentication for access to privileged accounts via pluggable authentication modules (PAM). (Manual) | the benchmark gives no command |
| 1.241 | OL07-00-041003 The Oracle Linux operating system must implement certificate status checking for PKI authentication. (Manual) | the benchmark gives no command |
| 1.242 | OL07-00-041010 The Oracle Linux operating system must be configured so that all wireless network adapters are disabled. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
