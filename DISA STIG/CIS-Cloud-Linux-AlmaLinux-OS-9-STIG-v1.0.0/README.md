# CIS Cloud Linux AlmaLinux OS 9 STIG Benchmark v1.0.0

Working files for the CIS Cloud Linux AlmaLinux OS 9 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Cloud_Linux_AlmaLinux_OS_9_STIG_Benchmark_v1.0.0.xlsx` | All 439 recommendations with their audit and remediation details |
| `CIS_Cloud_Linux_AlmaLinux_OS_9_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_cloud_linux_almalinux_os_9_stig_v1.sh` | Shell script: 0 ready to run, 19 to review first |
| `cat2_cloud_linux_almalinux_os_9_stig_v1.sh` | Shell script: 0 ready to run, 282 to review first |
| `cat3_cloud_linux_almalinux_os_9_stig_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 33 |
| CAT II | 402 |
| CAT III | 4 |

## Requirements

- Cloud Linux AlmaLinux OS 9 STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_cloud_linux_almalinux_os_9_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_cloud_linux_almalinux_os_9_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_cloud_linux_almalinux_os_9_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_cloud_linux_almalinux_os_9_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_cloud_linux_almalinux_os_9_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (302)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | ALMA-09-001120 AlmaLinux OS 9 must automatically lock graphical user sessions after 15 minutes of inactivity. | the benchmark does not say that it can be automated; part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited |
| 1.3 | ALMA-09-001230 AlmaLinux OS 9 must conceal, via the session lock, information previously visible on the display with a publicly viewable image. | the benchmark does not say that it can be automated |
| 1.4 | ALMA-09-001340 AlmaLinux OS 9 must prevent a user from overriding the session idle-delay setting for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.5 | ALMA-09-001450 AlmaLinux OS 9 must initiate a session lock for graphical user interfaces when the screensaver is activated. | the benchmark does not say that it can be automated |
| 1.6 | ALMA-09-001560 AlmaLinux OS 9 must prevent a user from overriding the session lock-delay setting for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.8 | ALMA-09-002000 AlmaLinux OS 9 must be able to directly initiate a session lock for all connection types using smart card when the smart card is removed. | the benchmark does not say that it can be automated; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 1.9 | ALMA-09-002110 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user smart card removal action. | the benchmark does not say that it can be automated |
| 1.10 | ALMA-09-002770 AlmaLinux OS 9 must log SSH connection attempts and failures to the server. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.12 | ALMA-09-002990 AlmaLinux OS 9 SSH client must be configured to use only encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH client connections. | the benchmark does not say that it can be automated |
| 1.13 | ALMA-09-003100 AlmaLinux OS 9 must implement DOD-approved encryption ciphers to protect the confidentiality of SSH connections. | the benchmark does not say that it can be automated; it can cut off remote access |
| 1.14 | ALMA-09-003210 AlmaLinux OS 9 SSH client must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms. | the benchmark does not say that it can be automated |
| 1.15 | ALMA-09-003320 The AlmaLinux 9 SSH server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server ... | the benchmark does not say that it can be automated |
| 1.16 | ALMA-09-003430 AlmaLinux OS 9 must implement DOD-approved systemwide cryptographic policies to protect the confidentiality of SSH server connections. | the benchmark does not say that it can be automated; it can cut off remote access |
| 1.17 | ALMA-09-003540 The AlmaLinux OS 9 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH ... | the benchmark does not say that it can be automated |
| 1.18 | ALMA-09-003650 AlmaLinux OS 9 must force a frequent session key renegotiation for SSH connections to the server. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.20 | ALMA-09-004320 AlmaLinux OS 9 must use the TuxCare FIPS packages and not the default encryption packages. | the benchmark does not say that it can be automated; it comes with an example to adapt; it removes software, so check that nothing needs it; it restarts the computer or removes data |
| 1.21 | ALMA-09-004310 AlmaLinux OS 9 must use the TuxCare ESU repository. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working |
| 1.23 | ALMA-09-004420 AlmaLinux OS 9 must enable FIPS mode. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working |
| 1.24 | ALMA-09-004750 AlmaLinux OS 9 must automatically expire temporary accounts within 72 hours. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.25 | ALMA-09-004970 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers. | the benchmark does not say that it can be automated |
| 1.26 | ALMA-09-005080 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. | the benchmark does not say that it can be automated |
| 1.27 | ALMA-09-005190 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. | the benchmark does not say that it can be automated |
| 1.28 | ALMA-09-005300 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd. | the benchmark does not say that it can be automated |
| 1.29 | ALMA-09-005410 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. | the benchmark does not say that it can be automated |
| 1.30 | ALMA-09-005960 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. | the benchmark does not say that it can be automated |
| 1.31 | ALMA-09-006070 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect the files within /etc/sudoers.d/ | the benchmark does not say that it can be automated |
| 1.33 | ALMA-09-006290 AlmaLinux OS 9 must require a boot loader password. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.34 | ALMA-09-006400 AlmaLinux OS 9 must require a unique superuser's name upon booting into single-user and maintenance modes. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.36 | ALMA-09-006620 The systemd Ctrl-Alt-Delete burst key sequence in AlmaLinux OS 9 must be disabled. | the benchmark does not say that it can be automated |
| 1.37 | ALMA-09-006950 The AlmaLinux OS 9 debug-shell systemd service must be disabled. | the benchmark does not say that it can be automated |
| 1.38 | ALMA-09-007060 AlmaLinux OS 9 must enable kernel parameters to enforce discretionary access control on hardlinks. | the benchmark does not say that it can be automated |
| 1.39 | ALMA-09-006730 The Ctrl-Alt-Delete key sequence must be disabled on AlmaLinux OS 9. | the benchmark does not say that it can be automated |
| 1.40 | ALMA-09-006840 AlmaLinux OS 9 must have the sudo package installed. | the benchmark does not say that it can be automated |
| 1.41 | ALMA-09-006845 AlmaLinux OS 9 must have the postfix package installed. | the benchmark does not say that it can be automated |
| 1.42 | ALMA-09-007170 AlmaLinux OS 9 must enable kernel parameters to enforce discretionary access control (DAC) on symlinks. | the benchmark does not say that it can be automated |
| 1.43 | ALMA-09-007280 AlmaLinux OS 9 must audit uses of the "execve" system call. | the benchmark does not say that it can be automated |
| 1.44 | ALMA-09-007500 AlmaLinux OS 9 must automatically lock an account when three unsuccessful logon attempts occur. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.45 | ALMA-09-007610 AlmaLinux OS 9 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.46 | ALMA-09-007720 AlmaLinux OS 9 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.50 | ALMA-09-008160 AlmaLinux OS 9 must maintain an account lock until the locked account is manually released by an administrator; and not automatically after a set time. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.52 | ALMA-09-008380 AlmaLinux OS 9 must configure the appropriate SELinux context on the nondefault faillock tally directory. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.53 | ALMA-09-008490 AlmaLinux OS 9 must prevent users from disabling the Standard Mandatory DOD Notice and Consent Banner for graphical user interfaces. | the benchmark does not say that it can be automated |
| 1.54 | ALMA-09-008600 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. | the benchmark does not say that it can be automated |
| 1.55 | ALMA-09-008710 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a command line user logon. | the benchmark does not say that it can be automated |
| 1.57 | ALMA-09-009260 AlmaLinux OS 9 must have the s-nail package installed. | the benchmark does not say that it can be automated |
| 1.58 | ALMA-09-009370 AlmaLinux OS 9 SSH daemon must not allow Generic Security Service Application Program Interface (GSSAPI) authentication. | the benchmark does not say that it can be automated; it has alternatives or conditions |
| 1.59 | ALMA-09-009480 AlmaLinux OS 9 SSH daemon must not allow Kerberos authentication. | the benchmark does not say that it can be automated; it has alternatives or conditions |
| 1.61 | ALMA-09-009700 AlmaLinux OS 9 must ensure cryptographic verification of vendor software packages. | the benchmark does not say that it can be automated |
| 1.64 | ALMA-09-010030 AlmaLinux OS 9 must have GPG signature verification enabled for all software repositories. | the benchmark does not say that it can be automated |
| 1.65 | ALMA-09-010140 AlmaLinux OS 9 must prevent the loading of a new kernel for later execution. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.66 | ALMA-09-010250 AlmaLinux OS 9 system commands must be group-owned by root or a system account. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.67 | ALMA-09-010360 AlmaLinux OS 9 system commands must be owned by root. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.68 | ALMA-09-010470 AlmaLinux OS 9 system commands must have mode 755 or less permissive. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.69 | ALMA-09-010580 AlmaLinux OS 9 library directories must be group-owned by root or a system account. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.70 | ALMA-09-010690 AlmaLinux OS 9 library directories must be owned by root. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.71 | ALMA-09-010800 AlmaLinux OS 9 library directories must have mode 755 or less permissive. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.72 | ALMA-09-010910 AlmaLinux OS 9 library files must be group-owned by root or a system account. | the benchmark does not say that it can be automated |
| 1.73 | ALMA-09-011020 AlmaLinux OS 9 library files must be owned by root. | the benchmark does not say that it can be automated |
| 1.74 | ALMA-09-011130 AlmaLinux OS 9 library files must have mode 755 or less permissive. | the benchmark does not say that it can be automated |
| 1.76 | ALMA-09-011350 AlmaLinux OS 9 must disable acquiring, saving, and processing core dumps. | the benchmark does not say that it can be automated |
| 1.79 | ALMA-09-011680 AlmaLinux OS 9 must disable the kernel.core_pattern. | the benchmark does not say that it can be automated |
| 1.80 | ALMA-09-011790 AlmaLinux OS 9 cron configuration files directory must be group-owned by root. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.81 | ALMA-09-011900 AlmaLinux OS 9 cron configuration files directory must be owned by root. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.83 | ALMA-09-012120 AlmaLinux OS 9 /etc/crontab file must have mode 0600. | the benchmark does not say that it can be automated |
| 1.84 | ALMA-09-012230 AlmaLinux OS 9 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot. | the benchmark does not say that it can be automated |
| 1.85 | ALMA-09-012340 AlmaLinux OS 9 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.86 | ALMA-09-012450 All AlmaLinux OS 9 local files and directories must have a valid group owner. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.87 | ALMA-09-012560 All AlmaLinux OS 9 local files and directories must have a valid owner. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.88 | ALMA-09-012670 AlmaLinux OS 9 /etc/group- file must be group owned by root. | the benchmark does not say that it can be automated |
| 1.89 | ALMA-09-012780 AlmaLinux OS 9 /etc/group- file must be owned by root. | the benchmark does not say that it can be automated |
| 1.90 | ALMA-09-012890 AlmaLinux OS 9 /etc/group- file must have mode 0644 or less permissive to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.91 | ALMA-09-013000 AlmaLinux OS 9 /etc/group file must be group owned by root. | the benchmark does not say that it can be automated |
| 1.92 | ALMA-09-013110 AlmaLinux OS 9 /etc/group file must be owned by root. | the benchmark does not say that it can be automated |
| 1.93 | ALMA-09-013220 AlmaLinux OS 9 /etc/group file must have mode 0644 or less permissive to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.94 | ALMA-09-013330 The /boot/grub2/grub.cfg file must be group-owned by root. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.95 | ALMA-09-013440 The /boot/grub2/grub.cfg file must be owned by root. | the benchmark does not say that it can be automated |
| 1.96 | ALMA-09-013550 AlmaLinux OS 9 must disable the ability of systemd to spawn an interactive boot process. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.97 | ALMA-09-013660 AlmaLinux OS 9 /etc/gshadow- file must be group-owned by root. | the benchmark does not say that it can be automated |
| 1.98 | ALMA-09-013770 AlmaLinux OS 9 /etc/gshadow- file must be owned by root. | the benchmark does not say that it can be automated |
| 1.99 | ALMA-09-013880 AlmaLinux OS 9 /etc/gshadow- file must have mode 0000 or less permissive to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.100 | ALMA-09-013990 AlmaLinux OS 9 /etc/gshadow file must be group-owned by root. | the benchmark does not say that it can be automated |
| 1.101 | ALMA-09-014100 AlmaLinux OS 9 /etc/gshadow file must be owned by root. | the benchmark does not say that it can be automated |
| 1.102 | ALMA-09-014210 AlmaLinux OS 9 /etc/gshadow file must have mode 0000 or less permissive to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.103 | ALMA-09-014320 The graphical display manager must not be the default target on AlmaLinux OS 9 unless approved. | the benchmark does not say that it can be automated; it turns off the graphical desktop |
| 1.104 | ALMA-09-014430 AlmaLinux OS 9 must disable the user list at logon for graphical user interfaces. | the benchmark does not say that it can be automated |
| 1.106 | ALMA-09-014650 All AlmaLinux OS 9 local interactive user home directories defined in the /etc/passwd file must exist. | the benchmark does not say that it can be automated; it uses an example user name |
| 1.107 | ALMA-09-014760 All AlmaLinux OS 9 local interactive user home directories must be group-owned by the home directory owner's primary group. | the benchmark does not say that it can be automated; it uses an example user name |
| 1.112 | ALMA-09-015310 All AlmaLinux OS 9 local interactive user home directories must have mode 0750 or less permissive. | the benchmark does not say that it can be automated; it uses an example user name; it comes with an example to adapt |
| 1.116 | ALMA-09-015860 AlmaLinux OS 9 must not have accounts configured with blank or null passwords. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.117 | ALMA-09-015970 AlmaLinux OS 9 /etc/passwd- file must be group-owned by root. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.118 | ALMA-09-016080 AlmaLinux OS 9 /etc/passwd- file must be owned by root. | the benchmark does not say that it can be automated |
| 1.119 | ALMA-09-016190 AlmaLinux OS 9 /etc/passwd- file must have mode 0644 or less permissive to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.120 | ALMA-09-016300 AlmaLinux OS 9 /etc/passwd file must be group-owned by root. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.121 | ALMA-09-016410 AlmaLinux OS 9 /etc/passwd file must be owned by root. | the benchmark does not say that it can be automated |
| 1.122 | ALMA-09-016520 AlmaLinux OS 9 /etc/passwd file must have mode 0644 or less permissive to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.123 | ALMA-09-016630 AlmaLinux OS 9 /etc/shadow- file must be group-owned by root. | the benchmark does not say that it can be automated |
| 1.124 | ALMA-09-016740 AlmaLinux OS 9 /etc/shadow- file must be owned by root. | the benchmark does not say that it can be automated |
| 1.125 | ALMA-09-016850 AlmaLinux OS 9 /etc/shadow- file must have mode 0000 or less permissive to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.126 | ALMA-09-016960 AlmaLinux OS 9 /etc/shadow file must be group-owned by root. | the benchmark does not say that it can be automated |
| 1.127 | ALMA-09-017070 AlmaLinux OS 9 /etc/shadow file must be owned by root. | the benchmark does not say that it can be automated |
| 1.128 | ALMA-09-017180 AlmaLinux OS 9 /etc/shadow file must have mode 0000 to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.135 | ALMA-09-017950 AlmaLinux OS 9 must not have unauthorized accounts. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data |
| 1.140 | ALMA-09-018500 AlmaLinux OS 9 must not accept router advertisements on all IPv6 interfaces. | the benchmark does not say that it can be automated |
| 1.141 | ALMA-09-018610 AlmaLinux OS 9 must ignore Internet Control Message Protocol (ICMP) redirect messages. | the benchmark does not say that it can be automated |
| 1.142 | ALMA-09-018720 The firewalld service on AlmaLinux OS 9 must be active. | the benchmark does not say that it can be automated; a firewall change can cut off remote access |
| 1.143 | ALMA-09-018830 AlmaLinux OS 9 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems. | the benchmark does not say that it can be automated; it comes with an example to adapt; a firewall change can cut off remote access |
| 1.144 | ALMA-09-018940 AlmaLinux OS 9 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs. | the benchmark does not say that it can be automated |
| 1.145 | ALMA-09-019050 AlmaLinux OS 9 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. | the benchmark does not say that it can be automated |
| 1.146 | ALMA-09-019160 AlmaLinux OS 9 must not enable IP packet forwarding unless the system is a router. | the benchmark does not say that it can be automated |
| 1.148 | ALMA-09-019380 AlmaLinux OS 9 must log packets with impossible addresses. | the benchmark does not say that it can be automated |
| 1.149 | ALMA-09-019490 AlmaLinux OS 9 must be configured to prevent unrestricted mail relaying. | the benchmark does not say that it can be automated |
| 1.150 | ALMA-09-019600 AlmaLinux OS 9 must have the nss-tools package installed. | the benchmark does not say that it can be automated |
| 1.151 | ALMA-09-019710 AlmaLinux OS 9 network interfaces must not be in promiscuous mode. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.152 | ALMA-09-019820 AlmaLinux OS 9 must use reverse path filtering on all IP interfaces. | the benchmark does not say that it can be automated |
| 1.153 | ALMA-09-019930 AlmaLinux OS 9 must not send Internet Control Message Protocol (ICMP) redirects. | the benchmark does not say that it can be automated |
| 1.154 | ALMA-09-020040 There must be no .shosts files on AlmaLinux OS 9. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.155 | ALMA-09-020150 There must be no shosts.equiv files on AlmaLinux OS 9. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.156 | ALMA-09-020260 Alma Linux OS 9 must not accept IPv4 source-routed packets by default. | the benchmark does not say that it can be automated |
| 1.157 | ALMA-09-020370 AlmaLinux OS 9 SSH daemon must not allow compression or must only allow compression after successful authentication. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.158 | ALMA-09-020480 The AlmaLinux OS 9 SSH server configuration file must be group-owned by root. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.159 | ALMA-09-020590 The AlmaLinux OS 9 SSH server configuration file must be owned by root. | the benchmark does not say that it can be automated |
| 1.160 | ALMA-09-020700 AlmaLinux OS 9 SSH server configuration files must have mode 0600 or less permissive. | the benchmark does not say that it can be automated |
| 1.161 | ALMA-09-020810 AlmaLinux OS 9 must not allow a noncertificate trusted host SSH logon to the system. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.162 | ALMA-09-020920 AlmaLinux OS 9 SSH private host key files must have mode 0640 or less permissive. | the benchmark does not say that it can be automated |
| 1.163 | ALMA-09-021030 AlmaLinux OS 9 SSH public host key files must have mode 0644 or less permissive. | the benchmark does not say that it can be automated |
| 1.164 | ALMA-09-021140 AlmaLinux OS 9 SSH daemon must not allow known hosts authentication. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.165 | ALMA-09-021250 AlmaLinux OS 9 SSH daemon must display the date and time of the last successful account logon upon an SSH logon. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.166 | ALMA-09-021360 AlmaLinux OS 9 SSH daemon must not allow rhosts authentication. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.167 | ALMA-09-021470 AlmaLinux OS 9 SSH daemon must disable remote X connections for interactive users. | the benchmark does not say that it can be automated; it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need; a mistake can block sign-in or start-up |
| 1.168 | ALMA-09-021580 AlmaLinux OS 9 SSH daemon must prevent remote hosts from connecting to the proxy display. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.169 | ALMA-09-021690 If the Trivial File Transfer Protocol (TFTP) server is required, the TFTP daemon must be configured to operate in secure mode. | the benchmark does not say that it can be automated |
| 1.170 | ALMA-09-021800 AlmaLinux OS 9 must enable hardening for the Berkeley Packet Filter (BPF) just-in-time (JIT) compiler. | the benchmark does not say that it can be automated |
| 1.171 | ALMA-09-021910 AlmaLinux OS 9 effective dconf policy must match the policy keyfiles. | the benchmark does not say that it can be automated |
| 1.172 | ALMA-09-022020 AlmaLinux OS 9 must be configured so that all system device files are correctly labeled to prevent unauthorized modification. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.173 | ALMA-09-022130 All AlmaLinux OS 9 local initialization files must have mode 0740 or less permissive. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it uses an example user name |
| 1.174 | ALMA-09-022240 AlmaLinux OS 9 must have the gnutls-utils package installed. | the benchmark does not say that it can be automated |
| 1.175 | ALMA-09-022350 The kdump service on AlmaLinux OS 9 must be disabled. | the benchmark does not say that it can be automated |
| 1.176 | ALMA-09-022460 AlmaLinux OS 9 must disable the ability of a user to restart the system from the login screen. | the benchmark does not say that it can be automated |
| 1.177 | ALMA-09-022570 AlmaLinux OS 9 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.181 | ALMA-09-023010 AlmaLinux OS 9 must disable the use of user namespaces. | the benchmark does not say that it can be automated |
| 1.185 | ALMA-09-023560 AlmaLinux OS 9 must configure a DNS processing mode set be Network Manager. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.186 | ALMA-09-023670 AlmaLinux OS 9 systems using Domain Name Servers (DNS) resolution must have at least two name servers configured. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited |
| 1.189 | ALMA-09-024000 AlmaLinux OS 9 must be configured so that the cryptographic hashes of system files match vendor values. | the benchmark does not say that it can be automated |
| 1.190 | ALMA-09-024110 AlmaLinux OS 9 must clear the page allocator to prevent use-after-free attacks. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.191 | ALMA-09-024330 AlmaLinux OS 9 security patches and updates must be installed and up to date. | the benchmark does not say that it can be automated |
| 1.192 | ALMA-09-024440 AlmaLinux OS 9 policycoreutils-python-utils package must be installed. | the benchmark does not say that it can be automated |
| 1.193 | ALMA-09-024550 AlmaLinux OS 9 must enable the hardware random number generator entropy gatherer service. | the benchmark does not say that it can be automated |
| 1.194 | ALMA-09-024660 AlmaLinux OS 9 must have the rng-tools package installed. | the benchmark does not say that it can be automated |
| 1.195 | ALMA-09-024770 The SSH daemon must perform strict mode checking of home directory configuration files. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.196 | ALMA-09-024990 AlmaLinux OS 9 system accounts must not have an interactive login shell. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.201 | ALMA-09-025650 AlmaLinux OS 9 must disable virtual system calls. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.202 | ALMA-09-025760 AlmaLinux OS 9 must use cron logging. | the benchmark does not say that it can be automated |
| 1.203 | ALMA-09-025870 AlmaLinux OS 9 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation. | the benchmark does not say that it can be automated |
| 1.225 | ALMA-09-028290 AlmaLinux OS 9 fapolicy module must be enabled. | the benchmark does not say that it can be automated; it blocks programs that are not on its list |
| 1.226 | ALMA-09-028400 AlmaLinux OS 9 fapolicy module must be installed. | the benchmark does not say that it can be automated |
| 1.229 | ALMA-09-028730 AlmaLinux OS 9 must not have the iprutils package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.230 | ALMA-09-028840 AlmaLinux OS 9 must not have the quagga package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.231 | ALMA-09-028950 AlmaLinux OS 9 must not have the sendmail package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.232 | ALMA-09-029170 AlmaLinux OS 9 must not have a Trivial File Transfer Protocol (TFTP) client package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.233 | ALMA-09-029390 AlmaLinux OS 9 must not have the cups package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.234 | ALMA-09-029500 AlmaLinux OS 9 must not have the gssproxy package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.235 | ALMA-09-029610 AlmaLinux OS 9 must disable the Asynchronous Transfer Mode (ATM) kernel module. | the benchmark does not say that it can be automated |
| 1.236 | ALMA-09-029720 AlmaLinux OS 9 must be configured to disable Bluetooth. | the benchmark does not say that it can be automated |
| 1.237 | ALMA-09-029830 AlmaLinux OS 9 must disable the Controller Area Network (CAN) kernel module. | the benchmark does not say that it can be automated |
| 1.239 | ALMA-09-030050 AlmaLinux OS 9 must disable the Stream Control Transmission Protocol (SCTP) kernel module. | the benchmark does not say that it can be automated |
| 1.241 | ALMA-09-030270 AlmaLinux OS 9 must disable the Transparent Inter Process Communication (TIPC) kernel module. | the benchmark does not say that it can be automated |
| 1.243 | ALMA-09-030490 Cameras must be disabled or covered when not in use. | the benchmark does not say that it can be automated |
| 1.244 | ALMA-09-030600 AlmaLinux OS 9 must not have the nfs-utils package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.245 | ALMA-09-030710 AlmaLinux OS 9 must not have the rsh package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.246 | ALMA-09-030820 AlmaLinux OS 9 must not install packages from the Extra Packages for Enterprise Linux (EPEL) repository. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.247 | ALMA-09-030930 AlmaLinux OS 9 must not have the tuned package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.248 | ALMA-09-031040 A graphical display manager must not be installed on AlmaLinux OS 9 unless approved. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it; it turns off the graphical desktop |
| 1.249 | ALMA-09-031150 AlmaLinux OS 9 must not have the ypserv package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.250 | ALMA-09-031260 AlmaLinux OS 9 must not have the avahi package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.251 | ALMA-09-031370 AlmaLinux OS 9 must be configured to disable USB mass storage. | the benchmark does not say that it can be automated |
| 1.252 | ALMA-09-031700 AlmaLinux OS 9 must have the firewalld package installed. | the benchmark does not say that it can be automated |
| 1.253 | ALMA-09-031920 AlmaLinux OS 9 must require users to provide authentication for privilege escalation. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.254 | ALMA-09-032030 AlmaLinux OS 9 must require users to provide a password for privilege escalation. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.258 | ALMA-09-032910 Groups must have unique Group IDs (GIDs). | the benchmark does not say that it can be automated; it comes with an example to adapt |
| 1.259 | ALMA-09-033020 Duplicate User IDs (UIDs) must not exist for interactive users. | the benchmark does not say that it can be automated; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 1.261 | ALMA-09-033240 AlmaLinux OS 9 SSHD must accept public key authentication. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.262 | ALMA-09-033350 AlmaLinux OS 9 must have the opensc package installed. | the benchmark does not say that it can be automated |
| 1.263 | ALMA-09-033460 The pcscd socket on AlmaLinux OS 9 must be active. | the benchmark does not say that it can be automated |
| 1.264 | ALMA-09-033570 AlmaLinux OS 9 must have the pcsc-lite package installed. | the benchmark does not say that it can be automated |
| 1.267 | ALMA-09-034010 AlmaLinux OS 9 must have the openssl-pkcs11 package installed. | the benchmark does not say that it can be automated |
| 1.268 | ALMA-09-034120 AlmaLinux OS 9 SSHD must not allow blank passwords. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.270 | ALMA-09-034780 AlmaLinux OS 9 must not permit direct logons to the root account using remote access via SSH. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.271 | ALMA-09-034890 AlmaLinux OS 9 must disable the graphical user interface automount function unless required. | the benchmark does not say that it can be automated |
| 1.272 | ALMA-09-035000 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user interface automount function. | the benchmark does not say that it can be automated |
| 1.273 | ALMA-09-035110 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user interface autorun function. | the benchmark does not say that it can be automated |
| 1.274 | ALMA-09-035210 AlmaLinux OS 9 must have the USBGuard package installed. | the benchmark does not say that it can be automated; it can block keyboards and other USB devices |
| 1.275 | ALMA-09-035220 AlmaLinux OS 9 must have the USBGuard package enabled. | the benchmark does not say that it can be automated; it can block keyboards and other USB devices |
| 1.276 | ALMA-09-035440 AlmaLinux OS 9 must block unauthorized peripherals before establishing a connection. | the benchmark does not say that it can be automated; it can block keyboards and other USB devices |
| 1.277 | ALMA-09-035550 AlmaLinux OS 9 must not have the autofs package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.278 | ALMA-09-035660 AlmaLinux OS 9 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. | the benchmark does not say that it can be automated |
| 1.296 | ALMA-09-037750 AlmaLinux OS 9 must not have any File Transfer Protocol (FTP) packages installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.297 | ALMA-09-037860 AlmaLinux OS 9 must not have any telnet packages installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.298 | ALMA-09-037970 Passwords for existing users must have a 60-day maximum password lifetime restriction in /etc/shadow. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.300 | ALMA-09-038190 Passwords for existing users must have a 24-hour minimum password lifetime restriction in /etc/shadow. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.303 | ALMA-09-038850 For PKI-based authentication, AlmaLinux OS 9 must enforce authorized access to the corresponding private key. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.304 | ALMA-09-038960 AlmaLinux OS 9 must map the authenticated identity to the user or group account for PKI-based authentication. | the benchmark does not say that it can be automated |
| 1.306 | ALMA-09-039290 AlmaLinux 9 cryptographic policy must not be overridden. | the benchmark does not say that it can be automated |
| 1.307 | ALMA-09-039510 The libreswan package must be installed. | the benchmark does not say that it can be automated |
| 1.308 | ALMA-09-039620 AlmaLinux OS 9 must have the packages required for encrypting offloaded audit logs installed. | the benchmark does not say that it can be automated |
| 1.309 | ALMA-09-039840 AlmaLinux OS 9 must have the crypto-policies package installed. | the benchmark does not say that it can be automated |
| 1.310 | ALMA-09-040060 AlmaLinux OS 9 must implement a FIPS 140-3-compliant systemwide cryptographic policy. | the benchmark does not say that it can be automated; it restarts the computer or removes data |
| 1.311 | ALMA-09-040170 AlmaLinux OS 9 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.312 | ALMA-09-040390 AlmaLinux OS 9 must enable the Pluggable Authentication Module (PAM) interface for SSHD. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.313 | ALMA-09-040500 AlmaLinux OS 9 must terminate idle user sessions. | the benchmark does not say that it can be automated |
| 1.314 | ALMA-09-040720 AlmaLinux OS 9 must disable access to network bpf system call from nonprivileged processes. | the benchmark does not say that it can be automated |
| 1.315 | ALMA-09-040830 AlmaLinux OS 9 must restrict exposed kernel pointer addresses access. | the benchmark does not say that it can be automated |
| 1.316 | ALMA-09-040940 AlmaLinux OS 9 must restrict usage of ptrace to descendant processes. | the benchmark does not say that it can be automated |
| 1.317 | ALMA-09-041050 AlmaLinux OS 9 must restrict access to the kernel message buffer. | the benchmark does not say that it can be automated |
| 1.318 | ALMA-09-041160 AlmaLinux OS 9 must prevent kernel profiling by nonprivileged users. | the benchmark does not say that it can be automated |
| 1.319 | ALMA-09-041270 AlmaLinux OS 9 must only allow the use of DOD PKI-established certificate authorities for authentication in the establishment of protected sessions to the operating system. | the benchmark does not say that it can be automated |
| 1.320 | ALMA-09-041490 AlmaLinux OS 9 systemd-journald service must be enabled. | the benchmark does not say that it can be automated |
| 1.322 | ALMA-09-041930 AlmaLinux OS 9 must use a Linux Security Module configured to enforce limits on system services. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.323 | ALMA-09-042040 AlmaLinux OS 9 must have the policycoreutils package installed. | the benchmark does not say that it can be automated |
| 1.324 | ALMA-09-042150 Any AlmaLinux OS 9 world-writable directories must be owned by root, sys, bin, or an application user. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.325 | ALMA-09-042260 A sticky bit must be set on all AlmaLinux OS 9 public directories. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.327 | ALMA-09-042480 AlmaLinux OS 9 must be configured to use TCP syncookies. | the benchmark does not say that it can be automated |
| 1.328 | ALMA-09-042700 All AlmaLinux OS 9 networked systems must have the OpenSSH client installed. | the benchmark does not say that it can be automated; it can cut off remote access |
| 1.329 | ALMA-09-042810 All AlmaLinux OS 9 networked systems must implement SSH to protect the confidentiality and integrity of transmitted and received information, including information being prepared for transmission. | the benchmark does not say that it can be automated |
| 1.330 | ALMA-09-042920 All AlmaLinux OS 9 networked systems must have the OpenSSH server installed. | the benchmark does not say that it can be automated; it can cut off remote access |
| 1.331 | ALMA-09-043030 AlmaLinux OS 9 must not allow users to override SSH environment variables. | the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 1.333 | ALMA-09-043250 AlmaLinux OS 9 wireless network adapters must be disabled. | the benchmark does not say that it can be automated; it turns off Wi-Fi |
| 1.334 | ALMA-09-043800 AlmaLinux OS 9 must not show boot up messages. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.335 | ALMA-09-043910 AlmaLinux OS 9 /var/log directory must be group-owned by root. | the benchmark does not say that it can be automated |
| 1.336 | ALMA-09-044020 AlmaLinux OS 9 /var/log/messages file must be group-owned by root. | the benchmark does not say that it can be automated |
| 1.337 | ALMA-09-044130 AlmaLinux OS 9 /var/log/messages file must be owned by root. | the benchmark does not say that it can be automated |
| 1.338 | ALMA-09-044240 AlmaLinux OS 9 /var/log/messages file must have mode 0640 or less permissive. | the benchmark does not say that it can be automated |
| 1.339 | ALMA-09-044350 AlmaLinux OS 9 /var/log directory must be owned by root. | the benchmark does not say that it can be automated |
| 1.340 | ALMA-09-044460 AlmaLinux OS 9 /var/log directory must have mode 0755 or less permissive. | the benchmark does not say that it can be automated |
| 1.341 | ALMA-09-044570 AlmaLinux OS 9 must implement nonexecutable data to protect its memory from unauthorized code execution. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.342 | ALMA-09-044680 AlmaLinux OS 9 must enable mitigations against processor-based vulnerabilities. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.343 | ALMA-09-044790 AlmaLinux OS 9 must clear memory when it is freed to prevent use-after-free attacks. | the benchmark does not say that it can be automated; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 1.344 | ALMA-09-044900 AlmaLinux OS 9 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. | the benchmark does not say that it can be automated |
| 1.345 | ALMA-09-045120 AlmaLinux OS 9 must remove all software components after updated versions have been installed. | the benchmark does not say that it can be automated |
| 1.348 | ALMA-09-045340 AlmaLinux OS 9 must have the Advanced Intrusion Detection Environment (AIDE) package installed. | the benchmark does not say that it can be automated |
| 1.349 | ALMA-09-045450 AlmaLinux OS 9 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. | the benchmark does not say that it can be automated |
| 1.351 | ALMA-09-045780 AlmaLinux OS 9 /etc/audit/auditd.conf file must have 0640 or less permissive to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.352 | ALMA-09-045890 AlmaLinux OS 9 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. | the benchmark does not say that it can be automated |
| 1.353 | ALMA-09-046000 Successful/unsuccessful uses of the init command in AlmaLinux OS 9 must generate an audit record. | the benchmark does not say that it can be automated |
| 1.354 | ALMA-09-046220 AlmaLinux OS 9 must generate audit records for any use of the "poweroff" command. | the benchmark does not say that it can be automated |
| 1.355 | ALMA-09-046330 AlmaLinux OS 9 must generate audit records for any use of the "reboot" command. | the benchmark does not say that it can be automated |
| 1.356 | ALMA-09-046440 AlmaLinux must generate audit records for any use of the "shutdown" command. | the benchmark does not say that it can be automated |
| 1.358 | ALMA-09-046660 AlmaLinux OS 9 must audit all uses of the delete_module, init_module and finit_module system calls. | the benchmark does not say that it can be automated |
| 1.359 | ALMA-09-046770 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/tallylog. | the benchmark does not say that it can be automated |
| 1.361 | ALMA-09-047100 The audit package must be installed on AlmaLinux OS 9. | the benchmark does not say that it can be automated |
| 1.362 | ALMA-09-047540 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog. | the benchmark does not say that it can be automated |
| 1.363 | ALMA-09-047650 AlmaLinux OS 9 must generate audit records for any use of the "mount" command. | the benchmark does not say that it can be automated |
| 1.364 | ALMA-09-047760 AlmaLinux OS 9 must generate audit records for any use of the "umount" command. | the benchmark does not say that it can be automated |
| 1.365 | ALMA-09-047870 Successful/unsuccessful uses of the umount2 system call in AlmaLinux OS 9 must generate an audit record. | the benchmark does not say that it can be automated |
| 1.366 | ALMA-09-047980 AlmaLinux OS 9 must enable auditing of processes that start prior to the audit daemon. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.367 | ALMA-09-048090 AlmaLinux OS 9 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls. | the benchmark does not say that it can be automated |
| 1.368 | ALMA-09-048200 AlmaLinux OS 9 must generate audit records for any use of the "chacl" command. | the benchmark does not say that it can be automated |
| 1.369 | ALMA-09-048310 AlmaLinux OS 9 must generate audit records for any use of the "chage" command. | the benchmark does not say that it can be automated |
| 1.370 | ALMA-09-048420 AlmaLinux OS 9 must generate audit records for any use of the "chcon" command. | the benchmark does not say that it can be automated |
| 1.371 | ALMA-09-048530 AlmaLinux OS 9 must audit all uses of the chmod, fchmod, and fchmodat system calls. | the benchmark does not say that it can be automated |
| 1.372 | ALMA-09-048640 AlmaLinux OS 9 must audit all uses of the chown, fchown, fchownat, and lchown system calls. | the benchmark does not say that it can be automated |
| 1.373 | ALMA-09-048750 AlmaLinux OS 9 must generate audit records for any use of the "chsh" command. | the benchmark does not say that it can be automated |
| 1.374 | ALMA-09-048860 AlmaLinux OS 9 must generate audit records for any use of the "crontab" command. | the benchmark does not say that it can be automated |
| 1.375 | ALMA-09-048865 AlmaLinux OS 9 must audit any script or executable called by cron as root or by any privileged user. | the benchmark does not say that it can be automated |
| 1.376 | ALMA-09-048970 AlmaLinux OS 9 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls. | the benchmark does not say that it can be automated |
| 1.377 | ALMA-09-049080 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock. | the benchmark does not say that it can be automated |
| 1.378 | ALMA-09-049190 AlmaLinux OS 9 must generate audit records for any use of the "gpasswd" command. | the benchmark does not say that it can be automated |
| 1.379 | ALMA-09-049300 AlmaLinux OS 9 must audit all uses of the kmod command. | the benchmark does not say that it can be automated |
| 1.380 | ALMA-09-049410 AlmaLinux OS 9 must generate audit records for any use of the "newgrp" command. | the benchmark does not say that it can be automated |
| 1.381 | ALMA-09-049520 AlmaLinux OS 9 must generate audit records for any use of the "passwd" command. | the benchmark does not say that it can be automated |
| 1.382 | ALMA-09-049630 AlmaLinux OS 9 must generate audit records for any use of the "postdrop" command. | the benchmark does not say that it can be automated |
| 1.383 | ALMA-09-049740 AlmaLinux OS 9 must generate audit records for any use of the "postqueue" command. | the benchmark does not say that it can be automated |
| 1.384 | ALMA-09-049850 AlmaLinux OS 9 must generate audit records for any use of the "su" command. | the benchmark does not say that it can be automated |
| 1.385 | ALMA-09-049960 AlmaLinux OS 9 must generate audit records for any use of the "sudo" command. | the benchmark does not say that it can be automated |
| 1.386 | ALMA-09-050070 AlmaLinux OS 9 must generate audit records for any use of the "semanage" command. | the benchmark does not say that it can be automated |
| 1.387 | ALMA-09-050180 AlmaLinux OS 9 must generate audit records for any use of the "setfacl" command. | the benchmark does not say that it can be automated |
| 1.388 | ALMA-09-050290 AlmaLinux OS 9 must generate audit records for any use of the "setfiles" command. | the benchmark does not say that it can be automated |
| 1.389 | ALMA-09-050400 AlmaLinux OS 9 must generate audit records for any use of the "setsebool" command. | the benchmark does not say that it can be automated |
| 1.390 | ALMA-09-050510 AlmaLinux OS 9 must generate audit records for any use of the "ssh-agent" command. | the benchmark does not say that it can be automated |
| 1.391 | ALMA-09-050620 AlmaLinux OS 9 must generate audit records for any use of the "ssh-keysign" command. | the benchmark does not say that it can be automated |
| 1.392 | ALMA-09-050730 AlmaLinux OS 9 must generate audit records for any use of the "sudoedit" command. | the benchmark does not say that it can be automated |
| 1.393 | ALMA-09-050840 AlmaLinux OS 9 must generate audit records for any use of the "pam_timestamp_check" command. | the benchmark does not say that it can be automated |
| 1.394 | ALMA-09-050950 AlmaLinux OS 9 must generate audit records for any use of the "unix_chkpwd" command. | the benchmark does not say that it can be automated |
| 1.395 | ALMA-09-051060 AlmaLinux OS 9 must generate audit records for any use of the "unix_update" command. | the benchmark does not say that it can be automated |
| 1.396 | ALMA-09-051170 AlmaLinux OS 9 must generate audit records for any use of the "userhelper" command. | the benchmark does not say that it can be automated |
| 1.397 | ALMA-09-051280 AlmaLinux OS 9 must generate audit records for any use of the "usermod" command. | the benchmark does not say that it can be automated |
| 1.398 | ALMA-09-051390 AlmaLinux OS 9 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. | the benchmark does not say that it can be automated |
| 1.399 | ALMA-09-051830 AlmaLinux OS 9 must allocate an audit_backlog_limit of sufficient size to capture processes that start prior to the audit daemon. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.402 | ALMA-09-052160 AlmaLinux OS 9 audispd-plugins package must be installed. | the benchmark does not say that it can be automated |
| 1.409 | ALMA-09-052930 AlmaLinux OS 9 must have the rsyslog package installed. | the benchmark does not say that it can be automated |
| 1.411 | ALMA-09-053150 The rsyslog service on AlmaLinux OS 9 must be active. | the benchmark does not say that it can be automated |
| 1.417 | ALMA-09-053920 AlmaLinux OS 9 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) in the event of an audit processing failure. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.425 | ALMA-09-054910 The auditd service must be enabled on AlmaLinux OS 9. | the benchmark does not say that it can be automated |
| 1.426 | ALMA-09-055130 The chronyd service must be enabled. | the benchmark does not say that it can be automated |
| 1.427 | ALMA-09-055240 AlmaLinux OS 9 must have the chrony package installed. | the benchmark does not say that it can be automated |
| 1.429 | ALMA-09-055680 AlmaLinux OS 9 audit log directory must be owned by root to prevent unauthorized read access. | the benchmark does not say that it can be automated |
| 1.430 | ALMA-09-055790 AlmaLinux OS 9 audit log directory must have 0700 permissions to prevent unauthorized read access. | the benchmark does not say that it can be automated |
| 1.431 | ALMA-09-055900 AlmaLinux OS 9 audit logs must be owned by the root group to prevent unauthorized read access. | the benchmark does not say that it can be automated |
| 1.432 | ALMA-09-056010 AlmaLinux OS 9 audit logs must be owned by root to prevent unauthorized read access. | the benchmark does not say that it can be automated |
| 1.433 | ALMA-09-056120 AlmaLinux OS 9 audit logs must have 0600 permissions to prevent unauthorized read access. | the benchmark does not say that it can be automated |
| 1.434 | ALMA-09-056230 AlmaLinux OS 9 audit tools must be group-owned by root. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.435 | ALMA-09-056340 AlmaLinux OS 9 audit tools must be owned by root. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.436 | ALMA-09-056560 AlmaLinux OS 9 audit tools must have a mode of 0755 or less permissive. | the benchmark does not say that it can be automated; it has a placeholder to fill in |

## Not in the scripts (137)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | ALMA-09-001010 AlmaLinux OS 9 must limit the number of concurrent sessions to ten for all accounts and/or account types. | the benchmark gives no command |
| 1.7 | ALMA-09-001890 AlmaLinux OS 9 must automatically exit interactive command shell user sessions after 10 minutes of inactivity. | the benchmark gives no command |
| 1.11 | ALMA-09-002880 All AlmaLinux OS 9 remote access methods must be monitored. | the benchmark gives no command |
| 1.19 | ALMA-09-003870 AlmaLinux OS 9 IP tunnels must use FIPS 140-3 approved cryptographic algorithms. | the benchmark gives no command |
| 1.22 | ALMA-09-003980 AlmaLinux OS 9 must implement DOD-approved encryption in the OpenSSL package. | the benchmark gives no command |
| 1.32 | ALMA-09-006180 AlmaLinux OS 9 must require authentication to access emergency mode. | the benchmark gives no command |
| 1.35 | ALMA-09-006510 AlmaLinux OS 9 must require authentication to access single-user mode. | the benchmark gives no command |
| 1.47 | ALMA-09-007940 AlmaLinux OS 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/password-auth file. | the benchmark gives no command |
| 1.48 | ALMA-09-007830 AlmaLinux OS 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/system-auth file. | the benchmark gives no command |
| 1.49 | ALMA-09-008050 AlmaLinux OS 9 must log username information when unsuccessful logon attempts occur. | the benchmark gives no command |
| 1.51 | ALMA-09-008270 AlmaLinux OS 9 must ensure account locks persist across reboots. | the benchmark gives no command |
| 1.56 | ALMA-09-008820 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via an SSH user logon. | the benchmark gives no command |
| 1.60 | ALMA-09-009590 AlmaLinux OS 9 must check the GPG signature of software packages originating from external software repositories before installation. | the benchmark gives no command |
| 1.62 | ALMA-09-009810 AlmaLinux OS 9 must check the GPG signature of locally installed software packages before installation. | the benchmark gives no command |
| 1.63 | ALMA-09-009920 AlmaLinux OS 9 must check the GPG signature of repository metadata before package installation. | the benchmark gives no command |
| 1.75 | ALMA-09-011240 AlmaLinux OS 9 must disable core dumps for all users. | the benchmark gives no command |
| 1.77 | ALMA-09-011460 AlmaLinux OS 9 must disable storing core dumps. | the benchmark gives no command |
| 1.78 | ALMA-09-011570 AlmaLinux OS 9 must disable core dump backtraces. | the benchmark gives no command |
| 1.82 | ALMA-09-012010 AlmaLinux OS 9 cron configuration directories must have a mode of 0700 or less permissive. | the benchmark gives no command |
| 1.105 | ALMA-09-014540 All AlmaLinux OS 9 local interactive user accounts must be assigned a home directory upon creation. | the benchmark gives no command |
| 1.108 | ALMA-09-014870 AlmaLinux OS 9 must prevent code from being executed on file systems that contain user home directories. | the benchmark gives no command |
| 1.109 | ALMA-09-014980 A separate file system must be used for user home directories (such as /home or an equivalent). | the benchmark gives no command |
| 1.110 | ALMA-09-015090 All AlmaLinux OS 9 local interactive users must have a home directory assigned in the /etc/passwd file. | the benchmark gives no command |
| 1.111 | ALMA-09-015200 Executable search paths within the initialization files of all local interactive AlmaLinux OS 9 users must only contain paths that resolve to the system default or the users home directory. | the benchmark gives no command |
| 1.113 | ALMA-09-015420 AlmaLinux OS 9 must not allow unattended or automatic logon via the graphical user interface. | the benchmark gives no command |
| 1.114 | ALMA-09-015640 AlmaLinux OS 9 must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. | the benchmark gives no command |
| 1.115 | ALMA-09-015750 AlmaLinux OS 9 must not allow blank or null passwords. | the benchmark gives no command |
| 1.129 | ALMA-09-017290 AlmaLinux OS 9 must restrict privilege elevation to authorized personnel. | the benchmark gives no command |
| 1.130 | ALMA-09-017400 AlmaLinux OS 9 must use the invoking user's password for privilege escalation when using "sudo". | the benchmark gives no command |
| 1.131 | ALMA-09-017510 AlmaLinux OS 9 must set the umask value to 077 for all local interactive user accounts. | the benchmark gives no command |
| 1.132 | ALMA-09-017620 AlmaLinux OS 9 must define default permissions for all authenticated users in such a way that the user can only read and modify their own files. | the benchmark gives no command |
| 1.133 | ALMA-09-017730 AlmaLinux OS 9 must define default permissions for PAM users. | the benchmark gives no command |
| 1.134 | ALMA-09-017840 AlmaLinux OS 9 must define default permissions for logon and nonlogon shells. | the benchmark gives no command |
| 1.136 | ALMA-09-018060 AlmaLinux OS 9 must be configured so that the file integrity tool verifies Access Control Lists (ACLs). | the benchmark gives no command |
| 1.137 | ALMA-09-018170 AlmaLinux OS 9 must use a file integrity tool that is configured to use FIPS 140-3-approved cryptographic hashes for validating file contents and directories. | the benchmark gives no command |
| 1.138 | ALMA-09-018280 AlmaLinux OS 9 must be configured so that the file integrity tool verifies extended attributes. | the benchmark gives no command |
| 1.139 | ALMA-09-018390 AlmaLinux OS 9 must prevent the use of dictionary words for passwords. | the benchmark gives no command |
| 1.147 | ALMA-09-019270 AlmaLinux OS 9 must not have unauthorized IP tunnels configured. | the benchmark gives no command |
| 1.178 | ALMA-09-022680 AlmaLinux OS 9 must prevent special devices on file systems that are used with removable media. | the benchmark gives no command |
| 1.179 | ALMA-09-022790 AlmaLinux OS 9 must prevent code from being executed on file systems that are used with removable media. | the benchmark gives no command |
| 1.180 | ALMA-09-022900 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on file systems that are used with removable media. | the benchmark gives no command |
| 1.182 | ALMA-09-023120 AlmaLinux OS 9 must prevent special devices on file systems that are imported via Network File System (NFS). | the benchmark gives no command |
| 1.183 | ALMA-09-023230 AlmaLinux OS 9 must prevent code execution on file systems that are imported via Network File System (NFS). | the benchmark gives no command |
| 1.184 | ALMA-09-023450 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on file systems that are imported via Network File System (NFS). | the benchmark gives no command |
| 1.187 | ALMA-09-023780 AlmaLinux OS 9 must prevent special devices on nonroot local partitions. | the benchmark gives no command |
| 1.188 | ALMA-09-023890 The root account must be the only account having unrestricted access to an AlmaLinux OS 9 system. | the benchmark gives no command |
| 1.197 | ALMA-09-025100 AlmaLinux OS 9 must use a separate file system for /tmp. | the benchmark gives no command |
| 1.198 | ALMA-09-025320 AlmaLinux OS 9 must use a separate file system for /var/log. | the benchmark gives no command |
| 1.199 | ALMA-09-025430 AlmaLinux OS 9 must use a separate file system for /var. | the benchmark gives no command |
| 1.200 | ALMA-09-025540 AlmaLinux OS 9 must use a separate file system for /var/tmp. | the benchmark gives no command |
| 1.204 | ALMA-09-025980 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on file systems that contain user home directories. | the benchmark gives no command |
| 1.205 | ALMA-09-026090 AlmaLinux OS 9 must prevent device files from being interpreted on file systems that contain user home directories. | the benchmark gives no command |
| 1.206 | ALMA-09-026200 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on the /boot/efi directory. | the benchmark gives no command |
| 1.207 | ALMA-09-026310 AlmaLinux OS 9 must mount /boot with the nodev option. | the benchmark gives no command |
| 1.208 | ALMA-09-026420 AlmaLinux OS 9 must prevent files with the setuid and setgid bit set from being executed on the /boot directory. | the benchmark gives no command |
| 1.209 | ALMA-09-026530 AlmaLinux OS 9 must mount /dev/shm with the nodev option. | the benchmark gives no command |
| 1.210 | ALMA-09-026640 AlmaLinux OS 9 must mount /dev/shm with the noexec option. | the benchmark gives no command |
| 1.211 | ALMA-09-026750 AlmaLinux OS 9 must mount /dev/shm with the nosuid option. | the benchmark gives no command |
| 1.212 | ALMA-09-026860 AlmaLinux OS 9 must mount /tmp with the nodev option. | the benchmark gives no command |
| 1.213 | ALMA-09-026970 AlmaLinux OS 9 must mount /tmp with the noexec option. | the benchmark gives no command |
| 1.214 | ALMA-09-027080 AlmaLinux OS 9 must mount /tmp with the nosuid option. | the benchmark gives no command |
| 1.215 | ALMA-09-027190 AlmaLinux OS 9 must mount /var/log/audit with the nodev option. | the benchmark gives no command |
| 1.216 | ALMA-09-027300 AlmaLinux OS 9 must mount /var/log/audit with the noexec option. | the benchmark gives no command |
| 1.217 | ALMA-09-027410 AlmaLinux OS 9 must mount /var/log/audit with the nosuid option. | the benchmark gives no command |
| 1.218 | ALMA-09-027520 AlmaLinux OS 9 must mount /var/log with the nodev option. | the benchmark gives no command |
| 1.219 | ALMA-09-027630 AlmaLinux OS 9 must mount /var/log with the noexec option. | the benchmark gives no command |
| 1.220 | ALMA-09-027740 AlmaLinux OS 9 must mount /var/log with the nosuid option. | the benchmark gives no command |
| 1.221 | ALMA-09-027850 AlmaLinux OS 9 must mount /var with the nodev option. | the benchmark gives no command |
| 1.222 | ALMA-09-027960 AlmaLinux OS 9 must mount /var/tmp with the nodev option. | the benchmark gives no command |
| 1.223 | ALMA-09-028070 AlmaLinux OS 9 must mount /var/tmp with the noexec option. | the benchmark gives no command |
| 1.224 | ALMA-09-028180 AlmaLinux OS 9 must mount /var/tmp with the nosuid option. | the benchmark gives no command |
| 1.227 | ALMA-09-028510 AlmaLinux OS 9 must disable remote management of the chrony daemon. | the benchmark gives no command |
| 1.228 | ALMA-09-028620 AlmaLinux OS 9 must prevent the chrony daemon from acting as a server. | the benchmark gives no command |
| 1.238 | ALMA-09-029940 AlmaLinux OS 9 must disable mounting of cramfs. | the benchmark gives no command |
| 1.240 | ALMA-09-030160 AlmaLinux OS 9 must disable mounting of squashfs. | the benchmark gives no command |
| 1.242 | ALMA-09-030380 AlmaLinux OS 9 must disable mounting of udf. | the benchmark gives no command |
| 1.255 | ALMA-09-032140 AlmaLinux OS 9 must not be configured to bypass password requirements for privilege escalation. | the benchmark gives no command |
| 1.256 | ALMA-09-032250 AlmaLinux OS 9 must require reauthentication when using the "sudo" command. | the benchmark gives no command |
| 1.257 | ALMA-09-032470 AlmaLinux OS 9 must restrict the use of the "su" command. | the benchmark gives no command |
| 1.260 | ALMA-09-033130 All AlmaLinux OS 9 interactive users must have a primary group that exists. | the benchmark gives no command |
| 1.265 | ALMA-09-033680 AlmaLinux OS 9 must implement certificate status checking for multifactor authentication. | the benchmark gives no command |
| 1.266 | ALMA-09-033790 AlmaLinux OS 9 must enable certificate based smart card authentication. | the benchmark gives no command |
| 1.269 | ALMA-09-034340 AlmaLinux OS 9 must use the CAC smart card driver. | the benchmark gives no command |
| 1.279 | ALMA-09-035770 AlmaLinux OS 9 must enforce password complexity by requiring that at least one lowercase character be used. | the benchmark gives no command |
| 1.280 | ALMA-09-035880 AlmaLinux OS 9 must ensure the password complexity module is enabled in the password-auth file. | the benchmark gives no command |
| 1.281 | ALMA-09-035990 AlmaLinux OS 9 must ensure the password complexity module in the system-auth file is configured for three retries or less. | the benchmark gives no command |
| 1.282 | ALMA-09-036100 AlmaLinux OS 9 must enforce password complexity rules for the root account. | the benchmark gives no command |
| 1.283 | ALMA-09-036210 AlmaLinux OS 9 must enforce password complexity by requiring that at least one uppercase character be used. | the benchmark gives no command |
| 1.284 | ALMA-09-036320 AlmaLinux OS 9 must enforce password complexity by requiring that at least one special character be used. | the benchmark gives no command |
| 1.285 | ALMA-09-036540 AlmaLinux OS 9 passwords must be created with a minimum of 15 characters. | the benchmark gives no command |
| 1.286 | ALMA-09-036650 AlmaLinux OS 9 must enforce password complexity by requiring that at least one numeric character be used. | the benchmark gives no command |
| 1.287 | ALMA-09-036760 AlmaLinux OS 9 must require the change of at least four character classes when passwords are changed. | the benchmark gives no command |
| 1.288 | ALMA-09-036870 AlmaLinux OS 9 must require the maximum number of repeating characters be limited to three when passwords are changed. | the benchmark gives no command |
| 1.289 | ALMA-09-036980 AlmaLinux OS 9 must require the maximum number of repeating characters of the same character class be limited to four when passwords are changed. | the benchmark gives no command |
| 1.290 | ALMA-09-037090 AlmaLinux OS 9 must require the change of at least eight characters when passwords are changed. | the benchmark gives no command |
| 1.291 | ALMA-09-037200 AlmaLinux OS 9 PAM must be configured to use a sufficient number of password hashing rounds. | the benchmark gives no command |
| 1.292 | ALMA-09-037310 AlmaLinux OS 9 must be configured so that libuser is configured to store only encrypted representations of passwords. | the benchmark gives no command |
| 1.293 | ALMA-09-037420 AlmaLinux OS 9 must be configured so that the system's shadow file is configured to store only encrypted representations of passwords. | the benchmark gives no command |
| 1.294 | ALMA-09-037530 AlmaLinux OS 9 must be configured so that the Pluggable Authentication Module is configured to store only encrypted representations of passwords. | the benchmark gives no command |
| 1.295 | ALMA-09-037640 AlmaLinux OS 9 must be configured so that interactive user account passwords are using strong password hashes. | the benchmark gives no command |
| 1.299 | ALMA-09-038080 Passwords for new users or password changes must have a 60-day maximum password lifetime restriction in /etc/login.defs. | the benchmark gives no command |
| 1.301 | ALMA-09-038300 Passwords for new users or password changes must have a 24-hour minimum password lifetime restriction in /etc/login.defs. | the benchmark gives no command |
| 1.302 | ALMA-09-038630 AlmaLinux OS 9 must prohibit the use of cached authenticators after one day. | the benchmark gives no command |
| 1.305 | ALMA-09-039070 AlmaLinux OS 9, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. | the benchmark gives no command |
| 1.321 | ALMA-09-041600 AlmaLinux OS 9 local disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at rest protection. | the benchmark gives no command |
| 1.326 | ALMA-09-042370 AlmaLinux OS 9 must protect against or limit the effects of denial-of-service (DoS) attacks by ensuring rate-limiting measures on impacted network interfaces are implemented. | the benchmark gives no command |
| 1.332 | ALMA-09-043140 AlmaLinux OS 9 must implement DOD-approved encryption in the bind package. | the benchmark gives no command |
| 1.346 | ALMA-09-045125 AlmaLinux OS 9 must be a supported release. | the benchmark gives no command |
| 1.347 | ALMA-09-045230 AlmaLinux OS 9 must enable the SELinux targeted policy. | the benchmark gives no command |
| 1.350 | ALMA-09-045670 AlmaLinux OS 9 audit system must audit local events. | the benchmark gives no command |
| 1.357 | ALMA-09-046550 AlmaLinux OS 9 must enable Linux audit logging for the USBGuard daemon. | the benchmark gives no command |
| 1.360 | ALMA-09-046880 AlmaLinux OS 9 must produce audit records containing information to establish the identity of any individual or process associated with the event. | the benchmark gives no command |
| 1.400 | ALMA-09-051940 AlmaLinux OS 9 must use a separate file system for the system audit data path. | the benchmark gives no command |
| 1.401 | ALMA-09-052050 AlmaLinux OS 9 must allocate audit record storage capacity to store at least one week's worth of audit records. | the benchmark gives no command |
| 1.403 | ALMA-09-052270 AlmaLinux OS 9 must label all offloaded audit logs before sending them to the central log server. | the benchmark gives no command |
| 1.404 | ALMA-09-052380 AlmaLinux OS 9 must take appropriate action when the internal event queue is full. | the benchmark gives no command |
| 1.405 | ALMA-09-052490 AlmaLinux OS 9 must be configured to offload audit records onto a different system from the system being audited via syslog. | the benchmark gives no command |
| 1.406 | ALMA-09-052600 AlmaLinux OS 9 must authenticate the remote logging server for offloading audit logs via rsyslog. | the benchmark gives no command |
| 1.407 | ALMA-09-052710 AlmaLinux OS 9 must encrypt the transfer of audit records offloaded onto a different system or media from the system being audited via rsyslog. | the benchmark gives no command |
| 1.408 | ALMA-09-052820 AlmaLinux OS 9 must encrypt, via the gtls driver, the transfer of audit records offloaded onto a different system or media from the system being audited via rsyslog. | the benchmark gives no command |
| 1.410 | ALMA-09-053040 AlmaLinux OS 9 must be configured to forward audit records via TCP to a different system or media from the system being audited via rsyslog. | the benchmark gives no command |
| 1.412 | ALMA-09-053260 AlmaLinux OS 9 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity. | the benchmark gives no command |
| 1.413 | ALMA-09-053370 AlmaLinux OS 9 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity. | the benchmark gives no command |
| 1.414 | ALMA-09-053480 AlmaLinux OS 9 must take action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. | the benchmark gives no command |
| 1.415 | ALMA-09-053590 AlmaLinux OS 9 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume reaches 75 percent usage. | the benchmark gives no command |
| 1.416 | ALMA-09-053810 AlmaLinux OS 9 System Administrator (SA) and/or information system security officer (ISSO) (at a minimum) must be alerted of an audit processing failure event. | the benchmark gives no command |
| 1.418 | ALMA-09-054030 AlmaLinux OS 9 audit system must take appropriate action when an error writing to the audit storage volume occurs. | the benchmark gives no command |
| 1.419 | ALMA-09-054140 AlmaLinux OS 9 audit system must take appropriate action when the audit storage volume is full. | the benchmark gives no command |
| 1.420 | ALMA-09-054250 AlmaLinux OS 9 must take appropriate action when a critical audit processing failure occurs. | the benchmark gives no command |
| 1.421 | ALMA-09-054360 AlmaLinux OS 9 audit system must make full use of the audit storage space. | the benchmark gives no command |
| 1.422 | ALMA-09-054470 AlmaLinux OS 9 audit system must take appropriate action when the audit files have reached maximum size. | the benchmark gives no command |
| 1.423 | ALMA-09-054580 AlmaLinux OS 9 audit system must retain an optimal number of audit records. | the benchmark gives no command |
| 1.424 | ALMA-09-054690 AlmaLinux OS 9 must periodically flush audit records to disk to prevent the loss of audit records. | the benchmark gives no command |
| 1.428 | ALMA-09-055350 AlmaLinux OS 9 must securely compare internal information system clocks at least every 24 hours. | the benchmark gives no command |
| 1.437 | ALMA-09-056780 AlmaLinux OS 9 audit system must protect logon UIDs from unauthorized change. | the benchmark gives no command |
| 1.438 | ALMA-09-056890 AlmaLinux OS 9 must use cryptographic mechanisms to protect the integrity of audit tools. | the benchmark gives no command |
| 1.439 | ALMA-09-057110 AlmaLinux OS 9 audit system must protect auditing rules from unauthorized change. | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
