# CIS Solaris 11 SPARC STIG Benchmark v1.0.0

Working files for the CIS Solaris 11 SPARC STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Solaris_11_SPARC_STIG_Benchmark_v1.0.0.xlsx` | All 217 recommendations with their audit and remediation details |
| `CIS_Solaris_11_SPARC_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_solaris_11_sparc_stig_v1.sh` | Shell script: 0 ready to run, 12 to review first |
| `cat2_solaris_11_sparc_stig_v1.sh` | Shell script: 0 ready to run, 121 to review first |
| `cat3_solaris_11_sparc_stig_v1.sh` | Shell script: 0 ready to run, 43 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 14 |
| CAT II | 154 |
| CAT III | 49 |

## Requirements

- Solaris 11 SPARC STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_solaris_11_sparc_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_solaris_11_sparc_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_solaris_11_sparc_stig_v1.sh --apply --only ID # run one setting, also a review one
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

**Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (176)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | SOL-11.1-010040 The audit system must produce records containing sufficient information to establish the identity of any user/subject associated with the event. (Manual) | CIS marks it as Manual |
| 1.2 | SOL-11.1-010060 The audit system must support an audit reduction capability. (Manual) | CIS marks it as Manual |
| 1.3 | SOL-11.1-010070 The audit system records must be able to be used by a report generation capability. (Manual) | CIS marks it as Manual |
| 1.4 | SOL-11.1-010080 The operating system must provide the capability to automatically process audit records for events of interest based upon selectable, event criteria. (Manual) | CIS marks it as Manual |
| 1.5 | SOL-11.1-010100 The audit records must provide data for all auditable events defined at the organizational level for the organization-defined information system components. (Manual) | CIS marks it as Manual |
| 1.6 | SOL-11.1-010120 The operating system must generate audit records for the selected list of auditable events as defined in DoD list of events. (Manual) | CIS marks it as Manual |
| 1.7 | SOL-11.1-010130 The operating system must support the capability to compile audit records from multiple components within the system into a system-wide (logical or physical) audit trail that is time-correlated to within organization-defined level of tolerance. (Manual) | CIS marks it as Manual |
| 1.8 | SOL-11.1-010140 Audit records must include what type of events occurred. (Manual) | CIS marks it as Manual |
| 1.9 | SOL-11.1-010150 Audit records must include when (date and time) the events occurred. (Manual) | CIS marks it as Manual |
| 1.10 | SOL-11.1-010160 Audit records must include where the events occurred. (Manual) | CIS marks it as Manual |
| 1.11 | SOL-11.1-010170 Audit records must include the sources of the events that occurred. (Manual) | CIS marks it as Manual |
| 1.12 | SOL-11.1-010180 Audit records must include the outcome (success or failure) of the events that occurred. (Manual) | CIS marks it as Manual |
| 1.13 | SOL-11.1-010220 The audit system must be configured to audit file deletions. (Manual) | CIS marks it as Manual |
| 1.14 | SOL-11.1-010230 The audit system must be configured to audit account creation. (Manual) | CIS marks it as Manual |
| 1.15 | SOL-11.1-010250 The audit system must be configured to audit account modification. (Manual) | CIS marks it as Manual |
| 1.16 | SOL-11.1-010260 The operating system must automatically audit account disabling actions. (Manual) | CIS marks it as Manual |
| 1.17 | SOL-11.1-010270 The operating system must automatically audit account termination. (Manual) | CIS marks it as Manual |
| 1.18 | SOL-11.1-010290 The operating system must ensure unauthorized, security-relevant configuration changes detected are tracked. (Manual) | CIS marks it as Manual |
| 1.19 | SOL-11.1-010300 The audit system must be configured to audit all administrative, privileged, and security actions. (Manual) | CIS marks it as Manual |
| 1.20 | SOL-11.1-010310 The audit system must be configured to audit login, logout, and session initiation. (Manual) | CIS marks it as Manual |
| 1.21 | SOL-11.1-010320 The audit system must be configured to audit all discretionary access control permission modifications. (Manual) | CIS marks it as Manual |
| 1.22 | SOL-11.1-010330 The audit system must be configured to audit the loading and unloading of dynamic kernel modules. (Manual) | CIS marks it as Manual |
| 1.23 | SOL-11.1-010340 The audit system must be configured to audit failed attempts to access files and programs. (Manual) | CIS marks it as Manual |
| 1.25 | SOL-11.1-010360 The auditing system must not define a different auditing level for specific users. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 1.26 | SOL-11.1-010370 The audit system must alert the SA when the audit storage volume approaches its capacity. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.27 | SOL-11.1-010380 The audit system must alert the System Administrator (SA) if there is any type of audit failure. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.28 | SOL-11.1-010390 The operating system must alert designated organizational officials in the event of an audit processing failure. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.29 | SOL-11.1-010400 The operating system must allocate audit record storage capacity. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 1.30 | SOL-11.1-010410 The operating system must configure auditing to reduce the likelihood of storage capacity being exceeded. (Manual) | CIS marks it as Manual |
| 1.31 | SOL-11.1-010420 The operating system must shut down by default upon audit failure (unless availability is an overriding concern). (Manual) | CIS marks it as Manual |
| 1.32 | SOL-11.1-010440 The operating system must protect audit information from unauthorized access. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 1.33 | SOL-11.1-020010 The System packages must be up to date with the most recent vendor updates and security fixes. (Manual) | CIS marks it as Manual |
| 1.34 | SOL-11.1-020020 The system must verify that package updates are digitally signed. (Manual) | CIS marks it as Manual |
| 1.35 | SOL-11.1-020030 The operating system must protect audit tools from unauthorized access. (Manual) | CIS marks it as Manual |
| 1.36 | SOL-11.1-020040 The operating system must protect audit tools from unauthorized modification. (Manual) | CIS marks it as Manual |
| 1.37 | SOL-11.1-020050 The operating system must protect audit tools from unauthorized deletion. (Manual) | CIS marks it as Manual |
| 1.38 | SOL-11.1-020090 The finger daemon package must not be installed. (Manual) | CIS marks it as Manual |
| 1.39 | SOL-11.1-020080 System packages must be configured with the vendor-provided files, permissions, and ownerships. (Manual) | CIS marks it as Manual |
| 1.40 | SOL-11.1-020100 The legacy remote network access utilities daemons must not be installed. (Manual) | CIS marks it as Manual |
| 1.41 | SOL-11.1-020110 The NIS package must not be installed. (Manual) | CIS marks it as Manual |
| 1.42 | SOL-11.1-020120 The pidgin IM client package must not be installed. (Manual) | CIS marks it as Manual |
| 1.43 | SOL-11.1-020130 The FTP daemon must not be installed unless required. (Manual) | CIS marks it as Manual |
| 1.44 | SOL-11.1-020140 The TFTP service daemon must not be installed unless required. (Manual) | CIS marks it as Manual |
| 1.45 | SOL-11.1-020150 The telnet service daemon must not be installed unless required. (Manual) | CIS marks it as Manual |
| 1.46 | SOL-11.1-020160 The UUCP service daemon must not be installed unless required. (Manual) | CIS marks it as Manual |
| 1.47 | SOL-11.1-020170 The rpcbind service must be configured for local only services unless organizationally defined. (Manual) | CIS marks it as Manual |
| 1.48 | SOL-11.1-020180 The VNC server package must not be installed unless required. (Manual) | CIS marks it as Manual |
| 1.49 | SOL-11.1-020190 The operating system must employ automated mechanisms, per organization-defined frequency, to detect the addition of unauthorized components/devices into the operating system. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.50 | SOL-11.1-020220 The operating system must be configured to provide essential capabilities. (Manual) | CIS marks it as Manual |
| 1.51 | SOL-11.1-020230 The operating system must employ automated mechanisms to prevent program execution in accordance with the organization-defined specifications. (Manual) | CIS marks it as Manual |
| 1.52 | SOL-11.1-020300 All run control scripts must have mode 0755 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.53 | SOL-11.1-020310 All run control scripts must have no extended ACLs. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.57 | SOL-11.1-020350 Run control scripts must not execute world writable programs or scripts. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.58 | SOL-11.1-020360 All system start-up files must be owned by root. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.59 | SOL-11.1-020370 All system start-up files must be group-owned by root, sys, or bin. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.60 | SOL-11.1-020380 System start-up files must only execute programs owned by a privileged UID or an application. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.62 | SOL-11.1-020510 All .Xauthority files must have mode 0600 or less permissive. (Manual) | CIS marks it as Manual |
| 1.63 | SOL-11.1-020520 The .Xauthority files must not have extended ACLs. (Manual) | CIS marks it as Manual |
| 1.66 | SOL-11.1-020550 The .Xauthority utility must only permit access to authorized hosts. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.68 | SOL-11.1-030010 The graphical login service provides the capability of logging into the system using an X-Windows type interface from the console. If graphical login access for the console is required, the service must be in local-only mode. (Manual) | CIS marks it as Manual |
| 1.69 | SOL-11.1-030030 Generic Security Services (GSS) must be disabled. (Manual) | CIS marks it as Manual |
| 1.70 | SOL-11.1-030040 Systems services that are not required must be disabled. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.71 | SOL-11.1-030050 TCP Wrappers must be enabled and configured per site policy to only allow access by approved hosts and services. (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.72 | SOL-11.1-030060 The operating system must disable information system functionality that provides the capability for automatic execution of code on mobile devices without user direction. (Manual) | CIS marks it as Manual |
| 1.73 | SOL-11.1-040010 User passwords must be changed at least every 60 days. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.74 | SOL-11.1-040020 The operating system must automatically terminate temporary accounts within 72 hours. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.75 | SOL-11.1-040030 The operating system must enforce minimum password lifetime restrictions. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.76 | SOL-11.1-040040 User passwords must be at least 15 characters in length. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.77 | SOL-11.1-040060 The system must require at least eight characters be changed between the old and new passwords during a password change. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.78 | SOL-11.1-040070 The system must require passwords to contain at least one uppercase alphabetic character. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.79 | SOL-11.1-040080 The operating system must enforce password complexity requiring that at least one lowercase character is used. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.80 | SOL-11.1-040090 The system must require passwords to contain at least one numeric character. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.81 | SOL-11.1-040100 The system must require passwords to contain at least one special character. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.82 | SOL-11.1-040110 The system must require passwords to contain no more than three consecutive repeating characters. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.83 | SOL-11.1-040120 The system must not have accounts configured with blank or null passwords. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.84 | SOL-11.1-040130 Systems must employ cryptographic hashes for passwords using the SHA-2 family of algorithms or FIPS 140-2 approved successors. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.85 | SOL-11.1-040140 The system must disable accounts after three consecutive unsuccessful login attempts. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.86 | SOL-11.1-040160 The delay between login prompts following a failed login attempt must be at least 4 seconds. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.87 | SOL-11.1-040170 The system must require users to re-authenticate to unlock a graphical desktop environment. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 1.88 | SOL-11.1-040180 Graphical desktop environments provided by the system must automatically lock after 15 minutes of inactivity. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 1.89 | SOL-11.1-040190 The system must prevent the use of dictionary words for passwords. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.90 | SOL-11.1-040200 The system must restrict the ability of users to assume excessive privileges to members of a defined group and prevent unauthorized users from accessing administrative tools. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.91 | SOL-11.1-040230 The operating system must require individuals to be authenticated with an individual authenticator prior to using a group authenticator. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.92 | SOL-11.1-040250 The default umask for system and users must be 077. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 1.93 | SOL-11.1-040260 The default umask for FTP users must be 077. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.94 | SOL-11.1-040270 The value mesg n must be configured as the default setting for all users. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 1.95 | SOL-11.1-040280 User accounts must be locked after 35 days of inactivity. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.96 | SOL-11.1-040310 Login services for serial ports must be disabled. (Manual) | CIS marks it as Manual |
| 1.97 | SOL-11.1-040315 Access to a domain console via telnet must be restricted to the local host. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.98 | SOL-11.1-040316 Access to a logical domain console must be restricted to authorized users. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.99 | SOL-11.1-040320 The nobody access for RPC encryption key storage service must be disabled. (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.100 | SOL-11.1-040330 X11 forwarding for SSH must be disabled. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.101 | SOL-11.1-040331 The sshd server must bind the X11 forwarding server to the loopback address. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.102 | SOL-11.1-040340 Consecutive login attempts for SSH must be limited to 3. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.103 | SOL-11.1-040350 The rhost-based authentication for SSH must be disabled. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.104 | SOL-11.1-040360 Direct root account login must not be permitted for SSH access. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.105 | SOL-11.1-040370 Login must not be permitted with empty/null passwords for SSH. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.106 | SOL-11.1-040380 The operating system must terminate the network connection associated with a communications session at the end of the session or after 10 minutes of inactivity. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.107 | SOL-11.1-040390 Host-based authentication for login-based services must be disabled. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.108 | SOL-11.1-040400 The use of FTP must be restricted. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has alternatives or conditions |
| 1.109 | SOL-11.1-040410 The system must not allow autologin capabilities from the GNOME desktop. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.110 | SOL-11.1-040420 Unauthorized use of the at or cron capabilities must not be permitted. (Manual) | CIS marks it as Manual |
| 1.111 | SOL-11.1-040430 Logins to the root account must be restricted to the system console only. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.112 | SOL-11.1-040450 The operating system, upon successful logon, must display to the user the date and time of the last logon (access). (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.115 | SOL-11.1-040480 The operating system must not allow logins for users with blank passwords. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.116 | SOL-11.1-040490 The operating system must prevent remote devices that have established a non-remote connection with the system from communicating outside of the communication path with resources in external networks. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.117 | SOL-11.1-040500 The operating system must limit the number of concurrent sessions for each account to an organization-defined number of sessions. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows |
| 1.118 | SOL-11.1-050010 The system must disable directed broadcast packet forwarding. (Manual) | CIS marks it as Manual |
| 1.119 | SOL-11.1-050020 The system must not respond to ICMP timestamp requests. (Manual) | CIS marks it as Manual |
| 1.120 | SOL-11.1-050030 The system must not respond to ICMP broadcast timestamp requests. (Manual) | CIS marks it as Manual |
| 1.121 | SOL-11.1-050040 The system must not respond to ICMP broadcast netmask requests. (Manual) | CIS marks it as Manual |
| 1.122 | SOL-11.1-050050 The system must not respond to broadcast ICMP echo requests. (Manual) | CIS marks it as Manual |
| 1.123 | SOL-11.1-050060 The system must not respond to multicast echo requests. (Manual) | CIS marks it as Manual |
| 1.124 | SOL-11.1-050070 The system must ignore ICMP redirect messages. (Manual) | CIS marks it as Manual |
| 1.125 | SOL-11.1-050080 The system must set strict multihoming. (Manual) | CIS marks it as Manual |
| 1.126 | SOL-11.1-050090 The system must disable ICMP redirect messages. (Manual) | CIS marks it as Manual |
| 1.127 | SOL-11.1-050100 The system must disable TCP reverse IP source routing. (Manual) | CIS marks it as Manual |
| 1.128 | SOL-11.1-050110 The system must set maximum number of half-open TCP connections to 4096. (Manual) | CIS marks it as Manual |
| 1.129 | SOL-11.1-050120 The system must set maximum number of incoming connections to 1024. (Manual) | CIS marks it as Manual |
| 1.130 | SOL-11.1-050130 The system must disable network routing unless required. (Manual) | CIS marks it as Manual; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 1.131 | SOL-11.1-050140 The system must implement TCP Wrappers. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.132 | SOL-11.1-050240 The boundary protection system (firewall) must be configured to deny network traffic by default and must allow network traffic by exception (i.e., deny all, permit by exception). (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.133 | SOL-11.1-050370 The system must prevent local applications from generating source-routed packets. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.134 | SOL-11.1-050380 The operating system must display the DoD approved system use notification message or banner before granting access to the system for general system logons. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.135 | SOL-11.1-050390 The operating system must display the DoD approved system use notification message or banner for SSH connections. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.136 | SOL-11.1-050410 The GNOME service must display the DoD approved system use notification message or banner before granting access to the system. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 1.137 | SOL-11.1-050430 The FTP service must display the DoD approved system use notification message or banner before granting access to the system. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 1.138 | SOL-11.1-050460 The operating system must terminate all sessions and network connections when nonlocal maintenance is completed. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.139 | SOL-11.1-050470 The operating system must prevent internal users from sending out packets which attempt to manipulate or spoof invalid IP addresses. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.141 | SOL-11.1-060010 The operating system must use mechanisms for authentication to a cryptographic module meeting the requirements of applicable federal laws, Executive orders, directives, policies, regulations, standards, and guidance for such authentication. (Manual) | CIS marks it as Manual |
| 1.142 | SOL-11.1-060060 The operating system must employ FIPS-validate or NSA-approved cryptography to implement digital signatures. (Manual) | CIS marks it as Manual |
| 1.143 | SOL-11.1-060070 The operating system must protect the integrity of transmitted information. (Manual) | CIS marks it as Manual |
| 1.144 | SOL-11.1-060080 The operating system must employ cryptographic mechanisms to recognize changes to information during transmission unless otherwise protected by alternative physical measures. (Manual) | CIS marks it as Manual |
| 1.149 | SOL-11.1-060130 The operating system must implement DoD-approved encryption to protect the confidentiality of remote access sessions. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.150 | SOL-11.1-060140 The operating system must use cryptographic mechanisms to protect and restrict access to information on portable digital media. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.151 | SOL-11.1-060150 The operating system must employ cryptographic mechanisms to protect information in storage. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 1.152 | SOL-11.1-060160 The operating system must protect the confidentiality and integrity of information at rest. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 1.153 | SOL-11.1-060170 The operating system must employ cryptographic mechanisms to prevent unauthorized disclosure of information at rest unless otherwise protected by alternative physical measures. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 1.154 | SOL-11.1-060180 The operating system must use cryptographic mechanisms to protect the integrity of audit information. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.155 | SOL-11.1-060190 The operating system must protect the integrity of transmitted information. (Manual) | CIS marks it as Manual; the next step depends on what the command shows |
| 1.156 | SOL-11.1-070010 The sticky bit must be set on all world writable directories. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.157 | SOL-11.1-070020 Permissions on user home directories must be 750 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.158 | SOL-11.1-070030 Permissions on user . (hidden) files must be 750 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.159 | SOL-11.1-070040 Permissions on user .netrc files must be 750 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.160 | SOL-11.1-070050 There must be no user .rhosts files. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.164 | SOL-11.1-070090 All home directories must be owned by the respective user assigned to it in /etc/passwd. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.172 | SOL-11.1-070170 The system must not allow users to configure .forward files. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.173 | SOL-11.1-070180 World-writable files must not exist. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.178 | SOL-11.1-070240 The operating system must reveal error messages only to authorized personnel. (Manual) | CIS marks it as Manual |
| 1.179 | SOL-11.1-070250 The operating system must protect the audit records resulting from non-local accesses to privileged accounts and the execution of privileged functions. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 1.180 | SOL-11.1-070260 The operator must document all file system objects that have non-standard access control list settings. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.182 | SOL-11.1-080020 The system must implement non-executable program stacks. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.183 | SOL-11.1-080030 Address Space Layout Randomization (ASLR) must be enabled. (Manual) | CIS marks it as Manual |
| 1.184 | SOL-11.1-080040 Process core dumps must be disabled unless needed. (Manual) | CIS marks it as Manual |
| 1.185 | SOL-11.1-080045 The system must be configured to store any process core dumps in a specific, centralized directory. (Manual) | CIS marks it as Manual |
| 1.186 | SOL-11.1-080050 The centralized process core dump data directory must be owned by root. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.188 | SOL-11.1-080070 The centralized process core dump data directory must have mode 0700 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.189 | SOL-11.1-080080 Kernel core dumps must be disabled unless needed. (Manual) | CIS marks it as Manual |
| 1.190 | SOL-11.1-080090 The kernel core dump data directory must be owned by root. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.191 | SOL-11.1-080100 The kernel core dump data directory must be group-owned by root. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.192 | SOL-11.1-080110 The kernel core dump data directory must have mode 0700 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.193 | SOL-11.1-080130 The system must require passwords to change the boot device settings. (SPARC) (Manual) | CIS marks it as Manual |
| 1.194 | SOL-11.1-080150 The operating system must implement transaction recovery for transaction-based systems. (Manual) | CIS marks it as Manual |
| 1.195 | SOL-11.1-080160 SNMP communities, users, and passphrases must be changed from the default. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a file has to be edited |
| 1.196 | SOL-11.1-090010 A file integrity baseline must be created, maintained, and reviewed at least weekly to determine if unauthorized changes have been made to important system files located in the root file system. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.197 | SOL-11.1-090020 The operating system must synchronize internal information system clocks with a server that is synchronized to one of the redundant United States Naval Observatory (USNO) time servers or a time server designated for the appropriate DOD network (NIPRNet/SIPRNet), and/or the Global Positioning System (GPS). (Manual) | CIS marks it as Manual; a file has to be edited |
| 1.198 | SOL-11.1-090030 Direct logins must not be permitted to shared, default, application, or utility accounts. (Manual) | CIS marks it as Manual |
| 1.199 | SOL-11.1-090040 The system must not have any unnecessary accounts. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 1.207 | SOL-11.1-090220 The operating system must back up audit records at least every seven days onto a different system or system component than the system or component being audited. (Manual) | CIS marks it as Manual |
| 1.211 | SOL-11.1-090280 The operating system must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial of service attacks. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.212 | SOL-11.1-100010 The /etc/zones directory, and its contents, must have the vendor default owner, group, and permissions. (Manual) | CIS marks it as Manual |
| 1.213 | SOL-11.1-100020 The limitpriv zone option must be set to the vendor default or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.214 | SOL-11.1-100030 The systems physical devices must not be assigned to non-global zones. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.215 | SOL-11.1-100040 The audit system must identify in which zone an event occurred. (Manual) | CIS marks it as Manual |
| 1.216 | SOL-11.1-100050 The audit system must maintain a central audit trail for all zones. (Manual) | CIS marks it as Manual |
| 1.217 | SOL-11.1-120410 The operating system must monitor for unauthorized connections of mobile devices to organizational information systems. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |

## Not in the scripts (41)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.24 | SOL-11.1-010350 The operating system must protect against an individual falsely denying having performed a particular action. In order to do so the system must be configured to send audit records to a remote audit server. (Manual) | the benchmark gives no command |
| 1.54 | SOL-11.1-020320 Run control scripts executable search paths must contain only authorized paths. (Manual) | the benchmark gives no command |
| 1.55 | SOL-11.1-020330 Run control scripts library search paths must contain only authorized paths. (Manual) | the benchmark gives no command |
| 1.56 | SOL-11.1-020340 Run control scripts lists of preloaded libraries must contain only authorized paths. (Manual) | the benchmark gives no command |
| 1.61 | SOL-11.1-020500 Any X Windows host must write .Xauthority files. (Manual) | the benchmark gives no command |
| 1.64 | SOL-11.1-020530 X displays must not be exported to the world. (Manual) | the benchmark gives no command |
| 1.65 | SOL-11.1-020540 .Xauthority or X*.hosts (or equivalent) file(s) must be used to restrict access to the X server. (Manual) | the benchmark gives no command |
| 1.67 | SOL-11.1-020560 X Window System connections that are not required must be disabled. (Manual) | the benchmark gives no command |
| 1.113 | SOL-11.1-040460 The operating system must provide the capability for users to directly initiate session lock mechanisms. (Manual) | the benchmark gives no command |
| 1.114 | SOL-11.1-040470 The operating system session lock mechanism, when activated on a device with a display screen, must place a publicly viewable pattern onto the associated display, hiding what was previously visible on the screen. (Manual) | the benchmark gives no command |
| 1.140 | SOL-11.1-050480 Wireless network adapters must be disabled. (Manual) | the benchmark gives no command |
| 1.145 | SOL-11.1-060090 The operating system must maintain the integrity of information during aggregation, packaging, and transformation in preparation for transmission. (Manual) | the benchmark gives no command |
| 1.146 | SOL-11.1-060100 The operating system must protect the confidentiality of transmitted information. (Manual) | the benchmark gives no command |
| 1.147 | SOL-11.1-060110 The operating system must employ cryptographic mechanisms to prevent unauthorized disclosure of information during transmission unless otherwise protected by alternative physical measures. (Manual) | the benchmark gives no command |
| 1.148 | SOL-11.1-060120 The operating system must maintain the confidentiality of information during aggregation, packaging, and transformation in preparation for transmission. (Manual) | the benchmark gives no command |
| 1.161 | SOL-11.1-070060 Groups assigned to users must exist in the /etc/group file. (Manual) | the benchmark gives no command |
| 1.162 | SOL-11.1-070070 Users must have a valid home directory assignment. (Manual) | the benchmark gives no command |
| 1.163 | SOL-11.1-070080 All user accounts must be configured to use a home directory that exists. (Manual) | the benchmark gives no command |
| 1.165 | SOL-11.1-070100 Duplicate User IDs (UIDs) must not exist for users within the organization. (Manual) | the benchmark gives no command |
| 1.166 | SOL-11.1-070110 Duplicate UIDs must not exist for multiple non-organizational users. (Manual) | the benchmark gives no command |
| 1.167 | SOL-11.1-070120 Duplicate Group IDs (GIDs) must not exist for multiple groups. (Manual) | the benchmark gives no command |
| 1.168 | SOL-11.1-070130 Reserved UIDs 0-99 must only be used by system accounts. (Manual) | the benchmark gives no command |
| 1.169 | SOL-11.1-070140 Duplicate user names must not exist. (Manual) | the benchmark gives no command |
| 1.170 | SOL-11.1-070150 Duplicate group names must not exist. (Manual) | the benchmark gives no command |
| 1.171 | SOL-11.1-070160 User .netrc files must not exist. (Manual) | the benchmark gives no command |
| 1.174 | SOL-11.1-070190 All valid SUID/SGID files must be documented. (Manual) | the benchmark gives no command |
| 1.175 | SOL-11.1-070200 The operating system must have no unowned files. (Manual) | the benchmark gives no command |
| 1.176 | SOL-11.1-070210 The operating system must have no files with extended attributes. (Manual) | the benchmark gives no command |
| 1.177 | SOL-11.1-070220 The root account must be the only account with GID of 0. (Manual) | the benchmark gives no command |
| 1.181 | SOL-11.1-080010 The operating system must be a supported release. (Manual) | the benchmark gives no command |
| 1.187 | SOL-11.1-080060 The centralized process core dump data directory must be group-owned by root, bin, or sys. (Manual) | the benchmark gives no command |
| 1.200 | SOL-11.1-090050 The operating system must conduct backups of user-level information contained in the operating system per organization-defined frequency to conduct backups consistent with recovery time and recovery point objectives. (Manual) | the benchmark gives no command |
| 1.201 | SOL-11.1-090060 The operating system must conduct backups of system-level information contained in the information system per organization-defined frequency to conduct backups that are consistent with recovery time and recovery point objectives. (Manual) | the benchmark gives no command |
| 1.202 | SOL-11.1-090070 The operating system must conduct backups of operating system documentation including security-related documentation per organization-defined frequency to conduct backups that is consistent with recovery time and recovery point objectives. (Manual) | the benchmark gives no command |
| 1.203 | SOL-11.1-090100 The operating system must prevent the execution of prohibited mobile code. (Manual) | the benchmark gives no command |
| 1.204 | SOL-11.1-090115 The operating system must employ PKI solutions at workstations, servers, or mobile computing devices on the network to create, manage, distribute, use, store, and revoke digital certificates. (Manual) | the benchmark gives no command |
| 1.205 | SOL-11.1-090120 The operating system must prevent non-privileged users from circumventing malicious code protection capabilities. (Manual) | the benchmark gives no command |
| 1.206 | SOL-11.1-090130 The operating system must employ malicious code protection mechanisms at workstations, servers, or mobile computing devices on the network to detect and eradicate malicious code transported by electronic mail, electronic mail attachments, web accesses, removable media, or other common means. (Manual) | the benchmark gives no command |
| 1.208 | SOL-11.1-090240 All manual editing of system-relevant files shall be done using the pfedit command, which logs changes made to the files. (Manual) | the benchmark gives no command |
| 1.209 | SOL-11.1-090250 The operating system must verify the correct operation of security functions in accordance with organization-defined conditions and in accordance with organization-defined frequency (if periodic verification). (Manual) | the benchmark gives no command |
| 1.210 | SOL-11.1-090270 The operating system must identify potentially security-relevant error conditions. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
