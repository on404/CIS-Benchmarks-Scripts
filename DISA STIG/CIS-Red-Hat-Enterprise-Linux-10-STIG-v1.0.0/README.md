# CIS Red Hat Enterprise Linux 10 STIG Benchmark v1.0.0

Working files for the CIS Red Hat Enterprise Linux 10 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Red_Hat_Enterprise_Linux_10_STIG_Benchmark_v1.0.0.xlsx` | All 434 recommendations with their audit and remediation details |
| `CIS_Red_Hat_Enterprise_Linux_10_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_red_hat_enterprise_linux_10_stig_v1.sh` | Shell script: 0 ready to run, 19 to review first |
| `cat2_red_hat_enterprise_linux_10_stig_v1.sh` | Shell script: 0 ready to run, 323 to review first |
| `cat3_red_hat_enterprise_linux_10_stig_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 30 |
| CAT II | 399 |
| CAT III | 5 |

## Requirements

- Red Hat Enterprise Linux 10 STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_red_hat_enterprise_linux_10_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_red_hat_enterprise_linux_10_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_red_hat_enterprise_linux_10_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_red_hat_enterprise_linux_10_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_red_hat_enterprise_linux_10_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (344)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.10 | RHEL-10-001020 RHEL 10 must ensure cryptographic verification of vendor software packages. | the benchmark does not say that it can be automated |
| 1.13 | RHEL-10-001050 RHEL 10 must have GNU Privacy Guard (GPG) signature verification enabled for all software repositories. | the benchmark does not say that it can be automated |
| 1.15 | RHEL-10-200010 RHEL 10 must not have the "nfs-utils" package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.16 | RHEL-10-200020 RHEL 10 must not have the "telnet-server" package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.17 | RHEL-10-200030 RHEL 10 must not have the "gssproxy" package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.18 | RHEL-10-200040 RHEL 10 must not have the tuned package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.19 | RHEL-10-200050 RHEL 10 must not have a Trivial File Transfer Protocol (TFTP) server package installed unless it is required by the mission, and if required, the TFTP daemon must be configured to operate in secure ... | the benchmark does not say that it can be automated; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.20 | RHEL-10-200060 RHEL 10 must not have the unbound package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.21 | RHEL-10-200070 RHEL 10 must not have the "tftp" package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.22 | RHEL-10-200080 RHEL 10 must not have the "gdm" package installed. | the benchmark does not say that it can be automated; it removes software, so check that nothing needs it |
| 1.23 | RHEL-10-200090 RHEL 10 must not have a File Transfer Protocol (FTP) server package installed. | the benchmark does not say that it can be automated; it comes with an example to adapt; it removes software, so check that nothing needs it |
| 1.24 | RHEL-10-200500 RHEL 10 must have the "subscription-manager" package installed. | the benchmark does not say that it can be automated |
| 1.25 | RHEL-10-200510 RHEL 10 must have the "nss-tools" package installed. | the benchmark does not say that it can be automated |
| 1.26 | RHEL-10-200520 RHEL 10 must have the "s-nail" package installed. | the benchmark does not say that it can be automated |
| 1.27 | RHEL-10-200530 RHEL 10 must have the "firewalld" package installed. | the benchmark does not say that it can be automated |
| 1.28 | RHEL-10-200531 RHEL 10 must have the "firewalld" service set to active. | the benchmark does not say that it can be automated; a firewall change can cut off remote access |
| 1.29 | RHEL-10-200532 RHEL 10 must employ a deny-all, allow-by-exception policy for allowing connections to other systems. | the benchmark does not say that it can be automated; it comes with an example to adapt; a firewall change can cut off remote access |
| 1.30 | RHEL-10-200540 RHEL 10 must have the "chrony" package installed. | the benchmark does not say that it can be automated |
| 1.31 | RHEL-10-200541 RHEL 10 must enable the chronyd service. | the benchmark does not say that it can be automated |
| 1.32 | RHEL-10-200542 RHEL 10 must disable the chrony daemon from acting as a server. | the benchmark does not say that it can be automated |
| 1.33 | RHEL-10-200543 RHEL 10 must disable network management of the chrony daemon. | the benchmark does not say that it can be automated |
| 1.34 | RHEL-10-200560 RHEL 10 must have the USBGuard package installed. | the benchmark does not say that it can be automated; it can block keyboards and other USB devices |
| 1.35 | RHEL-10-200561 RHEL 10 must have the USBGuard package enabled. | the benchmark does not say that it can be automated; it can block keyboards and other USB devices |
| 1.38 | RHEL-10-200570 RHEL 10 must have the "policycoreutils" package installed. | the benchmark does not say that it can be automated |
| 1.39 | RHEL-10-200580 RHEL 10 must have the "policycoreutils-python-utils" package installed. | the benchmark does not say that it can be automated |
| 1.40 | RHEL-10-200590 RHEL 10 must have the "sudo" package installed. | the benchmark does not say that it can be automated |
| 1.41 | RHEL-10-200600 RHEL 10 must have the "fapolicy" module installed. | the benchmark does not say that it can be automated |
| 1.42 | RHEL-10-200601 RHEL 10 must enable the "fapolicy" module. | the benchmark does not say that it can be automated; it blocks programs that are not on its list |
| 1.43 | RHEL-10-200610 RHEL 10 must have the "pcsc-lite" package installed. | the benchmark does not say that it can be automated |
| 1.45 | RHEL-10-200611 RHEL 10 must have the "pcscd" service set to active. | the benchmark does not say that it can be automated |
| 1.46 | RHEL-10-200612 RHEL 10 must have the "pcsc-lite-ccid" package installed. | the benchmark does not say that it can be automated |
| 1.47 | RHEL-10-200620 RHEL 10 must have the "opensc" package installed. | the benchmark does not say that it can be automated |
| 1.48 | RHEL-10-200621 RHEL 10 must use the common access card (CAC) smart card driver. | the benchmark does not say that it can be automated |
| 1.49 | RHEL-10-200630 RHEL 10 must have the Advanced Intrusion Detection Environment (AIDE) package installed. | the benchmark does not say that it can be automated |
| 1.52 | RHEL-10-200633 RHEL 10 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. | the benchmark does not say that it can be automated |
| 1.55 | RHEL-10-200640 RHEL 10 must have the "rsyslog" package installed. | the benchmark does not say that it can be automated |
| 1.56 | RHEL-10-200641 RHEL 10 must have the rsyslog service set to active. | the benchmark does not say that it can be automated |
| 1.58 | RHEL-10-200643 RHEL 10 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation. | the benchmark does not say that it can be automated |
| 1.60 | RHEL-10-200645 RHEL 10 must encrypt the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.61 | RHEL-10-200646 RHEL 10 must encrypt, via the gtls driver, the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog. | the benchmark does not say that it can be automated |
| 1.62 | RHEL-10-200647 RHEL 10 must monitor all remote access methods. | the benchmark does not say that it can be automated |
| 1.63 | RHEL-10-200648 RHEL 10 must use cron logging. | the benchmark does not say that it can be automated |
| 1.64 | RHEL-10-200650 RHEL 10 must have the packages required for encrypting off-loaded audit logs installed. | the benchmark does not say that it can be automated |
| 1.65 | RHEL-10-200660 RHEL 10 must have the "audit" package installed. | the benchmark does not say that it can be automated |
| 1.66 | RHEL-10-200661 RHEL 10 must enable the audit service. | the benchmark does not say that it can be automated |
| 1.67 | RHEL-10-200662 RHEL 10 must have the "audispd-plugins" package installed. | the benchmark does not say that it can be automated |
| 1.68 | RHEL-10-200680 RHEL 10 must have the "libreswan" package installed. | the benchmark does not say that it can be automated |
| 1.69 | RHEL-10-200690 RHEL 10 must notify designated personnel if baseline configurations are changed in an unauthorized manner. | the benchmark does not say that it can be automated |
| 1.70 | RHEL-10-200692 RHEL 10 must be configured to prevent unrestricted mail relaying. | the benchmark does not say that it can be automated |
| 1.71 | RHEL-10-200700 RHEL 10 must have the "cronie" package installed. | the benchmark does not say that it can be automated |
| 1.72 | RHEL-10-200691 RHEL 10 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) of an audit processing failure. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.73 | RHEL-10-200720 RHEL 10 must have a Secure Shell (SSH) server installed for all networked systems. | the benchmark does not say that it can be automated; it can cut off remote access |
| 1.74 | RHEL-10-200721 RHEL 10 must, for all networked systems, have and implement Secure Shell (SSH) to protect the confidentiality and integrity of transmitted and received information. | the benchmark does not say that it can be automated |
| 1.75 | RHEL-10-200722 RHEL 10 must have the "openssh-clients" package installed. | the benchmark does not say that it can be automated; it can cut off remote access |
| 1.76 | RHEL-10-200730 RHEL 10 must have the "pkcs11-provider" package installed. | the benchmark does not say that it can be automated |
| 1.77 | RHEL-10-200740 RHEL 10 must have the "gnutls-utils" package installed. | the benchmark does not say that it can be automated |
| 1.78 | RHEL-10-300000 RHEL 10 must have the "crypto-policies" package installed. | the benchmark does not say that it can be automated |
| 1.79 | RHEL-10-300010 RHEL 10 must implement a FIPS 140-3-compliant systemwide cryptographic policy. | the benchmark does not say that it can be automated |
| 1.80 | RHEL-10-300030 RHEL 10 must be configured so that Secure Shell (SSH) clients use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of ... | the benchmark does not say that it can be automated |
| 1.81 | RHEL-10-300040 RHEL 10 must be configured so that Secure Shell (SSH) servers use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of ... | the benchmark does not say that it can be automated |
| 1.82 | RHEL-10-300050 RHEL 10 must be configured so that Secure Shell (SSH) clients use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the ... | the benchmark does not say that it can be automated |
| 1.83 | RHEL-10-300060 RHEL 10 must be configured so that Secure Shell (SSH) servers use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the ... | the benchmark does not say that it can be automated |
| 1.86 | RHEL-10-300090 RHEL 10 cryptographic policy must not be overridden. | the benchmark does not say that it can be automated |
| 1.87 | RHEL-10-400000 RHEL 10 must be configured so that the "/etc/group" file is owned by root. | the benchmark does not say that it can be automated |
| 1.88 | RHEL-10-400005 RHEL 10 must be configured so that the "/etc/group" file is group-owned by "root". | the benchmark does not say that it can be automated |
| 1.89 | RHEL-10-400010 RHEL 10 must be configured so that the "/etc/group-" file is owned by "root". | the benchmark does not say that it can be automated |
| 1.90 | RHEL-10-400015 RHEL 10 must be configured so that the "/etc/group-" file is group-owned by "root". | the benchmark does not say that it can be automated |
| 1.91 | RHEL-10-400020 RHEL 10 must be configured so that the "/etc/gshadow" file is owned by "root". | the benchmark does not say that it can be automated |
| 1.92 | RHEL-10-400025 RHEL 10 must be configured so that the "/etc/gshadow" file is group-owned by "root". | the benchmark does not say that it can be automated |
| 1.93 | RHEL-10-400030 RHEL 10 must be configured so that the "/etc/gshadow-" file is owned by "root". | the benchmark does not say that it can be automated |
| 1.94 | RHEL-10-400035 RHEL 10 must be configured so that the "/etc/gshadow-" file is group-owned by "root". | the benchmark does not say that it can be automated |
| 1.95 | RHEL-10-400040 RHEL 10 must be configured so that the "/etc/passwd" file is owned by "root". | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.96 | RHEL-10-400045 RHEL 10 must be configured so that the "/etc/passwd" file is group-owned by "root". | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.97 | RHEL-10-400050 RHEL 10 must be configured so that the "/etc/passwd-" file is owned by "root". | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.98 | RHEL-10-400055 RHEL 10 must be configured so that the "/etc/passwd-" file is group-owned by "root". | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.99 | RHEL-10-400060 RHEL 10 must be configured so that the "/etc/shadow" file is owned by "root". | the benchmark does not say that it can be automated |
| 1.100 | RHEL-10-400065 RHEL 10 must be configured so that the "/etc/shadow" file is group-owned by "root". | the benchmark does not say that it can be automated |
| 1.101 | RHEL-10-400070 RHEL 10 must be configured so that the "/etc/shadow-" file is owned by "root". | the benchmark does not say that it can be automated |
| 1.102 | RHEL-10-400075 RHEL 10 must be configured so that the "/etc/shadow-" file is group-owned by "root". | the benchmark does not say that it can be automated |
| 1.103 | RHEL-10-400085 RHEL 10 must be configured so that the "/var/log" directory is group-owned by "root". | the benchmark does not say that it can be automated |
| 1.104 | RHEL-10-400080 RHEL 10 must be configured so that the "/var/log" directory is owned by "root". | the benchmark does not say that it can be automated |
| 1.105 | RHEL-10-400090 RHEL 10 must be configured so that the "/var/log/"messages file is owned by root. | the benchmark does not say that it can be automated |
| 1.106 | RHEL-10-400095 RHEL 10 must be configured so that the "/var/log/messages" file is group-owned by "root". | the benchmark does not say that it can be automated |
| 1.107 | RHEL-10-400105 RHEL 10 must be configured so that system commands are group-owned by root or a system account. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.108 | RHEL-10-400110 RHEL 10 must be configured so that library files are owned by "root". | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.109 | RHEL-10-400100 RHEL 10 must be configured so that system commands are owned by "root". | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.110 | RHEL-10-400120 RHEL 10 must be configured so that library directories are owned by "root". | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.111 | RHEL-10-400125 RHEL 10 must be configured so that library directories are group-owned by "root" or a system account. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.112 | RHEL-10-400115 RHEL 10 must be configured so that library files are group-owned by "root" or a system account. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.113 | RHEL-10-400135 RHEL 10 must be configured so that cron configuration files directories are group-owned by root. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.114 | RHEL-10-400130 RHEL 10 must be configured so that cron configuration file directories are owned by root. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.115 | RHEL-10-400145 RHEL 10 must be configured so that all system device files are correctly labeled to prevent unauthorized modification. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.116 | RHEL-10-400140 RHEL 10 must be configured so that world-writable directories are owned by root, sys, bin, or an application user. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.117 | RHEL-10-400150 RHEL 10 must be configured so that the Secure Shell (SSH) server configuration file is group-owned by "root". | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.118 | RHEL-10-400155 RHEL 10 must be configured so that the Secure Shell (SSH) server configuration file is owned by "root". | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.119 | RHEL-10-400160 RHEL 10 must ensure that all local interactive user home directories are group-owned by the home directory owner's primary group. | the benchmark does not say that it can be automated; it uses an example user name |
| 1.120 | RHEL-10-400165 RHEL 10 must enforce group ownership of audit logs by "root" or by a restricted logging group to prevent unauthorized read access. | the benchmark does not say that it can be automated; it uses a value that you have to set first |
| 1.121 | RHEL-10-400170 RHEL 10 must enforce "root" ownership of the audit log directory to prevent unauthorized read access. | the benchmark does not say that it can be automated |
| 1.122 | RHEL-10-400175 RHEL 10 must enforce "root" ownership of audit logs to prevent unauthorized access. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.123 | RHEL-10-400180 RHEL 10 must enforce group ownership by "root" or a restricted logging group for audit log files to prevent unauthorized access. | the benchmark does not say that it can be automated; it uses a value that you have to set first |
| 1.124 | RHEL-10-400185 RHEL 10 must set mode "0600" or less permissive for the audit logs file to prevent unauthorized access to the audit log. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it uses a value that you have to set first |
| 1.125 | RHEL-10-400190 RHEL 10 must enforce the audit log directory to have a mode of "0750" or less permissive to prevent unauthorized read access. | the benchmark does not say that it can be automated |
| 1.126 | RHEL-10-400195 RHEL 10 must enforce root ownership of the "/etc/audit/" directory. | the benchmark does not say that it can be automated |
| 1.127 | RHEL-10-400200 RHEL 10 must enforce root group ownership of the "/etc/audit/" directory. | the benchmark does not say that it can be automated |
| 1.128 | RHEL-10-400205 RHEL 10 must enforce mode "755" or less permissive for system commands. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.129 | RHEL-10-400210 RHEL 10 must enforce mode "755" or less permissive on library directories. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.130 | RHEL-10-400215 RHEL 10 must enforce mode "755" or less permissive for library files. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.131 | RHEL-10-400220 RHEL 10 must enforce mode "0755" or less permissive for the "/var/log" directory. | the benchmark does not say that it can be automated |
| 1.132 | RHEL-10-400225 RHEL 10 must enforce mode "0640" or less permissive for the "/var/log/messages" file. | the benchmark does not say that it can be automated |
| 1.133 | RHEL-10-400230 RHEL 10 must be configured to prohibit modification of permissions for cron configuration files and directories from the operating system defaults. | the benchmark does not say that it can be automated |
| 1.134 | RHEL-10-400235 RHEL 10 must enforce mode "0740" or less permissive for local initialization files. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it uses an example user name |
| 1.135 | RHEL-10-400245 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/group" file to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.136 | RHEL-10-400240 RHEL 10 must enforce mode "0750" or less permissive for local interactive user home directories. | the benchmark does not say that it can be automated; it uses an example user name; it comes with an example to adapt |
| 1.137 | RHEL-10-400250 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/group-" file to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.138 | RHEL-10-400255 RHEL 10 must enforce mode "0000" or less permissive for the "/etc/gshadow" file to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.139 | RHEL-10-400260 RHEL 10 must enforce mode "0000" or less permissive for the "/etc/gshadow-" file to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.140 | RHEL-10-400265 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/passwd" file to prevent unauthorized access. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.141 | RHEL-10-400270 RHEL 10 must enforce mode "0644" or less permissive for "/etc/passwd-" file to prevent unauthorized access. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.142 | RHEL-10-400275 RHEL 10 must enforce mode "0000" or less permissive for "/etc/shadow-" file to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.143 | RHEL-10-400280 RHEL 10 must be configured so that a sticky bit is set on all public directories. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.144 | RHEL-10-400285 RHEL 10 must be configured so that all local files and directories have a valid group owner. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.145 | RHEL-10-400290 RHEL 10 must be configured so that all local files and directories must have a valid owner. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.146 | RHEL-10-400295 RHEL 10 must enforce mode "0000" for "/etc/shadow" to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.147 | RHEL-10-400300 RHEL 10 must be configured so that audit tools are owned by "root". | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.148 | RHEL-10-400305 RHEL 10 must be configured so that audit tools are group-owned by "root". | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.155 | RHEL-10-400340 RHEL 10 must enforce mode "0600" or less permissive for Secure Shell (SSH) private host key files. | the benchmark does not say that it can be automated |
| 1.156 | RHEL-10-400345 RHEL 10 must enforce "root" group ownership of the "/boot/grub2/grub.cfg" file. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.157 | RHEL-10-400350 RHEL 10 must enforce "root" ownership of the "/boot/grub2/grub.cfg" file. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.164 | RHEL-10-400450 RHEL 10 must enforce a mode of "0755" or less permissive for audit tools. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.165 | RHEL-10-400500 RHEL 10 must prohibit local initialization files from executing world-writable programs. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.166 | RHEL-10-500000 RHEL 10 must enable the systemd-journald service. | the benchmark does not say that it can be automated |
| 1.167 | RHEL-10-500005 RHEL 10 must enable auditing of processes that start prior to the audit daemon. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.168 | RHEL-10-500010 RHEL 10 must audit local events. | the benchmark does not say that it can be automated |
| 1.169 | RHEL-10-500015 RHEL 10 must write audit records to disk. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.170 | RHEL-10-500020 RHEL 10 must log username information when unsuccessful login attempts occur. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.171 | RHEL-10-500025 RHEL 10 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.172 | RHEL-10-500030 RHEL 10 must allocate an "audit_backlog_limit" of sufficient size to capture processes that start prior to the audit daemon. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.174 | RHEL-10-500040 RHEL 10 must take action when allocated audit record storage volume reaches 75 percent of the audit record storage capacity. | the benchmark does not say that it can be automated |
| 1.175 | RHEL-10-500045 RHEL 10 must label all off-loaded audit logs before sending them to the central log server. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.177 | RHEL-10-500105 RHEL 10 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity. | the benchmark does not say that it can be automated |
| 1.178 | RHEL-10-500110 RHEL 10 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.179 | RHEL-10-500115 RHEL 10 must take appropriate action when the internal event queue is full. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.180 | RHEL-10-500120 RHEL 10 must produce audit records containing information to establish the identity of any individual or process associated with the event. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.181 | RHEL-10-500125 RHEL 10 must periodically flush audit records to disk to ensure that audit records are not lost. | the benchmark does not say that it can be automated |
| 1.182 | RHEL-10-500205 RHEL 10 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume 75 percent utilization. | the benchmark does not say that it can be automated |
| 1.183 | RHEL-10-500210 RHEL 10 must notify the system administrator (SA) and/or information system security officer (ISSO) (at a minimum) of an audit processing failure. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.184 | RHEL-10-500215 RHEL 10 must log Secure Shell (SSH) connection attempts and failures to the server. | the benchmark does not say that it can be automated |
| 1.185 | RHEL-10-500300 RHEL 10 must generate audit records for successful and unsuccessful uses of the "execve" system call. | the benchmark does not say that it can be automated |
| 1.186 | RHEL-10-500310 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and "lremovexattr" system calls. | the benchmark does not say that it can be automated |
| 1.187 | RHEL-10-500320 RHEL 10 must generate audit records for successful and unsuccessful uses of "umount" system calls. | the benchmark does not say that it can be automated |
| 1.188 | RHEL-10-500330 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chacl" command. | the benchmark does not say that it can be automated |
| 1.189 | RHEL-10-500340 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setfacl" command. | the benchmark does not say that it can be automated |
| 1.190 | RHEL-10-500350 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chcon" command. | the benchmark does not say that it can be automated |
| 1.191 | RHEL-10-500360 RHEL 10 must generate audit records for successful and unsuccessful uses of the "semanage" command. | the benchmark does not say that it can be automated |
| 1.192 | RHEL-10-500370 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setfiles" command. | the benchmark does not say that it can be automated |
| 1.193 | RHEL-10-500380 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setsebool" command. | the benchmark does not say that it can be automated |
| 1.194 | RHEL-10-500390 RHEL 10 must generate audit records for successful and unsuccessful uses of the "truncate", "ftruncate", "creat", "open", "openat", and "open_by_handle_at" system calls. | the benchmark does not say that it can be automated |
| 1.195 | RHEL-10-500400 RHEL 10 must generate audit records for successful and unsuccessful uses of the "delete_module" system call. | the benchmark does not say that it can be automated |
| 1.196 | RHEL-10-500410 RHEL 10 must generate audit records for successful and unsuccessful uses of the "init_module" and "finit_module" system calls. | the benchmark does not say that it can be automated |
| 1.197 | RHEL-10-500420 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chage" command. | the benchmark does not say that it can be automated |
| 1.198 | RHEL-10-500430 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chsh" command. | the benchmark does not say that it can be automated |
| 1.199 | RHEL-10-500440 RHEL 10 must generate audit records for successful and unsuccessful uses of the "crontab" command. | the benchmark does not say that it can be automated |
| 1.200 | RHEL-10-500450 RHEL 10 must generate audit records for successful and unsuccessful uses of the "gpasswd" command. | the benchmark does not say that it can be automated |
| 1.201 | RHEL-10-500460 RHEL 10 must generate audit records for successful and unsuccessful uses of the "kmod" command. | the benchmark does not say that it can be automated |
| 1.202 | RHEL-10-500470 RHEL 10 must generate audit records for successful and unsuccessful uses of the "newgrp" command. | the benchmark does not say that it can be automated |
| 1.203 | RHEL-10-500480 RHEL 10 must generate audit records for successful and unsuccessful uses of the "pam_timestamp_check" command. | the benchmark does not say that it can be automated |
| 1.204 | RHEL-10-500490 RHEL 10 must generate audit records for successful and unsuccessful uses of the "passwd" command. | the benchmark does not say that it can be automated |
| 1.205 | RHEL-10-500500 RHEL 10 must generate audit records for successful and unsuccessful uses of the "postdrop" command. | the benchmark does not say that it can be automated |
| 1.206 | RHEL-10-500510 RHEL 10 must generate audit records for successful and unsuccessful uses of the "postqueue" command. | the benchmark does not say that it can be automated |
| 1.207 | RHEL-10-500520 RHEL 10 must generate audit records for successful and unsuccessful uses of the ssh-agent command. | the benchmark does not say that it can be automated |
| 1.208 | RHEL-10-500530 RHEL 10 must generate audit records for successful and unsuccessful uses of the "ssh-keysign" command. | the benchmark does not say that it can be automated |
| 1.209 | RHEL-10-500540 RHEL 10 must generate audit records for successful and unsuccessful uses of the "su" command. | the benchmark does not say that it can be automated |
| 1.210 | RHEL-10-500550 RHEL 10 must generate audit records for successful and unsuccessful uses of the "sudo" command. | the benchmark does not say that it can be automated |
| 1.211 | RHEL-10-500560 RHEL 10 must generate audit records for successful and unsuccessful uses of the "sudoedit" command. | the benchmark does not say that it can be automated |
| 1.212 | RHEL-10-500570 RHEL 10 must generate audit records for successful and unsuccessful uses of the "unix_chkpwd" command. | the benchmark does not say that it can be automated |
| 1.213 | RHEL-10-500580 RHEL 10 must generate audit records for successful and unsuccessful uses of the "unix_update" command. | the benchmark does not say that it can be automated |
| 1.214 | RHEL-10-500590 RHEL 10 must generate audit records for successful and unsuccessful uses of the "userhelper" command. | the benchmark does not say that it can be automated |
| 1.215 | RHEL-10-500600 RHEL 10 must generate audit records for successful and unsuccessful uses of the "usermod" command. | the benchmark does not say that it can be automated |
| 1.216 | RHEL-10-500610 RHEL 10 must generate audit records for successful and unsuccessful uses of the "mount" command. | the benchmark does not say that it can be automated |
| 1.217 | RHEL-10-500620 RHEL 10 must generate audit records for successful and unsuccessful uses of the "init" command. | the benchmark does not say that it can be automated |
| 1.218 | RHEL-10-500630 RHEL 10 must generate audit records for successful and unsuccessful uses of the "poweroff" command. | the benchmark does not say that it can be automated |
| 1.219 | RHEL-10-500640 RHEL 10 must generate audit records for successful and unsuccessful uses of the "reboot" command. | the benchmark does not say that it can be automated |
| 1.220 | RHEL-10-500650 RHEL 10 must generate audit records for successful and unsuccessful uses of the shutdown command. | the benchmark does not say that it can be automated |
| 1.221 | RHEL-10-500660 RHEL 10 must generate audit records for successful and unsuccessful uses of the "umount" system call. | the benchmark does not say that it can be automated |
| 1.222 | RHEL-10-500670 RHEL 10 must generate audit records for successful and unsuccessful uses of the "umount2" system call. | the benchmark does not say that it can be automated |
| 1.223 | RHEL-10-500680 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/sudoers". | the benchmark does not say that it can be automated |
| 1.224 | RHEL-10-500690 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect the "/etc/sudoers.d/" directory. | the benchmark does not say that it can be automated |
| 1.225 | RHEL-10-500700 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/group". | the benchmark does not say that it can be automated |
| 1.226 | RHEL-10-500710 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/gshadow". | the benchmark does not say that it can be automated |
| 1.227 | RHEL-10-500720 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/opasswd". | the benchmark does not say that it can be automated |
| 1.228 | RHEL-10-500730 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/passwd". | the benchmark does not say that it can be automated |
| 1.229 | RHEL-10-500740 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/shadow". | the benchmark does not say that it can be automated |
| 1.230 | RHEL-10-500750 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/var/log/faillock". | the benchmark does not say that it can be automated |
| 1.231 | RHEL-10-500760 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/var/log/lastlog". | the benchmark does not say that it can be automated |
| 1.232 | RHEL-10-500780 RHEL 10 must generate audit records for all uses of the "chmod", "fchmod", "fchmodat", and "fchmodat2" syscalls. | the benchmark does not say that it can be automated |
| 1.233 | RHEL-10-500790 RHEL 10 must generate audit records for all uses of the "chown", "fchown", "fchownat", and "lchown" syscalls. | the benchmark does not say that it can be automated |
| 1.234 | RHEL-10-500810 RHEL 10 must generate audit records for all uses of the "rename", "unlink", "rmdir", "renameat", "renameat2", and "unlinkat" system calls. | the benchmark does not say that it can be automated |
| 1.235 | RHEL-10-600000 RHEL 10 must require a boot loader superuser password. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.236 | RHEL-10-600010 RHEL 10 must require a unique superusers name upon booting into single-user and maintenance modes. | the benchmark does not say that it can be automated; a file has to be edited; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 1.237 | RHEL-10-600020 RHEL 10 must not assign an interactive login shell for system accounts. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.239 | RHEL-10-600110 RHEL 10 must, for user account passwords, have a 60-day maximum password lifetime restriction. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.242 | RHEL-10-600140 RHEL 10 must automatically expire temporary accounts within 72 hours. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.244 | RHEL-10-600160 RHEL 10 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. | the benchmark does not say that it can be automated |
| 1.247 | RHEL-10-600190 RHEL 10 must ensure that all local interactive user home directories defined in the "/etc/passwd" file must exist. | the benchmark does not say that it can be automated; it uses an example user name |
| 1.255 | RHEL-10-600270 RHEL 10 must enforce that passwords have a 24 hours/1 day minimum lifetime restriction in "/etc/shadow". | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.264 | RHEL-10-600415 RHEL 10 must automatically lock the root account until the root account is released by an administrator when three unsuccessful login attempts occur during a 15-minute time period. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.265 | RHEL-10-600420 RHEL 10 must automatically lock an account when three unsuccessful login attempts occur during a 15-minute time period. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.266 | RHEL-10-600425 RHEL 10 must maintain an account lock until the locked account is released by an administrator. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.268 | RHEL-10-600450 RHEL 10 must not have unauthorized accounts. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data |
| 1.269 | RHEL-10-600455 RHEL 10 must not allow blank or null passwords. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.270 | RHEL-10-600460 RHEL 10 must not have accounts configured with blank or null passwords. | the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.274 | RHEL-10-600500 RHEL 10 must restrict the use of the "su" command. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.277 | RHEL-10-600530 RHEL 10 must require users to reauthenticate for privilege escalation. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.280 | RHEL-10-600560 RHEL 10 must require users to provide a password for privilege escalation. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.281 | RHEL-10-600600 RHEL 10 must configure the use of the pam_faillock.so module in the "/etc/pam.d/system-auth" file. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.282 | RHEL-10-600610 RHEL 10 must configure the use of the pam_faillock.so module in the "/etc/pam.d/password-auth" file. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.285 | RHEL-10-600640 RHEL 10 must enable the Pluggable Authentication Module (PAM) interface for SSHD. | the benchmark does not say that it can be automated |
| 1.294 | RHEL-10-700020 RHEL 10 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user login. | the benchmark does not say that it can be automated |
| 1.295 | RHEL-10-700030 RHEL 10 must prevent a user from overriding the banner-message-enable setting for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.301 | RHEL-10-700120 RHEL 10 must mount "/boot" with the "nodev" option. | the benchmark does not say that it can be automated |
| 1.302 | RHEL-10-700125 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on the "/boot" directory. | the benchmark does not say that it can be automated |
| 1.303 | RHEL-10-700130 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on the "/boot/efi" directory. | the benchmark does not say that it can be automated |
| 1.304 | RHEL-10-700135 RHEL 10 must mount "/dev/shm" with the "nodev" option. | the benchmark does not say that it can be automated |
| 1.305 | RHEL-10-700140 RHEL 10 must mount "/dev/shm" with the "noexec" option. | the benchmark does not say that it can be automated |
| 1.306 | RHEL-10-700145 RHEL 10 must mount "/dev/shm" with the "nosuid" option. | the benchmark does not say that it can be automated |
| 1.307 | RHEL-10-700150 RHEL 10 must mount "/tmp" with the "nodev" option. | the benchmark does not say that it can be automated |
| 1.308 | RHEL-10-700155 RHEL 10 must mount "/tmp" with the "noexec" option. | the benchmark does not say that it can be automated |
| 1.309 | RHEL-10-700160 RHEL 10 must mount "/tmp" with the "nosuid" option. | the benchmark does not say that it can be automated |
| 1.310 | RHEL-10-700165 RHEL 10 must mount "/var" with the "nodev" option. | the benchmark does not say that it can be automated |
| 1.311 | RHEL-10-700170 RHEL 10 must mount "/var/log" with the "nodev" option. | the benchmark does not say that it can be automated |
| 1.312 | RHEL-10-700175 RHEL 10 must mount "/var/log" with the "noexec" option. | the benchmark does not say that it can be automated |
| 1.313 | RHEL-10-700180 RHEL 10 must mount "/var/log" with the "nosuid" option. | the benchmark does not say that it can be automated |
| 1.314 | RHEL-10-700185 RHEL 10 must mount "/var/tmp" with the "nodev" option. | the benchmark does not say that it can be automated |
| 1.315 | RHEL-10-700190 RHEL 10 must mount "/var/tmp" with the "noexec" option. | the benchmark does not say that it can be automated |
| 1.316 | RHEL-10-700195 RHEL 10 must mount "/var/tmp" with the "nosuid" option. | the benchmark does not say that it can be automated |
| 1.319 | RHEL-10-700410 RHEL 10 must elevate the SELinux context when an administrator calls the sudo command. | the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up |
| 1.321 | RHEL-10-700430 RHEL 10 must configure SELinux context type to allow the use of a nondefault faillock tally directory. | the benchmark does not say that it can be automated; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 1.322 | RHEL-10-700500 RHEL 10 must be configured so that Secure Shell (SSH) public host key files have mode "0644" or less permissive. | the benchmark does not say that it can be automated |
| 1.323 | RHEL-10-700510 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow Generic Security Service Application Program Interface (GSSAPI) authentication. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.324 | RHEL-10-700520 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow Kerberos authentication. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.325 | RHEL-10-700530 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow rhosts authentication. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.326 | RHEL-10-700540 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow known hosts authentication. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.327 | RHEL-10-700550 RHEL 10 must be configured so that the Secure Shell (SSH) daemon disables remote X connections for interactive users. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.328 | RHEL-10-700560 RHEL 10 must be configured so that the Secure Shell (SSH) daemon performs strict mode checking of home directory configuration files. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.329 | RHEL-10-700570 RHEL 10 must be configured so that the Secure Shell (SSH) daemon displays the date and time of the last successful account login upon an SSH login. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.330 | RHEL-10-700580 RHEL 10 must be configured so that the Secure Shell (SSH) daemon prevents remote hosts from connecting to the proxy display. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.331 | RHEL-10-700590 RHEL 10 must be configured so that Secure Shell (SSH) server configuration files' permissions are not modified. | the benchmark does not say that it can be automated; it can cut off remote access |
| 1.332 | RHEL-10-700600 RHEL 10 must be configured so that SSHD accepts public key authentication. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.333 | RHEL-10-700610 RHEL 10 must be configured so that SSHD does not allow blank passwords. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.334 | RHEL-10-700620 RHEL 10 must not permit direct logins to the root account using remote access via Secure Shell (SSH). | the benchmark does not say that it can be automated; a file has to be edited |
| 1.335 | RHEL-10-700630 RHEL 10 must not allow a noncertificate trusted host Secure Shell (SSH) login to the system. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.336 | RHEL-10-700640 RHEL 10 must not allow users to override Secure Shell (SSH) environment variables. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.337 | RHEL-10-700650 RHEL 10 must force a frequent session key renegotiation for Secure Shell (SSH) connections to the server. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.338 | RHEL-10-700660 RHEL 10 must be configured so that all network connections associated with Secure Shell (SSH) traffic terminate after becoming unresponsive. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.339 | RHEL-10-700670 RHEL 10 must forward mail from postmaster to the root account using a postfix alias. | the benchmark does not say that it can be automated |
| 1.340 | RHEL-10-700680 RHEL 10 must not have a "shosts.equiv" file on the system. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.341 | RHEL-10-700690 RHEL 10 must not have any ".shosts" files on the system. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.342 | RHEL-10-700700 RHEL 10 must prevent a user from overriding the disabling of the graphical user interface automount function. | the benchmark does not say that it can be automated |
| 1.343 | RHEL-10-700710 RHEL 10 must prevent a user from overriding the disabling of the graphical user interface autorun function. | the benchmark does not say that it can be automated |
| 1.344 | RHEL-10-700720 RHEL 10 must not allow unattended or automatic login via the graphical user interface. | the benchmark does not say that it can be automated |
| 1.345 | RHEL-10-700730 RHEL 10 must prevent a user from overriding the disabling of the graphical user smart card removal action. | the benchmark does not say that it can be automated |
| 1.346 | RHEL-10-700740 RHEL 10 must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.347 | RHEL-10-700750 RHEL 10 must automatically lock graphical user sessions after 15 minutes of inactivity. | the benchmark does not say that it can be automated |
| 1.348 | RHEL-10-700760 RHEL 10 must prevent a user from overriding the session idle-delay setting for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.349 | RHEL-10-700770 RHEL 10 must initiate a session lock for graphical user interfaces when the screensaver is activated. | the benchmark does not say that it can be automated |
| 1.350 | RHEL-10-700780 RHEL 10 must prevent a user from overriding the session lock-delay setting for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.351 | RHEL-10-700790 RHEL 10 must conceal, via the session lock, information previously visible on the display with a publicly viewable image. | the benchmark does not say that it can be automated |
| 1.352 | RHEL-10-700800 RHEL 10 must ensure effective dconf policy matches the policy keyfiles. | the benchmark does not say that it can be automated |
| 1.353 | RHEL-10-700810 RHEL 10 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.354 | RHEL-10-700820 RHEL 10 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface. | the benchmark does not say that it can be automated |
| 1.355 | RHEL-10-700830 RHEL 10 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot. | the benchmark does not say that it can be automated |
| 1.356 | RHEL-10-700840 RHEL 10 must disable the user list at login for graphical user interfaces. | the benchmark does not say that it can be automated |
| 1.357 | RHEL-10-700850 RHEL 10 must be configured to disable USB mass storage. | the benchmark does not say that it can be automated |
| 1.358 | RHEL-10-700860 RHEL 10 must disable Bluetooth. | the benchmark does not say that it can be automated |
| 1.359 | RHEL-10-700870 RHEL 10 must disable wireless network adapters. | the benchmark does not say that it can be automated; it turns off Wi-Fi |
| 1.360 | RHEL-10-700880 RHEL 10 must disable the graphical user interface automounter unless required. | the benchmark does not say that it can be automated |
| 1.361 | RHEL-10-700890 RHEL 10 must disable the graphical user interface autorunner unless required. | the benchmark does not say that it can be automated |
| 1.362 | RHEL-10-700900 RHEL 10 must implement nonexecutable data to protect its memory from unauthorized code execution. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.364 | RHEL-10-700930 RHEL 10 must be configured with a timeout interval for the Secure Shell (SSH) daemon. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.365 | RHEL-10-700940 RHEL 10 must not default to the graphical display manager unless approved. | the benchmark does not say that it can be automated; it turns off the graphical desktop |
| 1.366 | RHEL-10-700950 RHEL 10 must disable the systemd Ctrl-Alt-Delete burst key sequence. | the benchmark does not say that it can be automated |
| 1.367 | RHEL-10-700960 RHEL 10 must disable the x86 Ctrl-Alt-Delete key sequence. | the benchmark does not say that it can be automated |
| 1.368 | RHEL-10-700970 RHEL 10 must disable the debug-shell systemd service. | the benchmark does not say that it can be automated |
| 1.369 | RHEL-10-700980 RHEL 10 must disable the ability of systemd to spawn an interactive boot process. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.370 | RHEL-10-700990 RHEL 10 must disable virtual system calls. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.371 | RHEL-10-701000 RHEL 10 must clear the page allocator to prevent use-after-free attacks. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.372 | RHEL-10-701010 RHEL 10 must clear memory when it is freed to prevent use-after-free attacks. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.373 | RHEL-10-701020 RHEL 10 must enable mitigations against processor-based vulnerabilities. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.374 | RHEL-10-701030 RHEL 10 must restrict access to the kernel message buffer. | the benchmark does not say that it can be automated |
| 1.375 | RHEL-10-701040 RHEL 10 must prevent kernel profiling by nonprivileged users. | the benchmark does not say that it can be automated |
| 1.376 | RHEL-10-701050 RHEL 10 must prevent the loading of a new kernel for later execution. | the benchmark does not say that it can be automated |
| 1.377 | RHEL-10-701060 RHEL 10 must restrict exposed kernel pointer address access. | the benchmark does not say that it can be automated |
| 1.378 | RHEL-10-701070 RHEL 10 must enable kernel parameters to enforce discretionary access control (DAC) on hardlinks. | the benchmark does not say that it can be automated |
| 1.379 | RHEL-10-701080 RHEL 10 must enable kernel parameters to enforce discretionary access control (DAC) on symlinks. | the benchmark does not say that it can be automated |
| 1.380 | RHEL-10-701090 RHEL 10 must disable the "kernel.core_pattern". | the benchmark does not say that it can be automated |
| 1.381 | RHEL-10-701100 RHEL 10 must be configured to disable the Controller Area Network (CAN) kernel module. | the benchmark does not say that it can be automated |
| 1.382 | RHEL-10-701110 RHEL 10 must disable the Stream Control Transmission Protocol (SCTP) kernel module. | the benchmark does not say that it can be automated |
| 1.383 | RHEL-10-701120 RHEL 10 must disable the Transparent Inter Process Communication (TIPC) kernel module. | the benchmark does not say that it can be automated |
| 1.384 | RHEL-10-701130 RHEL 10 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. | the benchmark does not say that it can be automated |
| 1.385 | RHEL-10-701140 RHEL 10 must restrict usage of ptrace to descendant processes. | the benchmark does not say that it can be automated |
| 1.386 | RHEL-10-701150 RHEL 10 must disable core dump backtraces. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.387 | RHEL-10-701160 RHEL 10 must disable storing core dumps. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.388 | RHEL-10-701170 RHEL 10 must disable core dumps for all users. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.389 | RHEL-10-701180 RHEL 10 must disable acquiring, saving, and processing core dumps. | the benchmark does not say that it can be automated |
| 1.390 | RHEL-10-701190 RHEL 10 must implement nonexecutable data to protect its memory from unauthorized code execution. | the benchmark does not say that it can be automated; a mistake can block sign-in or start-up |
| 1.391 | RHEL-10-701200 RHEL 10 must disable the kdump service. | the benchmark does not say that it can be automated |
| 1.392 | RHEL-10-701210 RHEL 10 must disable file system automount function unless required. | the benchmark does not say that it can be automated |
| 1.394 | RHEL-10-701230 RHEL 10 must implement certificate status checking for multifactor authentication. | the benchmark does not say that it can be automated; the next step depends on what the command shows |
| 1.395 | RHEL-10-701240 RHEL 10 must, for PKI-based authentication, enforce authorized access to the corresponding private key. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.396 | RHEL-10-701250 RHEL 10 must require authentication to access emergency mode. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.397 | RHEL-10-701260 RHEL 10 must require authentication to access single-user mode. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.399 | RHEL-10-701280 RHEL 10 must map the authenticated identity to the user or group account for public key infrastructure (PKI)-based authentication. | the benchmark does not say that it can be automated |
| 1.400 | RHEL-10-701290 RHEL 10 must prohibit the use of cached authenticators after one day. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.401 | RHEL-10-800000 RHEL 10 must control remote access methods. | the benchmark does not say that it can be automated; a firewall change can cut off remote access |
| 1.402 | RHEL-10-800010 RHEL 10 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments ... | the benchmark does not say that it can be automated; a firewall change can cut off remote access |
| 1.403 | RHEL-10-800020 RHEL 10 must enforce that network interfaces not be in promiscuous mode. | the benchmark does not say that it can be automated; it has a placeholder to fill in |
| 1.404 | RHEL-10-800030 RHEL 10 must disable access to the network bpf system call from nonprivileged processes. | the benchmark does not say that it can be automated |
| 1.406 | RHEL-10-800050 RHEL 10 must enable hardening for the Berkeley Packet Filter (BPF) just-in-time compiler. | the benchmark does not say that it can be automated |
| 1.407 | RHEL-10-800060 RHEL 10 must have at least two name servers configured for systems using Domain Name Server (DNS) resolution. | the benchmark does not say that it can be automated; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited |
| 1.409 | RHEL-10-800080 RHEL 10 must be configured to use Transmission Control Protocol (TCP) syncookies. | the benchmark does not say that it can be automated |
| 1.410 | RHEL-10-800090 RHEL 10 must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages. | the benchmark does not say that it can be automated |
| 1.411 | RHEL-10-800100 RHEL 10 must not forward Internet Protocol version 4 (IPv4) source-routed packets. | the benchmark does not say that it can be automated |
| 1.412 | RHEL-10-800110 RHEL 10 must log Internet Protocol version 4 (IPv4) packets with impossible addresses. | the benchmark does not say that it can be automated |
| 1.413 | RHEL-10-800120 RHEL 10 must log Internet Protocol version 4 (IPv4) packets with impossible addresses by default. | the benchmark does not say that it can be automated |
| 1.414 | RHEL-10-800130 RHEL 10 must use reverse path filtering on all Internet Protocol version 4 (IPv4) interfaces. | the benchmark does not say that it can be automated |
| 1.415 | RHEL-10-800140 RHEL 10 must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted. | the benchmark does not say that it can be automated |
| 1.416 | RHEL-10-800150 RHEL 10 must not forward Internet Protocol version 4 (IPv4) source-routed packets by default. | the benchmark does not say that it can be automated |
| 1.417 | RHEL-10-800160 RHEL 10 must use a reverse-path filter for Internet Protocol version 4 (IPv4) network traffic when possible by default. | the benchmark does not say that it can be automated |
| 1.418 | RHEL-10-800170 RHEL 10 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. | the benchmark does not say that it can be automated |
| 1.419 | RHEL-10-800180 RHEL 10 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs. | the benchmark does not say that it can be automated |
| 1.420 | RHEL-10-800190 RHEL 10 must not send Internet Control Message Protocol (ICMP) redirects. | the benchmark does not say that it can be automated |
| 1.421 | RHEL-10-800200 RHEL 10 must not allow interfaces to perform Internet Control Message Protocol (ICMP) redirects by default. | the benchmark does not say that it can be automated |
| 1.422 | RHEL-10-800210 RHEL 10 must not enable Internet Protocol version 4 (IPv4) packet forwarding unless the system is a router. | the benchmark does not say that it can be automated; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 1.423 | RHEL-10-800220 RHEL 10 must not accept router advertisements on all Internet Protocol version 6 (IPv6) interfaces. | the benchmark does not say that it can be automated; computers that get their IPv6 address automatically can lose it |
| 1.424 | RHEL-10-800230 RHEL 10 must ignore IPv6 Internet Control Message Protocol (ICMP) redirect messages. | the benchmark does not say that it can be automated |
| 1.425 | RHEL-10-800240 RHEL 10 must not forward Internet Protocol version 6 (IPv6) source-routed packets. | the benchmark does not say that it can be automated |
| 1.426 | RHEL-10-800250 RHEL 10 must not enable Internet Protocol version 6 (IPv6) packet forwarding unless the system is a router. | the benchmark does not say that it can be automated; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 1.427 | RHEL-10-800260 RHEL 10 must not accept router advertisements on all Internet Protocol version 6 (IPv6) interfaces by default. | the benchmark does not say that it can be automated; computers that get their IPv6 address automatically can lose it |
| 1.428 | RHEL-10-800270 RHEL 10 must prevent Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages from being accepted. | the benchmark does not say that it can be automated |
| 1.429 | RHEL-10-800280 RHEL 10 must not forward Internet Protocol version 6 (IPv6) source-routed packets by default. | the benchmark does not say that it can be automated |
| 1.431 | RHEL-10-800300 RHEL 10 must configure a DNS processing mode in Network Manager to avoid conflicts with other Domain Name Server (DNS) managers and to not leak DNS queries to untrusted networks. | the benchmark does not say that it can be automated; a file has to be edited |
| 1.432 | RHEL-10-800310 RHEL 10 must be configured to operate in secure mode if the Trivial File Transfer Protocol (TFTP) server service is required. | the benchmark does not say that it can be automated |
| 1.433 | RHEL-10-900000 RHEL 10 must enforce mode "0640" or less for the "/etc/audit/auditd.conf" file to prevent unauthorized access. | the benchmark does not say that it can be automated |
| 1.434 | RHEL-10-900100 RHEL 10 must prevent unauthorized changes to the audit system. | the benchmark does not say that it can be automated |

## Not in the scripts (90)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | RHEL-10-000500 RHEL 10 must enable FIPS mode. | the benchmark gives no command |
| 1.2 | RHEL-10-000510 RHEL 10 must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information on local disk partitions that requires at-rest protection. | the benchmark gives no command |
| 1.3 | RHEL-10-000520 RHEL 10 must use a separate file system for the system audit data path. | the benchmark gives no command |
| 1.4 | RHEL-10-000530 RHEL 10 must use a separate file system for user home directories (such as "/home" or an equivalent). | the benchmark gives no command |
| 1.5 | RHEL-10-000540 RHEL 10 must use a separate file system for "/tmp". | the benchmark gives no command |
| 1.6 | RHEL-10-000550 RHEL 10 must use a separate file system for "/var". | the benchmark gives no command |
| 1.7 | RHEL-10-000560 RHEL 10 must use a separate file system for "/var/log". | the benchmark gives no command |
| 1.8 | RHEL-10-000570 RHEL 10 must use a separate file system for "/var/tmp". | the benchmark gives no command |
| 1.9 | RHEL-10-001000 RHEL 10 must be a vendor-supported release. | the benchmark gives no command |
| 1.11 | RHEL-10-001030 RHEL 10 must check the GNU Privacy Guard (GPG) signature of software packages originating from external software repositories before installation. | the benchmark gives no command |
| 1.12 | RHEL-10-001040 RHEL 10 must check the GNU Privacy Guard (GPG) signature of locally installed software packages before installation. | the benchmark gives no command |
| 1.14 | RHEL-10-200000 RHEL 10 must remove all software components after updated versions have been installed. | the benchmark gives no command |
| 1.36 | RHEL-10-200563 RHEL 10 must enable audit logging for the USBGuard daemon. | the benchmark gives no command |
| 1.37 | RHEL-10-200562 RHEL 10 must block unauthorized peripherals before establishing a connection. | the benchmark gives no command |
| 1.44 | RHEL-10-200602 RHEL 10 must be configured to employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. | the benchmark gives no command |
| 1.50 | RHEL-10-200631 RHEL 10 must use cryptographic mechanisms to protect the integrity of audit tools. | the benchmark gives no command |
| 1.51 | RHEL-10-200632 RHEL 10 must use a file integrity tool that is configured to use FIPS 140-3-approved cryptographic hashes for validating file contents and directories. | the benchmark gives no command |
| 1.53 | RHEL-10-200634 RHEL 10 must be configured so that the file integrity tool verifies Access Control Lists (ACLs). | the benchmark gives no command |
| 1.54 | RHEL-10-200635 RHEL 10 must be configured so that the file integrity tool verifies extended attributes. | the benchmark gives no command |
| 1.57 | RHEL-10-200642 RHEL 10 must be configured to forward audit records via Transmission Control Protocol (TCP) to a different system or media from the system being audited via rsyslog. | the benchmark gives no command |
| 1.59 | RHEL-10-200644 RHEL 10 must authenticate the remote logging server for off-loading audit logs via "rsyslog". | the benchmark gives no command |
| 1.84 | RHEL-10-300070 RHEL 10 must use FIPS 140-3-approved cryptographic algorithms for IP tunnels. | the benchmark gives no command |
| 1.85 | RHEL-10-300080 RHEL 10 must implement DOD-approved encryption in the bind package. | the benchmark gives no command |
| 1.149 | RHEL-10-400310 RHEL 10 must set the umask value to "077" for all local interactive user accounts. | the benchmark gives no command |
| 1.150 | RHEL-10-400315 RHEL 10 must define default permissions for the bash shell. | the benchmark gives no command |
| 1.151 | RHEL-10-400320 RHEL 10 must define default permissions for the c shell. | the benchmark gives no command |
| 1.152 | RHEL-10-400325 RHEL 10 must define default permissions for all authenticated users in such a way that the user can read and modify only their own files. | the benchmark gives no command |
| 1.153 | RHEL-10-400330 RHEL 10 must define default permissions for the system default profile. | the benchmark gives no command |
| 1.154 | RHEL-10-400335 RHEL 10 must enforce that all local initialization files configured by systemd-tmpfiles have mode "0600" or less permissive. | the benchmark gives no command |
| 1.158 | RHEL-10-400355 RHEL 10 must prevent device files from being interpreted on file systems that contain user home directories. | the benchmark gives no command |
| 1.159 | RHEL-10-400360 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on file systems that contain user home directories. | the benchmark gives no command |
| 1.160 | RHEL-10-400365 RHEL 10 must prevent code from being executed on file systems that contain user home directories. | the benchmark gives no command |
| 1.161 | RHEL-10-400400 RHEL 10 must mount "/var/log/audit" with the "nodev" option. | the benchmark gives no command |
| 1.162 | RHEL-10-400405 RHEL 10 must mount "/var/log/audit" with the "noexec" option. | the benchmark gives no command |
| 1.163 | RHEL-10-400410 RHEL 10 must mount "/var/log/audit" with the "nosuid" option. | the benchmark gives no command |
| 1.173 | RHEL-10-500035 RHEL 10 must take appropriate action when a critical audit processing failure occurs. | the benchmark gives no command |
| 1.176 | RHEL-10-500100 RHEL 10 must allocate audit record storage capacity to store at least one week's worth of audit records. | the benchmark gives no command |
| 1.238 | RHEL-10-600100 RHEL 10 must, for new users or password changes, have a 60-day maximum password lifetime restriction for user account passwords in "/etc/login.defs". | the benchmark gives no command |
| 1.240 | RHEL-10-600120 RHEL 10 must assign a home directory for local interactive user accounts upon creation. | the benchmark gives no command |
| 1.241 | RHEL-10-600130 RHEL 10 must not allow duplicate user IDs (UIDs) to exist for interactive users. | the benchmark gives no command |
| 1.243 | RHEL-10-600150 RHEL 10 must assign a primary group to all interactive users. | the benchmark gives no command |
| 1.245 | RHEL-10-600170 RHEL 10 must be configured so that all local interactive user initialization file executable search path statements do not contain statements that will reference a working directory other than user ... | the benchmark gives no command |
| 1.246 | RHEL-10-600180 RHEL 10 must assign a home directory to all local interactive users in the "/etc/passwd" file. | the benchmark gives no command |
| 1.248 | RHEL-10-600200 RHEL 10 must enforce a delay of at least four seconds between login prompts following a failed login attempt. | the benchmark gives no command |
| 1.249 | RHEL-10-600210 RHEL 10 must enforce a 24-hours minimum password lifetime restriction for passwords for new users or password changes in "/etc/login.defs". | the benchmark gives no command |
| 1.250 | RHEL-10-600220 RHEL 10 must enforce that passwords be created with a minimum of 15 characters. | the benchmark gives no command |
| 1.251 | RHEL-10-600230 RHEL 10 must enforce password complexity by requiring at least one special character to be used. | the benchmark gives no command |
| 1.252 | RHEL-10-600240 RHEL 10 must enforce password complexity by requiring that at least one lowercase character be used. | the benchmark gives no command |
| 1.253 | RHEL-10-600250 RHEL 10 must enforce password complexity by requiring that at least one uppercase character be used. | the benchmark gives no command |
| 1.254 | RHEL-10-600260 RHEL 10 must require the change of at least eight characters when passwords are changed. | the benchmark gives no command |
| 1.256 | RHEL-10-600280 RHEL 10 must require the maximum number of repeating characters of the same character class to be limited to four when passwords are changed. | the benchmark gives no command |
| 1.257 | RHEL-10-600290 RHEL 10 must require that the maximum number of repeating characters be limited to three when passwords are changed. | the benchmark gives no command |
| 1.258 | RHEL-10-600300 RHEL 10 must require the change of at least four character classes when passwords are changed. | the benchmark gives no command |
| 1.259 | RHEL-10-600310 RHEL 10 must enforce password complexity by requiring that at least one numeric character be used. | the benchmark gives no command |
| 1.260 | RHEL-10-600320 RHEL 10 must prevent the use of dictionary words for passwords. | the benchmark gives no command |
| 1.261 | RHEL-10-600400 RHEL 10 must allow only the root account to have unrestricted access to the system. | the benchmark gives no command |
| 1.262 | RHEL-10-600405 RHEL 10 must enforce password complexity rules for the "root" account. | the benchmark gives no command |
| 1.263 | RHEL-10-600410 RHEL 10 must automatically lock an account when three unsuccessful login attempts occur. | the benchmark gives no command |
| 1.267 | RHEL-10-600430 RHEL 10 must ensure account lockouts persist. | the benchmark gives no command |
| 1.271 | RHEL-10-600470 RHEL 10 must have a unique group ID (GID) for each group in "/etc/group". | the benchmark gives no command |
| 1.272 | RHEL-10-600475 RHEL 10 must limit the number of concurrent sessions to 10 for all accounts and/or account types. | the benchmark gives no command |
| 1.273 | RHEL-10-600485 RHEL 10 must ensure the password complexity module in the system-auth file is configured for three or fewer retries. | the benchmark gives no command |
| 1.275 | RHEL-10-600510 RHEL 10 must be configured to not bypass password requirements for privilege escalation. | the benchmark gives no command |
| 1.276 | RHEL-10-600520 RHEL 10 must restrict privilege elevation to authorized personnel. | the benchmark gives no command |
| 1.278 | RHEL-10-600540 RHEL 10 must require reauthentication when using the "sudo" command. | the benchmark gives no command |
| 1.279 | RHEL-10-600550 RHEL 10 must use the invoking user's password for privilege escalation when using "sudo". | the benchmark gives no command |
| 1.283 | RHEL-10-600620 RHEL 10 must ensure the password complexity module is enabled in the "password-auth" file. | the benchmark gives no command |
| 1.284 | RHEL-10-600630 RHEL 10 must ensure the password complexity module is enabled in the "system-auth" file. | the benchmark gives no command |
| 1.286 | RHEL-10-600650 RHEL 10 must ensure that the pam_unix.so module is configured in the password-auth file to use a FIPS 140-3-approved cryptographic hashing algorithm for system authentication. | the benchmark gives no command |
| 1.287 | RHEL-10-600700 RHEL 10 must be configured to use a sufficient number of hashing rounds for the shadow password suite. | the benchmark gives no command |
| 1.288 | RHEL-10-600710 RHEL 10 must be configured to use a FIPS 140-3-approved cryptographic hashing algorithm for system authentication by ensuring that the pam_unix.so module is configured in the "system-auth" file. | the benchmark gives no command |
| 1.289 | RHEL-10-600720 RHEL 10 must be configured so that password-auth uses a sufficient number of hashing rounds. | the benchmark gives no command |
| 1.290 | RHEL-10-600730 RHEL 10 must employ FIPS 140-3-approved cryptographic hashing algorithms for all stored passwords. | the benchmark gives no command |
| 1.291 | RHEL-10-600740 RHEL 10 must be configured to use the shadow file to store only encrypted representations of passwords. | the benchmark gives no command |
| 1.292 | RHEL-10-600750 RHEL 10 must be configured so that user and group account administration utilities are configured to store only encrypted representations of passwords. | the benchmark gives no command |
| 1.293 | RHEL-10-700010 RHEL 10 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a Secure Shell (SSH) login. | the benchmark gives no command |
| 1.296 | RHEL-10-700040 RHEL 10 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a command line user login. | the benchmark gives no command |
| 1.297 | RHEL-10-700100 RHEL 10 must prevent special devices on file systems that are imported via Network File System (NFS). | the benchmark gives no command |
| 1.298 | RHEL-10-700105 RHEL 10 must prevent code from being executed on file systems that are imported via Network File System (NFS). | the benchmark gives no command |
| 1.299 | RHEL-10-700110 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on file systems that are imported via Network File System (NFS). | the benchmark gives no command |
| 1.300 | RHEL-10-700115 RHEL 10 must be configured so that the Network File System (NFS) is configured to use RPCSEC_GSS. | the benchmark gives no command |
| 1.317 | RHEL-10-700200 RHEL 10 must prevent special devices on nonroot local partitions. | the benchmark gives no command |
| 1.318 | RHEL-10-700400 RHEL 10 must enable the SELinux targeted policy. | the benchmark gives no command |
| 1.320 | RHEL-10-700420 RHEL 10 must use a Linux Security Module configured to enforce limits on system services. | the benchmark gives no command |
| 1.363 | RHEL-10-700920 RHEL 10 must automatically exit interactive command shell user sessions after 15 minutes of inactivity. | the benchmark gives no command |
| 1.393 | RHEL-10-701220 RHEL 10 must enable certificate-based smart card authentication. | the benchmark gives no command |
| 1.398 | RHEL-10-701270 RHEL 10 must, for PKI-based authentication, validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. | the benchmark gives no command |
| 1.405 | RHEL-10-800040 RHEL 10 must securely compare internal information system clocks at least every 24 hours. | the benchmark gives no command |
| 1.408 | RHEL-10-800070 RHEL 10 must not have unauthorized IP tunnels configured. | the benchmark gives no command |
| 1.430 | RHEL-10-800290 RHEL 10 must protect against or limit the effects of denial-of-service (DoS) attacks by ensuring that rate-limiting measures on impacted network interfaces are implemented. | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
