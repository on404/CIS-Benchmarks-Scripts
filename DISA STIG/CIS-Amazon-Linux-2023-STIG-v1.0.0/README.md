# CIS Amazon Linux 2023 STIG Benchmark v1.0.0

Working files for the CIS Amazon Linux 2023 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Amazon_Linux_2023_STIG_Benchmark_v1.0.0.xlsx` | All 192 recommendations with their audit and remediation details |
| `CIS_Amazon_Linux_2023_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_amazon_linux_2023_stig_v1.sh` | Shell script: 1 ready to run, 5 to review first |
| `cat2_amazon_linux_2023_stig_v1.sh` | Shell script: 43 ready to run, 78 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 13 |
| CAT II | 176 |
| CAT III | 3 |

## Requirements

- Amazon Linux 2023 STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_amazon_linux_2023_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_amazon_linux_2023_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_amazon_linux_2023_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_amazon_linux_2023_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_amazon_linux_2023_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (83)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | AZLX-23-000110 Amazon Linux 2023 must ensure cryptographic verification of vendor software packages. (Manual) | CIS marks it as Manual |
| 1.8 | AZLX-23-000200 Amazon Linux 2023 must restrict access to the kernel message buffer. (Automated) | a file has to be edited |
| 1.9 | AZLX-23-000205 Amazon Linux 2023 must prevent kernel profiling by nonprivileged users. (Automated) | a file has to be edited |
| 1.10 | AZLX-23-000210 Amazon Linux 2023 must restrict exposed kernel pointer addresses access. (Automated) | a file has to be edited |
| 1.13 | AZLX-23-000225 Amazon Linux 2023 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Automated) | a file has to be edited |
| 1.14 | AZLX-23-000300 Amazon Linux 2023 must not have the vsftpd package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.15 | AZLX-23-000305 Amazon Linux 2023 must not have the sendmail package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.16 | AZLX-23-000310 Amazon Linux 2023 must not have the nfs-utils package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.17 | AZLX-23-000315 Amazon Linux 2023 must not have the telnet-server package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.18 | AZLX-23-000320 Amazon Linux 2023 must not have the gssproxy package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.22 | AZLX-23-001015 Amazon Linux 2023 must require users to reauthenticate for privilege escalation. (Automated) | a mistake can block sign-in or start-up |
| 1.23 | AZLX-23-001020 Amazon Linux 2023 must require users to provide a password for privilege escalation. (Automated) | a mistake can block sign-in or start-up |
| 1.24 | AZLX-23-001025 Amazon Linux 2023 must have the audit package installed. (Automated) | it has alternatives or conditions |
| 1.35 | AZLX-23-001080 Amazon Linux 2023 must have the firewalld servicew active. (Automated) | a firewall change can cut off remote access |
| 1.36 | AZLX-23-001085 Amazon Linux 2023 must be configured to disable nonessential capabilities. (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 1.45 | AZLX-23-001180 Amazon Linux 2023 must have SSH installed. (Automated) | it can cut off remote access |
| 1.48 | AZLX-23-001200 Amazon Linux 2023 SSH server must be configured to use systemwide crypto policies. (Automated) | it can cut off remote access |
| 1.51 | AZLX-23-001215 Amazon Linux 2023 SSH daemon must not allow Generic Security Service Application Program Interface (GSSAPI) authentication. (Automated) | it also needs file content or a setting that is not a command |
| 1.52 | AZLX-23-001220 Amazon Linux 2023 SSH daemon must not allow Kerberos authentication. (Automated) | it also needs file content or a setting that is not a command |
| 1.53 | AZLX-23-001225 Amazon Linux 2023 must force a frequent session key renegotiation for SSH connections to the server. (Automated) | it also needs file content or a setting that is not a command |
| 1.54 | AZLX-23-001230 Amazon Linux 2023 SSHD must accept public key authentication. (Automated) | it also needs file content or a setting that is not a command |
| 1.55 | AZLX-23-001235 Amazon Linux 2023 SSHD must not allow blank passwords. (Automated) | a file has to be edited |
| 1.56 | AZLX-23-001240 Amazon Linux 2023 must not permit direct logons to the root account using remote access via SSH. (Automated) | a file has to be edited |
| 1.57 | AZLX-23-001245 Amazon Linux 2023 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated) | it also needs file content or a setting that is not a command |
| 1.58 | AZLX-23-001250 Amazon Linux 2023 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated) | it also needs file content or a setting that is not a command |
| 1.59 | AZLX-23-001255 Amazon Linux 2023 must enable the Pluggable Authentication Module (PAM) interface for SSHD. (Automated) | a file has to be edited |
| 1.62 | AZLX-23-001270 Amazon Linux 2023 must implement a FIPS 140-2/140-3 compliant systemwide cryptographic policy. (Automated) | a file has to be edited; it restarts the computer or removes data |
| 1.64 | AZLX-23-001280 Amazon Linux 2023 must enable FIPS mode. (Automated) | FIPS mode can stop software and remote connections from working |
| 1.67 | AZLX-23-001295 Amazon Linux 2023 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual) | CIS marks it as Manual |
| 1.68 | AZLX-23-001300 Amazon Linux 2023 must implement certificate status checking for multifactor authentication. (Automated) | the next step depends on what the command shows |
| 1.71 | AZLX-23-001315 Amazon Linux 2023, for PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.88 | AZLX-23-002085 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers. (Automated) | it also needs file content or a setting that is not a command |
| 1.89 | AZLX-23-002090 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.d/ directory. (Automated) | it also needs file content or a setting that is not a command |
| 1.90 | AZLX-23-002095 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated) | it also needs file content or a setting that is not a command |
| 1.91 | AZLX-23-002100 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated) | it also needs file content or a setting that is not a command |
| 1.92 | AZLX-23-002105 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated) | it also needs file content or a setting that is not a command |
| 1.93 | AZLX-23-002110 Amazon Linux 2023 must audit uses of the "execve" system call. (Automated) | it also needs file content or a setting that is not a command |
| 1.94 | AZLX-23-002115 Amazon Linux 2023 must audit all uses of the chmod, fchmod, and fchmodat system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.95 | AZLX-23-002120 Amazon Linux 2023 must audit all uses of the chown, fchown, fchownat, and lchown system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.96 | AZLX-23-002125 Amazon Linux 2023 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.97 | AZLX-23-002130 Amazon Linux 2023 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.98 | AZLX-23-002135 Amazon Linux 2023 must audit all uses of the init_module and finit_module system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.99 | AZLX-23-002140 Amazon Linux 2023 must audit all uses of the create_module system call. (Automated) | it also needs file content or a setting that is not a command |
| 1.100 | AZLX-23-002145 Amazon Linux 2023 must audit all uses of the kmod command. (Automated) | it also needs file content or a setting that is not a command |
| 1.101 | AZLX-23-002150 Amazon Linux 2023 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.102 | AZLX-23-002155 Amazon Linux 2023 must audit all uses of the chcon command. (Automated) | it also needs file content or a setting that is not a command |
| 1.103 | AZLX-23-002160 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock. (Automated) | it also needs file content or a setting that is not a command |
| 1.104 | AZLX-23-002165 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog. (Automated) | it also needs file content or a setting that is not a command |
| 1.105 | AZLX-23-002175 Amazon Linux 2023 must audit all uses of the init command. (Automated) | it also needs file content or a setting that is not a command |
| 1.106 | AZLX-23-002180 Amazon Linux 2023 must audit all uses of the reboot command. (Automated) | it also needs file content or a setting that is not a command |
| 1.107 | AZLX-23-002185 Amazon Linux 2023 must audit all uses of the shutdown command. (Automated) | it also needs file content or a setting that is not a command |
| 1.108 | AZLX-23-002190 Amazon Linux 2023 audit tools must have a mode of "0755" or less permissive. (Automated) | it has a placeholder to fill in |
| 1.109 | AZLX-23-002195 Amazon Linux 2023 audit tools must be owned by root. (Automated) | it has a placeholder to fill in |
| 1.110 | AZLX-23-002200 Amazon Linux 2023 audit tools must be group-owned by root. (Automated) | it has a placeholder to fill in |
| 1.112 | AZLX-23-002210 Amazon Linux 2023 must audit all successful/unsuccessful uses of the chage command. (Automated) | it also needs file content or a setting that is not a command |
| 1.115 | AZLX-23-002225 Amazon Linux 2023 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated) | it uses a value that you have to set first |
| 1.117 | AZLX-23-002235 Amazon Linux 2023 audit logs file must have mode "0600" or less permissive to prevent unauthorized access to the audit log. (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 1.118 | AZLX-23-002240 Amazon Linux 2023 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Automated) | it has a placeholder to fill in |
| 1.119 | AZLX-23-002245 Amazon Linux 2023 must audit all uses of the sudo command. (Automated) | it also needs file content or a setting that is not a command |
| 1.120 | AZLX-23-002250 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated) | it also needs file content or a setting that is not a command |
| 1.121 | AZLX-23-002255 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated) | it also needs file content or a setting that is not a command |
| 1.123 | AZLX-23-002265 Amazon Linux 2023 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated) | it uses a value that you have to set first |
| 1.125 | AZLX-23-002275 Amazon Linux 2023 audit logs file must have mode "0600" or less permissive to prevent unauthorized access to the audit log. (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 1.126 | AZLX-23-002280 Amazon Linux 2023 library directories must be group-owned by root or a system account. (Automated) | it has a placeholder to fill in |
| 1.127 | AZLX-23-002285 Amazon Linux 2023 library directories must have mode "755" or less permissive. (Automated) | it has a placeholder to fill in |
| 1.131 | AZLX-23-002305 Amazon Linux 2023 library directories must be owned by root. (Automated) | it has a placeholder to fill in |
| 1.138 | AZLX-23-002345 Amazon Linux 2023 system commands must be owned by root. (Automated) | it has a placeholder to fill in |
| 1.139 | AZLX-23-002350 Amazon Linux 2023 system commands must be group-owned by root or a system account. (Automated) | it has a placeholder to fill in |
| 1.153 | AZLX-23-002415 Amazon Linux 2023 must automatically remove or disable temporary user accounts after 72 hours. (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 1.154 | AZLX-23-002420 Amazon Linux 2023 must automatically lock an account when three unsuccessful logon attempts occur. (Automated) | it also needs file content or a setting that is not a command |
| 1.155 | AZLX-23-002425 Amazon Linux 2023 must be able to enforce a 60-day maximum password lifetime restriction. (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.157 | AZLX-23-002435 Amazon Linux 2023 must automatically expire temporary accounts within 72 hours. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.158 | AZLX-23-002440 Amazon Linux 2023 must restrict the use of the "su" command. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 1.162 | AZLX-23-002460 Amazon Linux 2023 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Automated) | a file has to be edited; a mistake can block sign-in or start-up |
| 1.163 | AZLX-23-002465 Amazon Linux 2023 must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts in 15 minutes occur. (Automated) | a file has to be edited; a mistake can block sign-in or start-up |
| 1.164 | AZLX-23-002470 Amazon Linux 2023 must maintain an account lock until the locked account is released by an administrator. (Automated) | a file has to be edited; a mistake can block sign-in or start-up |
| 1.173 | AZLX-23-002510 Amazon Linux 2023 must terminate idle user sessions. (Automated) | it also needs file content or a setting that is not a command |
| 1.174 | AZLX-23-002515 Amazon Linux 2023 must enable auditing of processes that start prior to the audit daemon. (Automated) | a file has to be edited; a mistake can block sign-in or start-up |
| 1.175 | AZLX-23-002520 Amazon Linux 2023 must allocate an audit_backlog_limit of sufficient size to capture processes that start prior to the audit daemon. (Automated) | a mistake can block sign-in or start-up |
| 1.176 | AZLX-23-002535 Amazon Linux 2023 must enable discretionary access control on hardlinks. (Automated) | a file has to be edited |
| 1.177 | AZLX-23-002540 Amazon Linux 2023 must enable kernel parameters to enforce discretionary access control on symlinks. (Automated) | a file has to be edited |
| 1.182 | AZLX-23-002575 Amazon Linux 2023 must prevent the loading of a new kernel for later execution. (Automated) | a file has to be edited |
| 1.192 | AZLX-23-005000 Amazon Linux 2023 audit system must protect logon user identifiers (UIDs) from unauthorized change. (Automated) | it also needs file content or a setting that is not a command |

## Not in the scripts (65)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | AZLX-23-000100 Amazon Linux 2023 local disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at rest protection. (Manual) | the benchmark gives no command |
| 1.3 | AZLX-23-000115 Amazon Linux 2023 must check the GPG signature of locally installed software packages before installation. (Automated) | the benchmark gives no command |
| 1.4 | AZLX-23-000120 Amazon Linux 2023 must check the GPG signature of software packages originating from external software repositories before installation. (Automated) | the benchmark gives no command |
| 1.5 | AZLX-23-000125 Amazon Linux 2023 must have GPG signature verification enabled for all software repositories. (Automated) | the benchmark gives no command |
| 1.6 | AZLX-23-000130 Amazon Linux 2023 must be a vendor-supported release. (Manual) | the benchmark gives no command |
| 1.20 | AZLX-23-001005 Amazon Linux 2023 must not be configured to bypass password requirements for privilege escalation. (Automated) | the benchmark gives no command |
| 1.21 | AZLX-23-001010 Amazon Linux 2023 must require reauthentication when using the "sudo" command. (Automated) | the benchmark gives no command |
| 1.33 | AZLX-23-001070 Amazon Linux 2023 must use cryptographic mechanisms to protect the integrity of audit tools. (Automated) | the benchmark gives no command |
| 1.37 | AZLX-23-001090 Amazon Linux 2023 must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial-of-service (DoS) attacks. (Automated) | the benchmark gives no command |
| 1.60 | AZLX-23-001260 Amazon Linux 2023 must implement DOD-approved encryption in the OpenSSL package. (Automated) | the benchmark gives no command |
| 1.61 | AZLX-23-001265 Amazon Linux 2023 must implement DOD-approved TLS encryption in the OpenSSL package. (Automated) | the benchmark gives no command |
| 1.63 | AZLX-23-001275 Amazon Linux 2023 must implement DOD-approved encryption to protect the confidentiality of remote access sessions. (Automated) | the benchmark gives no command |
| 1.66 | AZLX-23-001290 Amazon Linux 2023 must enable certificate-based smart card authentication. (Automated) | the benchmark gives no command |
| 1.69 | AZLX-23-001305 Amazon Linux 2023 must prohibit the use of cached authenticators after one day. (Automated) | the benchmark gives no command |
| 1.70 | AZLX-23-001310 Amazon Linux 2023, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Manual) | the benchmark gives no command |
| 1.72 | AZLX-23-002000 Amazon Linux 2023 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system. (Manual) | the benchmark gives no command |
| 1.73 | AZLX-23-002005 Amazon Linux 2023 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a SSH logon. (Automated) | the benchmark gives no command |
| 1.74 | AZLX-23-002015 Amazon Linux 2023 must allocate audit record storage capacity to store at least one week's worth of audit records, when audit records are not immediately sent to a central audit record storage ... (Manual) | the benchmark gives no command |
| 1.75 | AZLX-23-002020 Amazon Linux 2023 must use a separate file system for the system audit data path. (Automated) | the benchmark gives no command |
| 1.76 | AZLX-23-002025 Amazon Linux 2023 must label all off-loaded audit logs before sending them to the central log server. (Automated) | the benchmark gives no command |
| 1.77 | AZLX-23-002030 Amazon Linux 2023 must take appropriate action when the internal event queue is full. (Automated) | the benchmark gives no command |
| 1.78 | AZLX-23-002035 Amazon Linux 2023 must take action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Automated) | the benchmark gives no command |
| 1.79 | AZLX-23-002040 Amazon Linux 2023 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume 75 percent utilization. (Automated) | the benchmark gives no command |
| 1.80 | AZLX-23-002045 Amazon Linux 2023 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity. (Automated) | the benchmark gives no command |
| 1.81 | AZLX-23-002050 Amazon Linux 2023 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity. (Automated) | the benchmark gives no command |
| 1.82 | AZLX-23-002055 Amazon Linux 2023 must immediately notify the system administrator (SA) and information system security officer (ISSO), at a minimum, of an audit processing failure event. (Automated) | the benchmark gives no command |
| 1.83 | AZLX-23-002060 Amazon Linux 2023 must be configured to off-load audit records onto a different system from the system being audited via syslog. (Automated) | the benchmark gives no command |
| 1.84 | AZLX-23-002065 Amazon Linux 2023 must authenticate the remote logging server for off-loading audit logs via rsyslog. (Automated) | the benchmark gives no command |
| 1.85 | AZLX-23-002070 Amazon Linux 2023 must encrypt the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog. (Automated) | the benchmark gives no command |
| 1.86 | AZLX-23-002075 Amazon Linux 2023 must encrypt via the gtls driver the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog. (Automated) | the benchmark gives no command |
| 1.87 | AZLX-23-002080 Amazon Linux 2023 must be configured to off-load audit records onto a different system from the system being audited via syslog. (Manual) | the benchmark gives no command |
| 1.113 | AZLX-23-002215 Amazon Linux 2023 must alert the information system security officer (ISSO) and system administrator (SA), at a minimum, in the event of an audit processing failure. (Automated) | the benchmark gives no command |
| 1.114 | AZLX-23-002220 Amazon Linux 2023 must off-load audit records onto a different system in the event the audit storage volume is full. (Automated) | the benchmark gives no command |
| 1.122 | AZLX-23-002260 Amazon Linux 2023 must produce audit records containing information to establish the identity of any individual or process associated with the event. (Automated) | the benchmark gives no command |
| 1.140 | AZLX-23-002355 Amazon Linux 2023 must enforce password complexity by requiring that at least one uppercase character be used. (Automated) | the benchmark gives no command |
| 1.141 | AZLX-23-002360 Amazon Linux 2023 must enforce password complexity by requiring that at least one lowercase character be used. (Automated) | the benchmark gives no command |
| 1.142 | AZLX-23-002365 Amazon Linux 2023 must enforce password complexity by requiring that at least one numeric character be used. (Automated) | the benchmark gives no command |
| 1.143 | AZLX-23-002370 Amazon Linux 2023 must require the change of at least 50 percent of the total number of characters when passwords are changed. (Automated) | the benchmark gives no command |
| 1.144 | AZLX-23-002375 Amazon Linux 2023 must enforce a minimum 15-character password length. (Automated) | the benchmark gives no command |
| 1.145 | AZLX-23-002380 Amazon Linux 2023 must enforce password complexity by requiring that at least one special character be used. (Automated) | the benchmark gives no command |
| 1.146 | AZLX-23-002385 Amazon Linux 2023 must enforce password complexity rules for the root account. (Automated) | the benchmark gives no command |
| 1.147 | AZLX-23-002390 Amazon Linux 2023 must prevent the use of dictionary words for passwords. (Automated) | the benchmark gives no command |
| 1.148 | AZLX-23-002395 Amazon Linux 2023 must limit the number of concurrent sessions to ten for all accounts and/or account types. (Automated) | the benchmark gives no command |
| 1.149 | AZLX-23-002396 Amazon Linux 2023 must automatically exit interactive command shell user sessions after 15 minutes of inactivity. (Automated) | the benchmark gives no command |
| 1.150 | AZLX-23-002400 Amazon Linux 2023 must enforce 24 hours/1 day as the minimum password lifetime. (Automated) | the benchmark gives no command |
| 1.151 | AZLX-23-002405 Amazon Linux 2023 must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Automated) | the benchmark gives no command |
| 1.152 | AZLX-23-002410 Amazon Linux 2023 must define default permissions for all authenticated users in such a way that the user can only read and modify their own files. (Automated) | the benchmark gives no command |
| 1.159 | AZLX-23-002445 Amazon Linux 2023 must enable the SELinux targeted policy. (Automated) | the benchmark gives no command |
| 1.160 | AZLX-23-002450 Amazon Linux 2023 must use a Linux Security Module configured to enforce limits on system services. (Automated) | the benchmark gives no command |
| 1.161 | AZLX-23-002455 Amazon Linux 2023 must automatically lock an account when three unsuccessful logon attempts occur. (Automated) | the benchmark gives no command |
| 1.165 | AZLX-23-002475 Amazon Linux 2023 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management Category Assurance ... (Manual) | the benchmark gives no command |
| 1.166 | AZLX-23-002480 Amazon Linux 2023 must insure all interactive users have a primary group that exists. (Automated) | the benchmark gives no command |
| 1.167 | AZLX-23-002485 Amazon Linux 2023 must ensure all interactive users have unique User IDs (UIDs). (Automated) | the benchmark gives no command |
| 1.168 | AZLX-23-002489 Amazon Linux 2023 must ensure the password complexity module is enabled in the password-auth file. (Automated) | the benchmark gives no command |
| 1.169 | AZLX-23-002490 Amazon Linux 2023 password-auth must be configured to use a sufficient number of hashing rounds. (Automated) | the benchmark gives no command |
| 1.170 | AZLX-23-002495 Amazon Linux 2023 system-auth must be configured to use a sufficient number of hashing rounds. (Automated) | the benchmark gives no command |
| 1.179 | AZLX-23-002560 Amazon Linux 2023 chrony must be configured with a maximum interval of 24 hours between requests sent to a USNO server or a time server designated for the appropriate DOD network. (Manual) | the benchmark gives no command |
| 1.180 | AZLX-23-002565 Amazon Linux 2023 must synchronize internal information system clocks to the authoritative time source at least every 24 hours. (Manual) | the benchmark gives no command |
| 1.183 | AZLX-23-002580 Amazon Linux 2023 must prevent files with the setuid and setgid bit set from being executed on the /boot/efi directory. (Automated) | the benchmark gives no command |
| 1.184 | AZLX-23-002590 Amazon Linux 2023 must mount /dev/shm with the nosuid option. (Automated) | the benchmark gives no command |
| 1.185 | AZLX-23-002585 Amazon Linux 2023 must mount /dev/shm with the nodev option. (Automated) | the benchmark gives no command |
| 1.188 | AZLX-23-002605 Amazon Linux 2023 must protect against or limit the effects of denial-of-service (DoS) attacks by ensuring rate-limiting measures are configured on impacted network interfaces. (Manual) | the benchmark gives no command |
| 1.189 | AZLX-23-002610 Amazon Linux 2023 must implement nonexecutable data to protect its memory from unauthorized code execution. (Automated) | the benchmark gives no command |
| 1.190 | AZLX-23-002615 Amazon Linux 2023 must remove all software components after updated versions have been installed. (Automated) | the benchmark gives no command |
| 1.191 | AZLX-23-002620 Amazon Linux 2023 must configure the use of the pam_faillock.so module in the /etc/pam.d/system-auth file. (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
