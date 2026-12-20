# CIS Ubuntu Linux 24.04 LTS STIG Benchmark v1.0.0

Working files for the CIS Ubuntu Linux 24.04 LTS STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Ubuntu_Linux_24.04_LTS_STIG_Benchmark_v1.0.0.xlsx` | All 188 recommendations with their audit and remediation details |
| `CIS_Ubuntu_Linux_24.04_LTS_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_ubuntu_linux_24_04_lts_stig_v1.sh` | Shell script: 3 ready to run, 9 to review first |
| `cat2_ubuntu_linux_24_04_lts_stig_v1.sh` | Shell script: 42 ready to run, 83 to review first |
| `cat3_ubuntu_linux_24_04_lts_stig_v1.sh` | Shell script: 1 ready to run, 9 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 14 |
| CAT II | 156 |
| CAT III | 18 |

## Requirements

- Ubuntu Linux 24.04 LTS STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_ubuntu_linux_24_04_lts_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_ubuntu_linux_24_04_lts_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_ubuntu_linux_24_04_lts_stig_v1.sh --apply --only ID # run one setting, also a review one
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

**Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (101)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | UBTU-24-90890 The operating system must use cryptographic mechanisms to protect the integrity of audit tools. (Automated) | part of it is file content or output, not a command; a file has to be edited |
| 1.2 | UBTU-24-100010 The operating system must not have the "systemd-timesyncd" package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.3 | UBTU-24-100020 The operating system must not have the "ntp" package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.4 | UBTU-24-100030 The operating system must not have the "telnet" package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.5 | UBTU-24-100040 The operating system must not have the "rsh-server" package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.7 | UBTU-24-100110 The operating system must configure AIDE to perform file integrity checking on the file system. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 1.8 | UBTU-24-100120 The operating system must be configured so that the script that runs each 30 days or less to check file integrity is the default. (Manual) | CIS marks it as Manual |
| 1.12 | UBTU-24-100310 The operating system must enable and run the Uncomplicated Firewall (ufw). (Automated) | a firewall change can cut off remote access |
| 1.14 | UBTU-24-100410 The operating system must produce audit records and reports containing information to establish when, where, what type, the source, and the outcome for all DOD-defined auditable events and actions in near real time. (Automated) | part of it is file content or output, not a command |
| 1.15 | UBTU-24-100450 The operating system audit event multiplexor must be configured to offload audit logs onto a different system from the system being audited. (Automated) | it has a placeholder to fill in |
| 1.24 | UBTU-24-100820 The operating system must configure the SSH daemon to use FIPS 140-3-approved ciphers to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.25 | UBTU-24-100830 The operating system must configure the SSH daemon to use Message Authentication Codes (MACs) employing FIPS 140-3-approved cryptographic hashes to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.26 | UBTU-24-100840 The operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.27 | UBTU-24-100850 The operating system must configure the SSH client to use FIPS 140-3 approved ciphers to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated) | it also needs file content or a setting that is not a command |
| 1.28 | UBTU-24-100860 The operating system's SSH client must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms. (Automated) | it also needs file content or a setting that is not a command |
| 1.32 | UBTU-24-102000 The operating system, when booted, must require authentication upon booting into single-user and maintenance modes. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.33 | UBTU-24-102010 The operating system must initiate session audits at system startup. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.37 | UBTU-24-200060 The operating system must automatically terminate a user session after inactivity timeouts have expired. (Automated) | it also needs file content or a setting that is not a command |
| 1.38 | UBTU-24-200090 The operating system must monitor remote access methods. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.39 | UBTU-24-200250 The operating system must automatically expire temporary accounts within 72 hours. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.41 | UBTU-24-200280 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.42 | UBTU-24-200290 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.43 | UBTU-24-200300 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.44 | UBTU-24-200310 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.45 | UBTU-24-200320 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.46 | UBTU-24-200580 The operating system must prevent all software from executing at higher privilege levels than users executing the software and the audit system must be configured to audit the execution of privileged functions. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.48 | UBTU-24-200640 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.49 | UBTU-24-200650 The operating system must enable the graphical user logon banner to display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.50 | UBTU-24-200660 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.51 | UBTU-24-200680 Ubuntu 24.04 LTS must be configured to enforce the acknowledgement of the Standard Mandatory DOD Notice and Consent Banner for all SSH connections. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 1.56 | UBTU-24-300009 The operating system library files must be group-owned by "root". (Automated) | it has a placeholder to fill in |
| 1.59 | UBTU-24-300012 The operating system must have system commands owned by "root" or a system account. (Automated) | it has a placeholder to fill in |
| 1.60 | UBTU-24-300013 The operating system must have system commands group-owned by "root" or a system account. (Automated) | it has a placeholder to fill in |
| 1.65 | UBTU-24-300022 The operating system must be configured so that remote X connections are disabled, unless to fulfill documented and validated mission requirements. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.66 | UBTU-24-300023 The operating system SSH daemon must prevent remote hosts from connecting to the proxy display. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.69 | UBTU-24-300026 The operating system must disable the x86 Ctrl-Alt-Delete key sequence. (Automated) | part of it is file content or output, not a command |
| 1.70 | UBTU-24-300027 The operating system must not have accounts configured with blank or null passwords. (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.72 | UBTU-24-300029 The operating system must generate audit records for all events that affect the systemd journal files. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.74 | UBTU-24-300031 The operating system must not allow unattended or automatic login via SSH. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.75 | UBTU-24-300039 The operating system must disable automatic mounting of Universal Serial Bus (USB) mass storage driver. (Automated) | USB drives stop working |
| 1.76 | UBTU-24-300041 The operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 1.81 | UBTU-24-400110 The operating system must prevent direct login into the root account. (Automated) | a mistake can block sign-in or start-up |
| 1.92 | UBTU-24-400360 Ubuntu 24.04 LTS, for PKI-based authentication, SSSD must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own |
| 1.97 | UBTU-24-500010 The operating system must generate audit records for privileged activities, nonlocal maintenance, diagnostic sessions and other system-level access. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.98 | UBTU-24-500050 The operating system must use strong authenticators in establishing nonlocal maintenance and diagnostic sessions. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.99 | UBTU-24-600000 The operating system must immediately terminate all network connections associated with SSH traffic after a period of inactivity. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.100 | UBTU-24-600010 The operating system must immediately terminate all network connections associated with SSH traffic at the end of the session or after 10 minutes of inactivity. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.101 | UBTU-24-600030 The operating system must implement NIST FIPS-validated cryptography to protect classified information and for the following: To provision digital signatures, to generate cryptographic hashes, and to protect unclassified information requiring confidentiality and cryptographic protection in accordance with applicable federal laws, Executive Orders, directives, policies, regulations, and standards. (Automated) | it has a placeholder to fill in |
| 1.105 | UBTU-24-600130 The operating system must ensure only users who need access to security functions are part of sudo group. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.106 | UBTU-24-600140 The operating system must restrict access to the kernel message buffer. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.107 | UBTU-24-600150 The operating system must set a sticky bit on all public directories to prevent unauthorized and unintended information transferred via shared system resources. (Automated) | it has a placeholder to fill in |
| 1.108 | UBTU-24-600160 The operating system must compare internal information system clocks at least every 24 hours with an authoritative time server. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.109 | UBTU-24-600180 The operating system must synchronize internal information system clocks to the authoritative time source when the time difference is greater than one second. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.110 | UBTU-24-600190 The operating system must be configured to use TCP syncookies. (Automated) | it also needs file content or a setting that is not a command |
| 1.111 | UBTU-24-600200 The operating system must configure the Uncomplicated Firewall (ufw) to rate-limit impacted network interfaces. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a firewall change can cut off remote access |
| 1.112 | UBTU-24-600230 The operating system must disable all wireless network adapters. (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it turns off Wi-Fi |
| 1.135 | UBTU-24-900070 The operating system must generate audit records for successful/unsuccessful uses of the su command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.136 | UBTU-24-900080 The operating system must generate audit records for successful/unsuccessful uses of the chfn command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.137 | UBTU-24-900090 The operating system must generate audit records for successful/unsuccessful uses of the mount command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.138 | UBTU-24-900100 The operating system must generate audit records for successful/unsuccessful uses of the umount command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.139 | UBTU-24-900110 The operating system must generate audit records for successful/unsuccessful uses of the ssh-agent command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.140 | UBTU-24-900120 The operating system must generate audit records for successful/unsuccessful uses of the ssh-keysign command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.141 | UBTU-24-900130 The operating system must generate audit records for any use of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.142 | UBTU-24-900140 The operating system must generate audit records for successful/unsuccessful uses of the chown, fchown, fchownat, and lchown system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.143 | UBTU-24-900150 The operating system must generate audit records for successful/unsuccessful uses of the chmod, fchmod, and fchmodat system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.144 | UBTU-24-900160 The operating system must generate audit records for successful/unsuccessful uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.145 | UBTU-24-900170 The operating system LTS must generate audit records for successful/unsuccessful uses of the sudo command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.146 | UBTU-24-900180 The operating system must generate audit records for successful/unsuccessful uses of the sudoedit command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.147 | UBTU-24-900190 The operating system must generate audit records for successful/unsuccessful uses of the chsh command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.148 | UBTU-24-900200 The operating system must generate audit records for successful/unsuccessful uses of the newgrp command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.149 | UBTU-24-900210 The operating system must generate audit records for successful/unsuccessful uses of the chcon command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.150 | UBTU-24-900220 The operating system must generate audit records for successful/unsuccessful uses of the apparmor_parser command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.151 | UBTU-24-900230 The operating system must generate audit records for successful/unsuccessful uses of the setfacl command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.152 | UBTU-24-900240 The operating system must generate audit records for successful/unsuccessful uses of the chacl command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.153 | UBTU-24-900250 The operating system must generate audit records for the use and modification of faillog file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.154 | UBTU-24-900260 The operating system must generate audit records for the use and modification of the lastlog file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.155 | UBTU-24-900270 The operating system must generate audit records for successful/unsuccessful uses of the passwd command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.156 | UBTU-24-900280 The operating system must generate audit records for successful/unsuccessful uses of the unix_update command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.157 | UBTU-24-900290 The operating system must generate audit records for successful/unsuccessful uses of the gpasswd command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.158 | UBTU-24-900300 The operating system must generate audit records for successful/unsuccessful uses of the chage command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.159 | UBTU-24-900310 The operating system must generate audit records for successful/unsuccessful uses of the usermod command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.160 | UBTU-24-900320 The operating system must generate audit records for successful/unsuccessful uses of the crontab command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.161 | UBTU-24-900330 The operating system must generate audit records for successful/unsuccessful uses of the pam_timestamp_check command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.162 | UBTU-24-900340 The operating system must generate audit records for successful/unsuccessful uses of the init_module and finit_module system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.163 | UBTU-24-900350 The operating system must generate audit records for successful/unsuccessful uses of the delete_module system call. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.164 | UBTU-24-900510 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers file occur. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.165 | UBTU-24-900520 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers.d directory occur. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.166 | UBTU-24-900540 The operating system must generate audit records for any successful/unsuccessful use of unlink, unlinkat, rename, renameat, and rmdir system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.167 | UBTU-24-900590 The operating system must generate audit records for the /var/log/wtmp file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.168 | UBTU-24-900600 The operating system must generate audit records for the /var/run/utmp file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.169 | UBTU-24-900610 The operating system must generate audit records for the /var/log/btmp file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.170 | UBTU-24-900730 The operating system must generate audit records for successful/unsuccessful attempts to use modprobe command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.171 | UBTU-24-900740 The operating system must generate audit records for successful/unsuccessful attempts to use the kmod command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.172 | UBTU-24-900750 The operating system must generate audit records for successful/unsuccessful attempts to use the fdisk command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.173 | UBTU-24-900920 The operating system must allocate audit record storage capacity to store at least one weeks' worth of audit records, when audit records are not immediately sent to a central audit record storage facility. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.176 | UBTU-24-900980 The operating system must alert the information system security officer (ISSO) and system administrator (SA) in the event of an audit processing failure. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.177 | UBTU-24-901220 The operating system must record time stamps for audit records that can be mapped to Coordinated Universal Time (UTC). (Automated) | it has a placeholder to fill in |
| 1.178 | UBTU-24-901230 The operating system must configure audit tools with a mode of "755" or less permissive. (Automated) | it has a placeholder to fill in |
| 1.179 | UBTU-24-901240 The operating system must configure audit tools to be owned by "root". (Automated) | it has a placeholder to fill in |
| 1.180 | UBTU-24-901250 The operating system must configure the audit tools to be group-owned by root. (Automated) | it has a placeholder to fill in |
| 1.187 | UBTU-24-901380 The operating system must be configured so that the audit log directory is not write-accessible by unauthorized users. (Automated) | part of it is file content or output, not a command |

## Not in the scripts (41)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.9 | UBTU-24-100130 The operating system must notify designated personnel if baseline configurations are changed in an unauthorized manner. The file integrity tool must notify the system administrator when changes to the baseline configuration or anomalies in the operation of any security functions are discovered. (Automated) | the benchmark gives no command |
| 1.34 | UBTU-24-200000 The operating system must limit the number of concurrent sessions to ten for all accounts and/or account types. (Automated) | the benchmark gives no command |
| 1.47 | UBTU-24-200610 The operating system must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts have been made. (Automated) | the benchmark gives no command |
| 1.52 | UBTU-24-300001 The operating system must be configured so that the Advance Package Tool (APT) prevents the installation of patches, service packs, device drivers, or operating system components without verification they have been digitally signed using a certificate that is recognized and approved by the organization. (Automated) | the benchmark gives no command |
| 1.61 | UBTU-24-300014 The operating system must prevent the use of dictionary words for passwords. (Automated) | the benchmark gives no command |
| 1.62 | UBTU-24-300016 The operating system must be configured so that when passwords are changed or new passwords are established, pwquality must be used. (Automated) | the benchmark gives no command |
| 1.63 | UBTU-24-300017 The operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Automated) | the benchmark gives no command |
| 1.64 | UBTU-24-300021 The operating system must require users to reauthenticate for privilege escalation or when changing roles. (Automated) | the benchmark gives no command |
| 1.67 | UBTU-24-300024 Ubuntu 24.04 LTS must display the date and time of the last successful account logon upon logon. (Automated) | the benchmark gives no command |
| 1.71 | UBTU-24-300028 The operating system must not allow accounts configured in Pluggable Authentication Modules (PAM) with blank or null passwords. (Automated) | the benchmark gives no command |
| 1.73 | UBTU-24-300030 The operating system default filesystem permissions must be defined in such a way that all authenticated users can read and modify only their own files. (Automated) | the benchmark gives no command |
| 1.77 | UBTU-24-400000 The operating system must uniquely identify interactive users. (Automated) | the benchmark gives no command |
| 1.78 | UBTU-24-400020 Ubuntu 24.04 LTS must implement smart card logins for multifactor authentication for local and network access to privileged and nonprivileged accounts. (Automated) | the benchmark gives no command |
| 1.79 | UBTU-24-400030 The operating system must implement smart card logins for multifactor authentication for local and network access to privileged and nonprivileged accounts over SSH. (Automated) | the benchmark gives no command |
| 1.80 | UBTU-24-400060 The operating system must electronically verify personal identity verification (PIV) credentials. (Automated) | the benchmark gives no command |
| 1.82 | UBTU-24-400220 The operating system must store only encrypted representations of passwords. (Automated) | the benchmark gives no command |
| 1.83 | UBTU-24-400260 The operating system must enforce password complexity by requiring at least one uppercase character be used. (Automated) | the benchmark gives no command |
| 1.84 | UBTU-24-400270 The operating system must enforce password complexity by requiring at least one lowercase character be used. (Automated) | the benchmark gives no command |
| 1.85 | UBTU-24-400280 The operating system must enforce password complexity by requiring that at least one numeric character be used. (Automated) | the benchmark gives no command |
| 1.86 | UBTU-24-400290 The operating system must require the change of at least eight characters when passwords are changed. (Automated) | the benchmark gives no command |
| 1.87 | UBTU-24-400300 The operating system must enforce 24 hours/one day as the minimum password lifetime. Passwords for new users must have a 24 hours/one day minimum password lifetime restriction. (Automated) | the benchmark gives no command |
| 1.88 | UBTU-24-400310 The operating system must enforce a 60-day maximum password lifetime restriction. Passwords for new users must have a 60-day maximum password lifetime restriction. (Automated) | the benchmark gives no command |
| 1.89 | UBTU-24-400320 The operating system must enforce a minimum 15-character password length. (Automated) | the benchmark gives no command |
| 1.90 | UBTU-24-400330 The operating system must enforce password complexity by requiring that at least one special character be used. (Automated) | the benchmark gives no command |
| 1.91 | UBTU-24-400340 The operating system must be configured such that Pluggable Authentication Module (PAM) prohibits the use of cached authentications after one day. (Automated) | the benchmark gives no command |
| 1.93 | UBTU-24-400370 The operating system must map the authenticated identity to the user or group account for PKI-based authentication. (Manual) | the benchmark gives no command |
| 1.94 | UBTU-24-400375 The operating system, for PKI-based authentication, Privileged Access Management (PAM) must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Automated) | the benchmark gives no command |
| 1.95 | UBTU-24-400380 The operating system for PKI-based authentication, must implement a local cache of revocation data in case of the inability to access revocation information via the network. (Automated) | the benchmark gives no command |
| 1.96 | UBTU-24-400400 The operating system must encrypt all stored passwords with a FIPS 140-3-approved cryptographic hashing algorithm. (Automated) | the benchmark gives no command |
| 1.104 | UBTU-24-600090 The operating system must implement cryptographic mechanisms to prevent unauthorized disclosure and modification of all information that requires protection at rest. (Manual) | the benchmark gives no command |
| 1.114 | UBTU-24-700020 The operating system must generate system journal entries without revealing information that could be exploited by adversaries. (Automated) | the benchmark gives no command |
| 1.118 | UBTU-24-700060 The operating system must configure the directories used by the system journal to be group-owned by "systemd-journal". (Automated) | the benchmark gives no command |
| 1.119 | UBTU-24-700070 The operating system must configure the files used by the system journal to be group-owned by "systemd-journal". (Automated) | the benchmark gives no command |
| 1.120 | UBTU-24-700080 The operating system must configure the directories used by the system journal to be owned by "root". (Automated) | the benchmark gives no command |
| 1.121 | UBTU-24-700090 The operating system must configure the files used by the system journal to be owned by "root". (Automated) | the benchmark gives no command |
| 1.128 | UBTU-24-700300 The operating system must implement nonexecutable data to protect its memory from unauthorized code execution. (Manual) | the benchmark gives no command |
| 1.130 | UBTU-24-700320 The operating system must be configured so that the Advance Package Tool (APT) removes all software components after updated versions have been installed. (Automated) | the benchmark gives no command |
| 1.131 | UBTU-24-700400 Ubuntu 24.04 LTS must be a vendor-supported release. (Manual) | the benchmark gives no command |
| 1.174 | UBTU-24-900950 The operating system must have a crontab script running weekly to offload audit events of standalone systems. (Manual) | the benchmark gives no command |
| 1.175 | UBTU-24-900960 The operating system must immediately notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Manual) | the benchmark gives no command |
| 1.188 | UBTU-24-909000 (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
