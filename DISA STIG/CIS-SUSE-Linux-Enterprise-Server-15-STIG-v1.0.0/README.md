# CIS SUSE Linux Enterprise Server 15 STIG Benchmark v1.0.0

Working files for the CIS SUSE Linux Enterprise Server 15 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_SUSE_Linux_Enterprise_Server_15_STIG_Benchmark_v1.0.0.xlsx` | All 215 recommendations with their audit and remediation details |
| `CIS_SUSE_Linux_Enterprise_Server_15_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_suse_linux_enterprise_server_15_stig_v1.sh` | Shell script: 0 ready to run, 9 to review first |
| `cat2_suse_linux_enterprise_server_15_stig_v1.sh` | Shell script: 0 ready to run, 102 to review first |
| `cat3_suse_linux_enterprise_server_15_stig_v1.sh` | Shell script: 0 ready to run, 12 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 20 |
| CAT II | 172 |
| CAT III | 23 |

## Requirements

- SUSE Linux Enterprise Server 15 STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_suse_linux_enterprise_server_15_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_suse_linux_enterprise_server_15_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_suse_linux_enterprise_server_15_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_suse_linux_enterprise_server_15_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_suse_linux_enterprise_server_15_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (123)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | SLES-15-010010 Vendor-packaged SUSE operating system security patches and updates must be installed and up to date. (Manual) | CIS marks it as Manual |
| 1.4 | SLES-15-010030 The SUSE operating system must not have the vsftpd package installed if not required for operational support. (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.5 | SLES-15-010040 The SUSE operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting access via SSH. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.7 | SLES-15-010080 The SUSE operating system must display a banner before granting local or remote access to the system via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.8 | SLES-15-010090 The SUSE operating system must display the approved Standard Mandatory DoD Notice before granting local or remote access to the system via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.11 | SLES-15-010110 The SUSE operating system must utilize vlock to allow for session locking. (Manual) | CIS marks it as Manual |
| 1.13 | SLES-15-010130 The SUSE operating system must initiate a session lock after a 10-minute period of inactivity. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.16 | SLES-15-010160 The SUSE operating system must implement DOD-approved encryption to protect the confidentiality of SSH remote connections. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.18 | SLES-15-010180 The SUSE operating system must not have the telnet-server package installed. (Manual) | CIS marks it as Manual; it removes software, so check that nothing needs it |
| 1.19 | SLES-15-010190 SUSE operating systems with a basic input/output system (BIOS) must require authentication upon booting into single-user and maintenance modes. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.20 | SLES-15-010200 SUSE operating systems with Unified Extensible Firmware Interface (UEFI) implemented must require authentication upon booting into single-user mode and maintenance. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.21 | SLES-15-010220 The SUSE operating system must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services as defined in the Ports, Protocols, and Services Management (PPSM) ... (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 1.23 | SLES-15-010240 The SUSE operating system must disable the file system automounter unless required. (Manual) | CIS marks it as Manual |
| 1.27 | SLES-15-010300 The sticky bit must be set on all SUSE operating system world-writable directories. (Manual) | CIS marks it as Manual |
| 1.28 | SLES-15-010310 The SUSE operating system must be configured to use TCP syncookies. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.29 | SLES-15-010320 The SUSE operating system for all network connections associated with SSH traffic must immediately terminate at the end of the session or after 10 minutes of inactivity. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.31 | SLES-15-010340 The SUSE operating system must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.33 | SLES-15-010351 The SUSE operating system library files must have mode 0755 or less permissive. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.34 | SLES-15-010352 The SUSE operating system library directories must have mode 0755 or less permissive. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.35 | SLES-15-010353 The SUSE operating system library files must be owned by root. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.36 | SLES-15-010354 The SUSE operating system library directories must be owned by root. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.37 | SLES-15-010355 The SUSE operating system library files must be group-owned by root. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.38 | SLES-15-010356 The SUSE operating system library directories must be group-owned by root. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.39 | SLES-15-010357 The SUSE operating system must have system commands set to a mode of 0755 or less permissive. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.40 | SLES-15-010358 The SUSE operating system must have directories that contain system commands set to a mode of 0755 or less permissive. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.41 | SLES-15-010359 The SUSE operating system must have system commands owned by root. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.42 | SLES-15-010360 The SUSE operating system must have directories that contain system commands owned by root. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.43 | SLES-15-010361 The SUSE operating system must have system commands group-owned by root or a system account. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.44 | SLES-15-010362 The SUSE operating system must have directories that contain system commands group-owned by root. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.45 | SLES-15-010370 The SUSE operating system must have a firewall system installed to immediately disconnect or disable remote access to the whole operating system. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a firewall change can cut off remote access |
| 1.46 | SLES-15-010375 The SUSE operating system must restrict access to the kernel message buffer. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.48 | SLES-15-010390 SUSE operating system AppArmor tool must be configured to control whitelisted applications and user home directory access control. (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.51 | SLES-15-010418 The SUSE operating system must be configured to allow sending email notifications of unauthorized configuration changes to designated personnel. (Manual) | CIS marks it as Manual |
| 1.52 | SLES-15-010419 The SUSE operating system must use a file integrity tool to verify correct operation of all security functions. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.53 | SLES-15-010420 Advanced Intrusion Detection Environment (AIDE) must verify the baseline SUSE operating system configuration at least weekly. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.56 | SLES-15-010460 The SUSE operating system must have the packages required for multifactor authentication to be installed. (Manual) | CIS marks it as Manual |
| 1.62 | SLES-15-010530 All networked SUSE operating systems must have and implement SSH to protect the confidentiality and integrity of transmitted and received information, as well as information during preparation for ... (Manual) | CIS marks it as Manual; it can cut off remote access |
| 1.63 | SLES-15-010540 The SUSE operating system must implement kptr-restrict to prevent the leaking of internal kernel addresses. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.64 | SLES-15-010550 Address space layout randomization (ASLR) must be implemented by the SUSE operating system to protect memory from unauthorized code execution. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.73 | SLES-15-020050 The SUSE operating system must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity after password expiration. (Manual) | CIS marks it as Manual |
| 1.78 | SLES-15-020091 The SUSE operating system must not have unnecessary account capabilities. (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 1.84 | SLES-15-020104 The SUSE operating system must not be configured to bypass password requirements for privilege escalation. (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 1.93 | SLES-15-020181 The SUSE operating system must not have accounts configured with blank or null passwords. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.103 | SLES-15-030000 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.104 | SLES-15-030010 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.105 | SLES-15-030020 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.106 | SLES-15-030030 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.107 | SLES-15-030040 The SUSE operating system must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.108 | SLES-15-030050 SUSE operating system audit records must contain information to establish what type of events occurred, the source of events, where events occurred, and the outcome of events. (Manual) | CIS marks it as Manual |
| 1.109 | SLES-15-030060 The SUSE operating system must generate audit records for all uses of the ssh-keysign command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.110 | SLES-15-030070 The SUSE operating system must generate audit records for all uses of the passwd command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.111 | SLES-15-030080 The SUSE operating system must generate audit records for all uses of the gpasswd command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.112 | SLES-15-030090 The SUSE operating system must generate audit records for all uses of the newgrp command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.113 | SLES-15-030100 The SUSE operating system must generate audit records for a uses of the chsh command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.114 | SLES-15-030110 The SUSE operating system must generate audit records for all uses of the unix_chkpwd or unix2_chkpwd commands. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.115 | SLES-15-030120 The SUSE operating system must generate audit records for all uses of the chage command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.116 | SLES-15-030130 The SUSE operating system must generate audit records for all uses of the crontab command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.117 | SLES-15-030140 The SUSE operating system must audit all uses of the sudoers file and all files in the /etc/sudoers.d/ directory. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.118 | SLES-15-030150 The SUSE operating system must generate audit records for all uses of the creat, open, openat, open_by_handle_at, truncate, and ftruncate system calls. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.119 | SLES-15-030190 The SUSE operating system must generate audit records for all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.120 | SLES-15-030250 The SUSE operating system must generate audit records for all uses of the chown, fchown, fchownat, and lchown system calls. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.121 | SLES-15-030290 The SUSE operating system must generate audit records for all uses of the chmod, fchmod, and fchmodat system calls. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.122 | SLES-15-030330 The SUSE operating system must generate audit records for all uses of the sudoedit command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.123 | SLES-15-030340 The SUSE operating system must generate audit records for all uses of the chfn command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.124 | SLES-15-030350 The SUSE operating system must generate audit records for all uses of the mount system call. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.125 | SLES-15-030360 The SUSE operating system must generate audit records for all uses of the umount system call. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.126 | SLES-15-030370 The SUSE operating system must generate audit records for all uses of the ssh-agent command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.127 | SLES-15-030380 The SUSE operating system must generate audit records for all uses of the insmod command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.128 | SLES-15-030390 The SUSE operating system must generate audit records for all uses of the rmmod command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.129 | SLES-15-030400 The SUSE operating system must generate audit records for all uses of the modprobe command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.130 | SLES-15-030410 The SUSE operating system must generate audit records for all uses of the kmod command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.131 | SLES-15-030420 The SUSE operating system must generate audit records for all uses of the chmod command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.132 | SLES-15-030430 The SUSE operating system must generate audit records for all uses of the setfacl command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.133 | SLES-15-030440 The SUSE operating system must generate audit records for all uses of the chacl command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.134 | SLES-15-030450 The SUSE operating system must generate audit records for all uses of the chcon command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.135 | SLES-15-030460 The SUSE operating system must generate audit records for all uses of the rm command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.136 | SLES-15-030470 The SUSE operating system must generate audit records for all modifications to the tallylog file must generate an audit record. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.137 | SLES-15-030480 The SUSE operating system must generate audit records for all modifications to the lastlog file. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.138 | SLES-15-030490 The SUSE operating system must generate audit records for all uses of the passmass command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.139 | SLES-15-030500 The SUSE operating system must generate audit records for all uses of the usermod command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.140 | SLES-15-030510 The SUSE operating system must generate audit records for all uses of the pam_timestamp_check command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.141 | SLES-15-030520 The SUSE operating system must generate audit records for all uses of the delete_module system call. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.142 | SLES-15-030530 The SUSE operating system must generate audit records for all uses of the init_module and finit_module system calls. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.143 | SLES-15-030550 The SUSE operating system must generate audit records for all uses of the su command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.144 | SLES-15-030560 The SUSE operating system must generate audit records for all uses of the sudo command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.150 | SLES-15-030630 The SUSE operating system file integrity tool must be configured to protect the integrity of the audit tools. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.151 | SLES-15-030640 The SUSE operating system must generate audit records for all uses of the privileged functions. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.152 | SLES-15-030650 The SUSE operating system must have the auditing package installed. (Manual) | CIS marks it as Manual |
| 1.153 | SLES-15-030670 The audit-audispd-plugins must be installed on the SUSE operating system. (Manual) | CIS marks it as Manual |
| 1.158 | SLES-15-030760 The SUSE operating system must generate audit records for the /run/utmp file. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.159 | SLES-15-030740 The SUSE operating system must generate audit records for all uses of the unlink, unlinkat, rename, renameat, and rmdir system calls. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.160 | SLES-15-030770 The SUSE operating system must generate audit records for the /var/log/wtmp file. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.161 | SLES-15-030780 The SUSE operating system must generate audit records for the /var/log/btmp file. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.165 | SLES-15-030820 The SUSE operating system must not disable syscall auditing. (Manual) | CIS marks it as Manual |
| 1.172 | SLES-15-040060 The SUSE operating system must disable the x86 Ctrl-Alt-Delete key sequence. (Manual) | CIS marks it as Manual |
| 1.173 | SLES-15-040061 The SUSE operating system must disable the x86 Ctrl-Alt-Delete key sequence for Graphical User Interfaces. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.174 | SLES-15-040062 The SUSE operating system must disable the systemd Ctrl-Alt-Delete burst key sequence. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.175 | SLES-15-040070 All SUSE operating system local interactive users must have a home directory assigned in the /etc/passwd file. (Manual) | CIS marks it as Manual; it uses an example user name; a mistake can block sign-in or start-up |
| 1.176 | SLES-15-040080 All SUSE operating system local interactive user home directories defined in the /etc/passwd file must exist. (Manual) | CIS marks it as Manual; it uses an example user name |
| 1.177 | SLES-15-040090 All SUSE operating system local interactive user home directories must have mode 0750 or less permissive. (Manual) | CIS marks it as Manual; it uses an example user name; it comes with an example to adapt |
| 1.178 | SLES-15-040100 All SUSE operating system local interactive user home directories must be group-owned by the home directory owner's primary group. (Manual) | CIS marks it as Manual; it uses an example user name |
| 1.179 | SLES-15-040110 All SUSE operating system local initialization files must have mode 0740 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name |
| 1.181 | SLES-15-040130 All SUSE operating system local initialization files must not execute world-writable programs. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.186 | SLES-15-040180 All SUSE operating system world-writable directories must be group-owned by root, sys, bin, or an application group. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.187 | SLES-15-040190 SUSE operating system kernel core dumps must be disabled unless needed. (Manual) | CIS marks it as Manual |
| 1.192 | SLES-15-040240 The SUSE operating system SSH daemon public host key files must have mode 0644 or less permissive. (Manual) | CIS marks it as Manual |
| 1.193 | SLES-15-040250 The SUSE operating system SSH daemon private host key files must have mode 0640 or less permissive. (Manual) | CIS marks it as Manual |
| 1.196 | SLES-15-040300 The SUSE operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.197 | SLES-15-040310 The SUSE operating system must not forward Internet Protocol version 6 (IPv6) source-routed packets. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.198 | SLES-15-040320 The SUSE operating system must not forward Internet Protocol version 4 (IPv4) source-routed packets by default. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.199 | SLES-15-040321 The SUSE operating system must not forward Internet Protocol version 6 (IPv6) source-routed packets by default. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.200 | SLES-15-040330 The SUSE operating system must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.201 | SLES-15-040340 The SUSE operating system must not allow interfaces to accept Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.202 | SLES-15-040341 The SUSE operating system must prevent Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.203 | SLES-15-040350 The SUSE operating system must not allow interfaces to accept Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.204 | SLES-15-040360 The SUSE operating system must not allow interfaces to send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages by default. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.205 | SLES-15-040370 The SUSE operating system must not send Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirects. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.206 | SLES-15-040380 The SUSE operating system must not be performing Internet Protocol version 4 (IPv4) packet forwarding unless the system is a router. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 1.207 | SLES-15-040381 The SUSE operating system must not be performing Internet Protocol version 6 (IPv6) packet forwarding unless the system is a router. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 1.208 | SLES-15-040382 The SUSE operating system must not be performing Internet Protocol version 6 (IPv6) packet forwarding by default unless the system is a router. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 1.210 | SLES-15-040400 All SUSE operating system files and directories must have a valid owner. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.211 | SLES-15-040410 All SUSE operating system files and directories must have a valid group owner. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.215 | SLES-15-040450 The SUSE operating system SSH server must be configured to use only FIPS-validated key exchange algorithms. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |

## Not in the scripts (92)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | SLES-15-010000 The SUSE operating system must be a vendor-supported release. (Manual) | the benchmark gives no command |
| 1.3 | SLES-15-010020 The SUSE operating system must display the Standard Mandatory DOD Notice and Consent Banner before granting access via local console. (Manual) | the benchmark gives no command |
| 1.6 | SLES-15-010050 The SUSE operating system must display the Standard Mandatory DoD Notice and Consent Banner until users acknowledge the usage conditions and take explicit actions to log on for further access to the ... (Manual) | the benchmark gives no command |
| 1.9 | SLES-15-010060 The SUSE operating system file /etc/gdm/banner must contain the Standard Mandatory DoD Notice and Consent banner text. (Manual) | the benchmark gives no command |
| 1.10 | SLES-15-010100 The SUSE operating system must be able to lock the graphical user interface (GUI). (Manual) | the benchmark gives no command |
| 1.12 | SLES-15-010120 The SUSE operating system must initiate a session lock after a 15-minute period of inactivity for the graphical user interface (GUI). (Manual) | the benchmark gives no command |
| 1.14 | SLES-15-010140 The SUSE operating system must conceal, via the session lock, information previously visible on the display with a publicly viewable image in the graphical user interface (GUI). (Manual) | the benchmark gives no command |
| 1.15 | SLES-15-010150 The SUSE operating system must log SSH connection attempts and failures to the server. (Manual) | the benchmark gives no command |
| 1.17 | SLES-15-010170 The SUSE operating system, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Manual) | the benchmark gives no command |
| 1.22 | SLES-15-010230 The SUSE operating system must not have duplicate User IDs (UIDs) for interactive users. (Manual) | the benchmark gives no command |
| 1.24 | SLES-15-010260 The SUSE operating system must employ FIPS 140-2 approved cryptographic hashing algorithm for system authentication (login.defs). (Manual) | the benchmark gives no command |
| 1.25 | SLES-15-010270 The SUSE operating system SSH daemon must be configured to only use Message Authentication Codes (MACs) employing FIPS 140-2 approved cryptographic hash algorithms. (Manual) | the benchmark gives no command |
| 1.26 | SLES-15-010280 The SUSE operating system SSH daemon must be configured with a timeout interval. (Manual) | the benchmark gives no command |
| 1.30 | SLES-15-010330 All SUSE operating system persistent disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at-rest protection. (Manual) | the benchmark gives no command |
| 1.32 | SLES-15-010350 The SUSE operating system must prevent unauthorized users from accessing system error messages. (Manual) | the benchmark gives no command |
| 1.47 | SLES-15-010380 The SUSE operating system wireless network adapters must be disabled unless approved and documented. (Manual) | the benchmark gives no command |
| 1.49 | SLES-15-010400 The SUSE operating system clock must, for networked systems, be synchronized to an authoritative DOD time source at least every 24 hours. (Manual) | the benchmark gives no command |
| 1.50 | SLES-15-010410 The SUSE operating system must be configured to use Coordinated Universal Time (UTC) or Greenwich Mean Time (GMT). (Manual) | the benchmark gives no command |
| 1.54 | SLES-15-010430 The SUSE operating system tool zypper must have gpgcheck enabled. (Manual) | the benchmark gives no command |
| 1.55 | SLES-15-010450 The SUSE operating system must reauthenticate users when changing authenticators, roles, or escalating privileges. (Manual) | the benchmark gives no command |
| 1.57 | SLES-15-010470 The SUSE operating system must implement certificate status checking for multifactor authentication. (Manual) | the benchmark gives no command |
| 1.58 | SLES-15-010480 The SUSE operating system must disable the USB mass storage kernel module. (Manual) | the benchmark gives no command |
| 1.59 | SLES-15-010490 If Network Security Services (NSS) is being used by the SUSE operating system it must prohibit the use of cached authentications after one day. (Manual) | the benchmark gives no command |
| 1.60 | SLES-15-010500 The SUSE operating system must configure the Linux Pluggable Authentication Modules (PAM) to prohibit the use of cached offline authentications after one day. (Manual) | the benchmark gives no command |
| 1.61 | SLES-15-010510 FIPS 140-2 mode must be enabled on the SUSE operating system. (Manual) | the benchmark gives no command |
| 1.65 | SLES-15-010560 The SUSE operating system must remove all outdated software components after updated versions have been installed. (Manual) | the benchmark gives no command |
| 1.66 | SLES-15-010570 The SUSE operating system must notify the System Administrator (SA) when Advanced Intrusion Detection Environment (AIDE) discovers anomalies in the operation of any security functions. (Manual) | the benchmark gives no command |
| 1.67 | SLES-15-010580 The SUSE operating system must off-load rsyslog messages for networked systems in real time and off-load standalone systems at least weekly. (Manual) | the benchmark gives no command |
| 1.68 | SLES-15-020000 The SUSE operating system must provision temporary accounts with an expiration date for 72 hours. (Manual) | the benchmark gives no command |
| 1.69 | SLES-15-020010 The SUSE operating system must lock an account after three consecutive invalid access attempts. (Manual) | the benchmark gives no command |
| 1.70 | SLES-15-020020 The SUSE operating system must limit the number of concurrent sessions to 10 for all accounts and/or account types. (Manual) | the benchmark gives no command |
| 1.71 | SLES-15-020030 The SUSE operating system must implement multifactor authentication for access to privileged accounts via pluggable authentication modules (PAM). (Manual) | the benchmark gives no command |
| 1.72 | SLES-15-020040 The SUSE operating system must deny direct logons to the root account using remote access via SSH. (Manual) | the benchmark gives no command |
| 1.74 | SLES-15-020060 The SUSE operating system must never automatically remove or disable emergency administrator accounts. (Manual) | the benchmark gives no command |
| 1.75 | SLES-15-020061 The SUSE operating system must automatically expire temporary accounts within 72 hours. (Manual) | the benchmark gives no command |
| 1.76 | SLES-15-020080 The SUSE operating system must display the date and time of the last successful account logon upon logon. (Manual) | the benchmark gives no command |
| 1.77 | SLES-15-020090 The SUSE operating system must not have unnecessary accounts. (Manual) | the benchmark gives no command |
| 1.79 | SLES-15-020099 The SUSE operating system must specify the default "include" directory for the /etc/sudoers file. (Manual) | the benchmark gives no command |
| 1.80 | SLES-15-020100 The SUSE operating system root account must be the only account with unrestricted access to the system. (Manual) | the benchmark gives no command |
| 1.81 | SLES-15-020101 The SUSE operating system must restrict privilege elevation to authorized personnel. (Manual) | the benchmark gives no command |
| 1.82 | SLES-15-020102 The SUSE operating system must require reauthentication when using the "sudo" command. (Manual) | the benchmark gives no command |
| 1.83 | SLES-15-020103 The SUSE operating system must use the invoking user's password for privilege escalation when using "sudo". (Manual) | the benchmark gives no command |
| 1.85 | SLES-15-020110 All SUSE operating system local interactive user accounts, upon creation, must be assigned a home directory. (Manual) | the benchmark gives no command |
| 1.86 | SLES-15-020120 The SUSE operating system must display the date and time of the last successful account logon upon an SSH logon. (Manual) | the benchmark gives no command |
| 1.87 | SLES-15-020130 The SUSE operating system must enforce passwords that contain at least one uppercase character. (Manual) | the benchmark gives no command |
| 1.88 | SLES-15-020140 The SUSE operating system must enforce passwords that contain at least one lowercase character. (Manual) | the benchmark gives no command |
| 1.89 | SLES-15-020150 The SUSE operating system must enforce passwords that contain at least one numeric character. (Manual) | the benchmark gives no command |
| 1.90 | SLES-15-020160 The SUSE operating system must require the change of at least eight of the total number of characters when passwords are changed. (Manual) | the benchmark gives no command |
| 1.91 | SLES-15-020170 The SUSE operating system must configure the Linux Pluggable Authentication Modules (PAM) to only store encrypted representations of passwords. (Manual) | the benchmark gives no command |
| 1.92 | SLES-15-020180 The SUSE operating system must employ FIPS 140-2-approved cryptographic hashing algorithms for all stored passwords. (Manual) | the benchmark gives no command |
| 1.94 | SLES-15-020190 The SUSE operating system must employ FIPS 140-3 approved cryptographic hashing algorithms for all stored passwords. (Manual) | the benchmark gives no command |
| 1.95 | SLES-15-020200 The SUSE operating system must be configured to create or update passwords with a minimum lifetime of 24 hours (one day). (Manual) | the benchmark gives no command |
| 1.96 | SLES-15-020210 The SUSE operating system must employ user passwords with a minimum lifetime of 24 hours (one day). (Manual) | the benchmark gives no command |
| 1.97 | SLES-15-020220 The SUSE operating system must be configured to create or update passwords with a maximum lifetime of 60 days. (Manual) | the benchmark gives no command |
| 1.98 | SLES-15-020230 The SUSE operating system must employ user passwords with a maximum lifetime of 60 days. (Manual) | the benchmark gives no command |
| 1.99 | SLES-15-020260 The SUSE operating system must employ passwords with a minimum of 15 characters. (Manual) | the benchmark gives no command |
| 1.100 | SLES-15-020270 The SUSE operating system must enforce passwords that contain at least one special character. (Manual) | the benchmark gives no command |
| 1.101 | SLES-15-020290 The SUSE operating system must prevent the use of dictionary words for passwords. (Manual) | the benchmark gives no command |
| 1.102 | SLES-15-020300 The SUSE operating system must not be configured to allow blank or null passwords. (Manual) | the benchmark gives no command |
| 1.145 | SLES-15-030570 The Information System Security Officer (ISSO) and System Administrator (SA), at a minimum, must be alerted of a SUSE operating system audit processing failure event. (Manual) | the benchmark gives no command |
| 1.146 | SLES-15-030580 The Information System Security Officer (ISSO) and System Administrator (SA), at a minimum, must have mail aliases to be notified of a SUSE operating system audit processing failure. (Manual) | the benchmark gives no command |
| 1.147 | SLES-15-030590 The SUSE operating system audit system must take appropriate action when the audit storage volume is full. (Manual) | the benchmark gives no command |
| 1.148 | SLES-15-030600 The SUSE operating system must protect audit rules from unauthorized modification. (Manual) | the benchmark gives no command |
| 1.149 | SLES-15-030620 The SUSE operating system audit tools must have the proper permissions configured to protect against unauthorized access. (Manual) | the benchmark gives no command |
| 1.154 | SLES-15-030680 The SUSE operating system audit event multiplexor must be configured to use Kerberos. (Manual) | the benchmark gives no command |
| 1.155 | SLES-15-030660 The SUSE operating system must allocate audit record storage capacity to store at least one week of audit records when audit records are not immediately sent to a central audit record storage facility (Manual) | the benchmark gives no command |
| 1.156 | SLES-15-030690 Audispd must off-load audit records onto a different system or media from the SUSE operating system being audited. (Manual) | the benchmark gives no command |
| 1.157 | SLES-15-030700 The SUSE operating system auditd service must notify the System Administrator (SA) and Information System Security Officer (ISSO) immediately when audit storage capacity is 75 percent full. (Manual) | the benchmark gives no command |
| 1.162 | SLES-15-030790 The SUSE operating system must off-load audit records onto a different system or media from the system being audited. (Manual) | the benchmark gives no command |
| 1.163 | SLES-15-030800 Audispd must take appropriate action when the SUSE operating system audit storage is full. (Manual) | the benchmark gives no command |
| 1.164 | SLES-15-030810 The SUSE operating system must use a separate file system for the system audit data path. (Manual) | the benchmark gives no command |
| 1.166 | SLES-15-040000 The SUSE operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Manual) | the benchmark gives no command |
| 1.167 | SLES-15-040010 The SUSE operating system must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Manual) | the benchmark gives no command |
| 1.168 | SLES-15-040020 There must be no .shosts files on the SUSE operating system. (Manual) | the benchmark gives no command |
| 1.169 | SLES-15-040030 There must be no shosts.equiv files on the SUSE operating system. (Manual) | the benchmark gives no command |
| 1.170 | SLES-15-040040 The SUSE operating system file integrity tool must be configured to verify Access Control Lists (ACLs). (Manual) | the benchmark gives no command |
| 1.171 | SLES-15-040050 The SUSE operating system file integrity tool must be configured to verify extended attributes. (Manual) | the benchmark gives no command |
| 1.180 | SLES-15-040120 All SUSE operating system local interactive user initialization files executable search paths must contain only paths that resolve to the users home directory. (Manual) | the benchmark gives no command |
| 1.182 | SLES-15-040140 SUSE operating system file systems that contain user home directories must be mounted to prevent files with the setuid and setgid bit set from being executed. (Manual) | the benchmark gives no command |
| 1.183 | SLES-15-040150 SUSE operating system file systems that are used with removable media must be mounted to prevent files with the setuid and setgid bit set from being executed. (Manual) | the benchmark gives no command |
| 1.184 | SLES-15-040160 SUSE operating system file systems that are being imported via Network File System (NFS) must be mounted to prevent files with the setuid and setgid bit set from being executed. (Manual) | the benchmark gives no command |
| 1.185 | SLES-15-040170 SUSE operating system file systems that are being imported via Network File System (NFS) must be mounted to prevent binary files from being executed. (Manual) | the benchmark gives no command |
| 1.188 | SLES-15-040200 A separate file system must be used for SUSE operating system user home directories (such as /home or an equivalent). (Manual) | the benchmark gives no command |
| 1.189 | SLES-15-040210 The SUSE operating system must use a separate file system for /var. (Manual) | the benchmark gives no command |
| 1.190 | SLES-15-040220 The SUSE operating system must be configured to not overwrite Pluggable Authentication Modules (PAM) configuration on package changes. (Manual) | the benchmark gives no command |
| 1.191 | SLES-15-040230 The SUSE operating system SSH daemon must be configured to not allow authentication using known hosts authentication. (Manual) | the benchmark gives no command |
| 1.194 | SLES-15-040260 The SUSE operating system SSH daemon must perform strict mode checking of home directory configuration files. (Manual) | the benchmark gives no command |
| 1.195 | SLES-15-040290 The SUSE operating system SSH daemon must disable forwarded remote X connections for interactive users, unless to fulfill documented and validated mission requirements. (Manual) | the benchmark gives no command |
| 1.209 | SLES-15-040390 The SUSE operating system must not have network interfaces in promiscuous mode unless approved and documented. (Manual) | the benchmark gives no command |
| 1.212 | SLES-15-040420 The SUSE operating system default permissions must be defined in such a way that all authenticated users can only read and modify their own files. (Manual) | the benchmark gives no command |
| 1.213 | SLES-15-040430 The SUSE operating system must not allow unattended or automatic logon via the graphical user interface (GUI). (Manual) | the benchmark gives no command |
| 1.214 | SLES-15-040440 The SUSE operating system must not allow unattended or automatic logon via SSH. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
