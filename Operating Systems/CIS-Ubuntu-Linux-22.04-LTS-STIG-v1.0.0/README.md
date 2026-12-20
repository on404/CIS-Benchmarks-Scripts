# CIS Ubuntu Linux 22.04 LTS STIG Benchmark v1.0.0

Working files for the CIS Ubuntu Linux 22.04 LTS STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Ubuntu_Linux_22.04_LTS_STIG_Benchmark_v1.0.0.xlsx` | All 179 recommendations with their audit and remediation details |
| `CIS_Ubuntu_Linux_22.04_LTS_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_ubuntu_linux_22_04_lts_stig_v1.sh` | Shell script: 3 ready to run, 8 to review first |
| `cat2_ubuntu_linux_22_04_lts_stig_v1.sh` | Shell script: 39 ready to run, 79 to review first |
| `cat3_ubuntu_linux_22_04_lts_stig_v1.sh` | Shell script: 4 ready to run, 6 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 14 |
| CAT II | 148 |
| CAT III | 17 |

## Requirements

- Ubuntu Linux 22.04 LTS STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_ubuntu_linux_22_04_lts_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_ubuntu_linux_22_04_lts_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_ubuntu_linux_22_04_lts_stig_v1.sh --apply --only ID # run one setting, also a review one
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

**Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (93)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | UBTU-22-212010 The operating system, when booted, must require authentication upon booting into single-user and maintenance modes. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.3 | UBTU-22-212015 The operating system must initiate session audits at system startup. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.4 | UBTU-22-213010 The operating system must restrict access to the kernel message buffer. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.14 | UBTU-22-215030 The operating system must not have the "rsh-server" package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.15 | UBTU-22-215035 The operating system must not have the "telnet" package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.24 | UBTU-22-232035 The operating system must configure audit tools with a mode of "755" or less permissive. (Automated) | it has a placeholder to fill in |
| 1.27 | UBTU-22-232050 The operating system must have system commands owned by "root" or a system account. (Automated) | it has a placeholder to fill in |
| 1.28 | UBTU-22-232055 The operating system must have system commands group-owned by "root" or a system account. (Automated) | it has a placeholder to fill in |
| 1.32 | UBTU-22-232075 The operating system library files must be group-owned by "root". (Automated) | it has a placeholder to fill in |
| 1.39 | UBTU-22-232110 The operating system must configure audit tools to be owned by "root". (Automated) | it has a placeholder to fill in |
| 1.45 | UBTU-22-232145 The operating system must set a sticky bit on all public directories to prevent unauthorized and unintended information transferred via shared system resources. (Automated) | it has a placeholder to fill in |
| 1.47 | UBTU-22-251015 The operating system must enable and run the Uncomplicated Firewall (ufw). (Automated) | a firewall change can cut off remote access |
| 1.48 | UBTU-22-251020 The operating system must have an application firewall enabled. (Automated) | a firewall change can cut off remote access |
| 1.49 | UBTU-22-251025 The operating system must configure the Uncomplicated Firewall (ufw) to rate-limit impacted network interfaces. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 1.50 | UBTU-22-251030 The operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 1.51 | UBTU-22-252010 The operating system must, for networked systems, compare internal information system clocks at least every 24 hours with a server synchronized to one of the redundant United States Naval Observatory (USNO) time servers, or a time server designated for the appropriate DOD network (NIPRNet/SIPRNet), and/or the Global Positioning System (GPS). (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.52 | UBTU-22-252015 The operating system must synchronize internal information system clocks to the authoritative time source when the time difference is greater than one second. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.54 | UBTU-22-253010 The operating system must be configured to use TCP syncookies. (Automated) | it also needs file content or a setting that is not a command |
| 1.57 | UBTU-22-255020 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting any local or remote connection to the system. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.58 | UBTU-22-255025 The operating system must not allow unattended or automatic login via SSH. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.59 | UBTU-22-255030 The operating system must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.60 | UBTU-22-255035 The operating system must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.61 | UBTU-22-255040 The operating system must be configured so that remote X connections are disabled, unless to fulfill documented and validated mission requirements. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.62 | UBTU-22-255045 The operating system SSH daemon must prevent remote hosts from connecting to the proxy display. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.63 | UBTU-22-255050 The operating system must configure the SSH daemon to use FIPS 140-3-approved ciphers to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.64 | UBTU-22-255055 The operating system must configure the SSH daemon to use Message Authentication Codes (MACs) employing FIPS 140-3-approved cryptographic hashes to prevent the unauthorized disclosure of information and/or detect changes to information during transmission. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.65 | UBTU-22-255060 The operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.66 | UBTU-22-255065 The operating system must use strong authenticators in establishing nonlocal maintenance and diagnostic sessions. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.67 | UBTU-22-271010 The operating system must enable the graphical user logon banner to display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.68 | UBTU-22-271015 The operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting local access to the system via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.71 | UBTU-22-271030 The operating system must disable the x86 Ctrl-Alt-Delete key sequence if a graphical user interface is installed. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.72 | UBTU-22-291010 The operating system must disable automatic mounting of Universal Serial Bus (USB) mass storage driver. (Automated) | USB drives stop working |
| 1.73 | UBTU-22-291015 The operating system must disable all wireless network adapters. (Automated) | it has a placeholder to fill in; it turns off Wi-Fi |
| 1.74 | UBTU-22-411010 The operating system must prevent direct login into the root account. (Automated) | a mistake can block sign-in or start-up |
| 1.79 | UBTU-22-411040 The operating system must automatically expire temporary accounts within 72 hours. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.89 | UBTU-22-432015 The operating system must ensure only users who need access to security functions are part of sudo group. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.100 | UBTU-22-611065 The operating system must not have accounts configured with blank or null passwords. (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.112 | UBTU-22-651015 The operating system must configure AIDE to perform file integrity checking on the file system. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 1.114 | UBTU-22-651025 The operating system must be configured so that the script that runs each 30 days or less to check file integrity is the default. (Manual) | CIS marks it as Manual |
| 1.115 | UBTU-22-651030 The operating system must use cryptographic mechanisms to protect the integrity of audit tools. (Automated) | part of it is file content or output, not a command; a file has to be edited |
| 1.118 | UBTU-22-652015 The operating system must monitor remote access methods. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.120 | UBTU-22-653015 The operating system must produce audit records and reports containing information to establish when, where, what type, the source, and the outcome for all DOD-defined auditable events and actions in near real time. (Automated) | part of it is file content or output, not a command |
| 1.121 | UBTU-22-653020 The operating system audit event multiplexor must be configured to offload audit logs onto a different system from the system being audited. (Automated) | it has a placeholder to fill in |
| 1.122 | UBTU-22-653025 The operating system must alert the information system security officer (ISSO) and system administrator (SA) in the event of an audit processing failure. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.123 | UBTU-22-653030 The operating system must shut down by default upon audit failure. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.125 | UBTU-22-653040 The operating system must immediately notify the system administrator (SA) and information system security officer (ISSO) when the audit record storage volume reaches 25 percent remaining of the allocated capacity. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.128 | UBTU-22-653055 The operating system must permit only authorized groups ownership of the audit log files. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.133 | UBTU-22-654010 The operating system must generate audit records for successful/unsuccessful uses of the apparmor_parser command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.134 | UBTU-22-654015 The operating system must generate audit records for successful/unsuccessful uses of the chacl command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.135 | UBTU-22-654020 The operating system must generate audit records for successful/unsuccessful uses of the chage command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.136 | UBTU-22-654025 The operating system must generate audit records for successful/unsuccessful uses of the chcon command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.137 | UBTU-22-654030 The operating system must generate audit records for successful/unsuccessful uses of the chfn command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.138 | UBTU-22-654035 The operating system must generate audit records for successful/unsuccessful uses of the chsh command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.139 | UBTU-22-654040 The operating system must generate audit records for successful/unsuccessful uses of the crontab command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.140 | UBTU-22-654045 The operating system must generate audit records for successful/unsuccessful attempts to use the fdisk command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.141 | UBTU-22-654050 The operating system must generate audit records for successful/unsuccessful uses of the gpasswd command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.142 | UBTU-22-654055 The operating system must generate audit records for successful/unsuccessful attempts to use the kmod command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.143 | UBTU-22-654060 The operating system must generate audit records for successful/unsuccessful attempts to use modprobe command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.144 | UBTU-22-654065 The operating system must generate audit records for successful/unsuccessful uses of the mount command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.145 | UBTU-22-654070 The operating system must generate audit records for successful/unsuccessful uses of the newgrp command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.146 | UBTU-22-654075 The operating system must generate audit records for successful/unsuccessful uses of the pam_timestamp_check command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.147 | UBTU-22-654080 The operating system must generate audit records for successful/unsuccessful uses of the passwd command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.148 | UBTU-22-654085 The operating system must generate audit records for successful/unsuccessful uses of the setfacl command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.149 | UBTU-22-654090 The operating system must generate audit records for successful/unsuccessful uses of the ssh-agent command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.150 | UBTU-22-654095 The operating system must generate audit records for successful/unsuccessful uses of the ssh-keysign command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.151 | UBTU-22-654100 The operating system must generate audit records for successful/unsuccessful uses of the su command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.152 | UBTU-22-654105 The operating system LTS must generate audit records for successful/unsuccessful uses of the sudo command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.153 | UBTU-22-654110 The operating system must generate audit records for successful/unsuccessful uses of the sudoedit command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.154 | UBTU-22-654115 The operating system must generate audit records for successful/unsuccessful uses of the umount command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.155 | UBTU-22-654120 The operating system must generate audit records for successful/unsuccessful uses of the unix_update command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.156 | UBTU-22-654125 The operating system must generate audit records for successful/unsuccessful uses of the usermod command. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.157 | UBTU-22-654130 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.158 | UBTU-22-654135 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.159 | UBTU-22-654140 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.160 | UBTU-22-654145 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.161 | UBTU-22-654150 The operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.162 | UBTU-22-654155 The operating system must generate audit records for successful/unsuccessful uses of the chmod, fchmod, and fchmodat system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.163 | UBTU-22-654160 The operating system must generate audit records for successful/unsuccessful uses of the chown, fchown, fchownat, and lchown system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.164 | UBTU-22-654165 The operating system must generate audit records for successful/unsuccessful uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.165 | UBTU-22-654170 The operating system must generate audit records for successful/unsuccessful uses of the delete_module system call. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.166 | UBTU-22-654175 The operating system must generate audit records for successful/unsuccessful uses of the init_module and finit_module system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.167 | UBTU-22-654180 The operating system must generate audit records for any use of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.168 | UBTU-22-654185 The operating system must generate audit records for any successful/unsuccessful use of unlink, unlinkat, rename, renameat, and rmdir system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.169 | UBTU-22-654190 The operating system must generate audit records for all events that affect the systemd journal files. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.170 | UBTU-22-654195 The operating system must generate audit records for the /var/log/btmp file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.171 | UBTU-22-654200 The operating system must generate audit records for the /var/log/wtmp file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.172 | UBTU-22-654205 The operating system must generate audit records for the /var/run/utmp file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.173 | UBTU-22-654210 The operating system must generate audit records for the use and modification of faillog file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.174 | UBTU-22-654215 The operating system must generate audit records for the use and modification of the lastlog file. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.175 | UBTU-22-654220 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers file occur. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.176 | UBTU-22-654225 The operating system must generate audit records when successful/unsuccessful attempts to modify the /etc/sudoers.d directory occur. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.177 | UBTU-22-654230 The operating system must prevent all software from executing at higher privilege levels than users executing the software and the audit system must be configured to audit the execution of privileged functions. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.178 | UBTU-22-654235 The operating system must generate audit records for privileged activities, nonlocal maintenance, diagnostic sessions and other system-level access. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |

## Not in the scripts (40)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.7 | UBTU-22-213025 The operating system must implement nonexecutable data to protect its memory from unauthorized code execution. (Manual) | the benchmark gives no command |
| 1.8 | UBTU-22-214010 The operating system must be configured so that the Advance Package Tool (APT) prevents the installation of patches, service packs, device drivers, or operating system components without verification they have been digitally signed using a certificate that is recognized and approved by the organization. (Automated) | the benchmark gives no command |
| 1.9 | UBTU-22-214015 The operating system must be configured so that the Advance Package Tool (APT) removes all software components after updated versions have been installed. (Automated) | the benchmark gives no command |
| 1.16 | UBTU-22-231010 The operating system must implement cryptographic mechanisms to prevent unauthorized disclosure and modification of all information that requires protection at rest. (Manual) | the benchmark gives no command |
| 1.22 | UBTU-22-232027 The operating system must generate system journal entries without revealing information that could be exploited by adversaries. (Automated) | the benchmark gives no command |
| 1.33 | UBTU-22-232080 The operating system must configure the directories used by the system journal to be owned by "root". (Automated) | the benchmark gives no command |
| 1.34 | UBTU-22-232085 The operating system must configure the directories used by the system journal to be group-owned by "systemd-journal". (Automated) | the benchmark gives no command |
| 1.35 | UBTU-22-232090 The operating system must configure the files used by the system journal to be owned by "root". (Automated) | the benchmark gives no command |
| 1.36 | UBTU-22-232095 The operating system must configure the files used by the system journal to be group-owned by "systemd-journal". (Automated) | the benchmark gives no command |
| 1.69 | UBTU-22-271020 The operating system must retain a user's session lock until that user reestablishes access using established identification and authentication procedures. (Automated) | the benchmark gives no command |
| 1.70 | UBTU-22-271025 The operating system must initiate a graphical session lock after 15 minutes of inactivity. (Automated) | the benchmark gives no command |
| 1.75 | UBTU-22-411015 The operating system must uniquely identify interactive users. (Automated) | the benchmark gives no command |
| 1.76 | UBTU-22-411025 The operating system must enforce 24 hours/one day as the minimum password lifetime. Passwords for new users must have a 24 hours/one day minimum password lifetime restriction. (Automated) | the benchmark gives no command |
| 1.77 | UBTU-22-411030 The operating system must enforce a 60-day maximum password lifetime restriction. Passwords for new users must have a 60-day maximum password lifetime restriction. (Automated) | the benchmark gives no command |
| 1.80 | UBTU-22-411045 The operating system must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts have been made. (Automated) | the benchmark gives no command |
| 1.81 | UBTU-22-412010 The operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Automated) | the benchmark gives no command |
| 1.82 | UBTU-22-412020 The operating system must limit the number of concurrent sessions to ten for all accounts and/or account types. (Automated) | the benchmark gives no command |
| 1.85 | UBTU-22-412035 The operating system default filesystem permissions must be defined in such a way that all authenticated users can read and modify only their own files. (Automated) | the benchmark gives no command |
| 1.88 | UBTU-22-432010 The operating system must require users to reauthenticate for privilege escalation or when changing roles. (Automated) | the benchmark gives no command |
| 1.90 | UBTU-22-611010 The operating system must enforce password complexity by requiring at least one uppercase character be used. (Automated) | the benchmark gives no command |
| 1.91 | UBTU-22-611015 The operating system must enforce password complexity by requiring at least one lowercase character be used. (Automated) | the benchmark gives no command |
| 1.92 | UBTU-22-611020 The operating system must enforce password complexity by requiring that at least one numeric character be used. (Automated) | the benchmark gives no command |
| 1.93 | UBTU-22-611025 The operating system must enforce password complexity by requiring that at least one special character be used. (Automated) | the benchmark gives no command |
| 1.94 | UBTU-22-611030 The operating system must prevent the use of dictionary words for passwords. (Automated) | the benchmark gives no command |
| 1.95 | UBTU-22-611035 The operating system must enforce a minimum 15-character password length. (Automated) | the benchmark gives no command |
| 1.96 | UBTU-22-611040 The operating system must require the change of at least eight characters when passwords are changed. (Automated) | the benchmark gives no command |
| 1.97 | UBTU-22-611045 The operating system must be configured so that when passwords are changed or new passwords are established, pwquality must be used. (Automated) | the benchmark gives no command |
| 1.98 | UBTU-22-611055 The operating system must store only encrypted representations of passwords. (Automated) | the benchmark gives no command |
| 1.99 | UBTU-22-611060 The operating system must not allow accounts configured with blank or null passwords. (Automated) | the benchmark gives no command |
| 1.101 | UBTU-22-611070 The operating system must encrypt all stored passwords with a FIPS 140-3-approved cryptographic hashing algorithm. (Automated) | the benchmark gives no command |
| 1.104 | UBTU-22-612020 The operating system must implement smart card logins for multifactor authentication for local and network access to privileged and nonprivileged accounts. (Automated) | the benchmark gives no command |
| 1.105 | UBTU-22-612025 The operating system must electronically verify personal identity verification (PIV) credentials. (Automated) | the benchmark gives no command |
| 1.106 | UBTU-22-612030 The operating system, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Automated) | the benchmark gives no command |
| 1.107 | UBTU-22-612035 The operating system for PKI-based authentication, must implement a local cache of revocation data in case of the inability to access revocation information via the network. (Automated) | the benchmark gives no command |
| 1.108 | UBTU-22-612040 The operating system must map the authenticated identity to the user or group account for PKI-based authentication. (Automated) | the benchmark gives no command |
| 1.110 | UBTU-22-631015 The operating system must be configured such that Pluggable Authentication Module (PAM) prohibits the use of cached authentications after one day. (Automated) | the benchmark gives no command |
| 1.113 | UBTU-22-651020 The operating system must notify designated personnel if baseline configurations are changed in an unauthorized manner. The file integrity tool must notify the system administrator when changes to the baseline configuration or anomalies in the operation of any security functions are discovered. (Automated) | the benchmark gives no command |
| 1.116 | UBTU-22-651035 The operating system must have a crontab script running weekly to offload audit events of standalone systems. (Manual) | the benchmark gives no command |
| 1.124 | UBTU-22-653035 The operating system must allocate audit record storage capacity to store at least one weeks' worth of audit records, when audit records are not immediately sent to a central audit record storage facility. (Manual) | the benchmark gives no command |
| 1.179 | UBTU-22-671010 The operating system must implement NIST FIPS-validated cryptography to protect classified information and for the following: To provision digital signatures, to generate cryptographic hashes, and to protect unclassified information requiring confidentiality and cryptographic protection in accordance with applicable federal laws, Executive Orders, directives, policies, regulations, and standards. (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
