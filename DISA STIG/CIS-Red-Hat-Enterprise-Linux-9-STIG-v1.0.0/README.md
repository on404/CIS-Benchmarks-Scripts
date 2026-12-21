# CIS Red Hat Enterprise Linux 9 STIG Benchmark v1.0.0

Working files for the CIS Red Hat Enterprise Linux 9 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Red_Hat_Enterprise_Linux_9_STIG_Benchmark_v1.0.0.xlsx` | All 452 recommendations with their audit and remediation details |
| `CIS_Red_Hat_Enterprise_Linux_9_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_red_hat_enterprise_linux_9_stig_v1.sh` | Shell script: 2 ready to run, 11 to review first |
| `cat2_red_hat_enterprise_linux_9_stig_v1.sh` | Shell script: 56 ready to run, 227 to review first |
| `cat3_red_hat_enterprise_linux_9_stig_v1.sh` | Shell script: 1 ready to run, 3 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 20 |
| CAT II | 418 |
| CAT III | 14 |

## Requirements

- Red Hat Enterprise Linux 9 STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_red_hat_enterprise_linux_9_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_red_hat_enterprise_linux_9_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_red_hat_enterprise_linux_9_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_red_hat_enterprise_linux_9_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_red_hat_enterprise_linux_9_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (241)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | RHEL-09-171011 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.3 | RHEL-09-211015 RHEL 9 vendor packaged system security patches and updates must be installed and up to date. (Manual) | CIS marks it as Manual |
| 1.5 | RHEL-09-211030 The graphical display manager must not be the default target on RHEL 9 unless approved. (Automated) | it turns off the graphical desktop |
| 1.8 | RHEL-09-211045 The systemd Ctrl-Alt-Delete burst key sequence in RHEL 9 must be disabled. (Automated) | it also needs file content or a setting that is not a command |
| 1.11 | RHEL-09-212010 RHEL 9 must require a boot loader superuser password. (Automated) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 1.12 | RHEL-09-212015 RHEL 9 must disable the ability of systemd to spawn an interactive boot process. (Automated) | a mistake can block sign-in or start-up |
| 1.13 | RHEL-09-212020 RHEL 9 must require a unique superusers name upon booting into single-user and maintenance modes. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 1.14 | RHEL-09-212025 RHEL 9 /boot/grub2/grub.cfg file must be group-owned by root. (Automated) | a mistake can block sign-in or start-up |
| 1.15 | RHEL-09-212030 RHEL 9 /boot/grub2/grub.cfg file must be owned by root. (Automated) | a mistake can block sign-in or start-up |
| 1.16 | RHEL-09-212035 RHEL 9 must disable virtual system calls. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.17 | RHEL-09-212040 RHEL 9 must clear the page allocator to prevent use-after-free attacks. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.18 | RHEL-09-212045 RHEL 9 must clear memory when it is freed to prevent use-after-free attacks. (Automated) | it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 1.19 | RHEL-09-212050 RHEL 9 must enable mitigations against processor-based vulnerabilities. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.20 | RHEL-09-212055 RHEL 9 must enable auditing of processes that start prior to the audit daemon. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.21 | RHEL-09-213010 RHEL 9 must restrict access to the kernel message buffer. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.22 | RHEL-09-213015 RHEL 9 must prevent kernel profiling by nonprivileged users. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.23 | RHEL-09-213020 RHEL 9 must prevent the loading of a new kernel for later execution. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.24 | RHEL-09-213025 RHEL 9 must restrict exposed kernel pointer addresses access. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.25 | RHEL-09-213030 RHEL 9 must enable kernel parameters to enforce discretionary access control on hardlinks. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.26 | RHEL-09-213035 RHEL 9 must enable kernel parameters to enforce discretionary access control on symlinks. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.27 | RHEL-09-213040 RHEL 9 must disable the kernel.core_pattern. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.33 | RHEL-09-213070 RHEL 9 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.34 | RHEL-09-213075 RHEL 9 must disable access to network bpf system call from nonprivileged processes. (Automated) | it also needs file content or a setting that is not a command |
| 1.35 | RHEL-09-213080 RHEL 9 must restrict usage of ptrace to descendant processes. (Automated) | it also needs file content or a setting that is not a command |
| 1.40 | RHEL-09-213105 RHEL 9 must disable the use of user namespaces. (Automated) | it also needs file content or a setting that is not a command |
| 1.41 | RHEL-09-213110 RHEL 9 must implement nonexecutable data to protect its memory from unauthorized code execution. (Automated) | a mistake can block sign-in or start-up |
| 1.43 | RHEL-09-214010 RHEL 9 must ensure cryptographic verification of vendor software packages. (Manual) | CIS marks it as Manual |
| 1.47 | RHEL-09-214030 RHEL 9 must be configured so that the cryptographic hashes of system files match vendor values. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 1.50 | RHEL-09-215015 RHEL 9 must not have a File Transfer Protocol (FTP) server package installed. (Automated) | it comes with an example to adapt; it removes software, so check that nothing needs it |
| 1.51 | RHEL-09-215020 RHEL 9 must not have the sendmail package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.52 | RHEL-09-215025 RHEL 9 must not have the nfs-utils package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.53 | RHEL-09-215030 RHEL 9 must not have the ypserv package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.54 | RHEL-09-215035 RHEL 9 must not have the rsh-server package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.55 | RHEL-09-215040 RHEL 9 must not have the telnet-server package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.56 | RHEL-09-215045 RHEL 9 must not have the gssproxy package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.57 | RHEL-09-215050 RHEL 9 must not have the iprutils package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.58 | RHEL-09-215055 RHEL 9 must not have the tuned package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.59 | RHEL-09-215060 RHEL 9 must not have a Trivial File Transfer Protocol (TFTP) server package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.60 | RHEL-09-215065 RHEL 9 must not have the quagga package installed. (Automated) | it removes software, so check that nothing needs it |
| 1.61 | RHEL-09-215070 A graphical display manager must not be installed on RHEL 9 unless approved. (Automated) | it removes software, so check that nothing needs it; it turns off the graphical desktop |
| 1.67 | RHEL-09-215100 RHEL 9 must have the crypto-policies package installed. (Automated) | it has alternatives or conditions |
| 1.69 | RHEL-09-215105 RHEL 9 must implement a FIPS 140-3 compliant systemwide cryptographic policy. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; it restarts the computer or removes data |
| 1.108 | RHEL-09-232010 RHEL 9 system commands must have mode 755 or less permissive. (Automated) | it has a placeholder to fill in |
| 1.109 | RHEL-09-232015 RHEL 9 library directories must have mode 755 or less permissive. (Automated) | it has a placeholder to fill in |
| 1.110 | RHEL-09-232020 RHEL 9 library files must have mode 755 or less permissive. (Automated) | it has a placeholder to fill in |
| 1.113 | RHEL-09-232035 RHEL 9 audit tools must have a mode of 0755 or less permissive. (Automated) | it has a placeholder to fill in |
| 1.114 | RHEL-09-232040 RHEL 9 permissions of cron configuration files and directories must not be modified from the operating system defaults. (Manual) | CIS marks it as Manual |
| 1.115 | RHEL-09-232045 All RHEL 9 local initialization files must have mode 0740 or less permissive. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it uses an example user name |
| 1.116 | RHEL-09-232050 All RHEL 9 local interactive user home directories must have mode 0750 or less permissive. (Manual) | CIS marks it as Manual; it uses an example user name; it comes with an example to adapt |
| 1.121 | RHEL-09-232075 RHEL 9 /etc/passwd file must have mode 0644 or less permissive to prevent unauthorized access. (Automated) | a mistake can block sign-in or start-up |
| 1.122 | RHEL-09-232080 RHEL 9 /etc/passwd- file must have mode 0644 or less permissive to prevent unauthorized access. (Automated) | a mistake can block sign-in or start-up |
| 1.134 | RHEL-09-232130 RHEL 9 /etc/passwd file must be owned by root. (Automated) | a mistake can block sign-in or start-up |
| 1.137 | RHEL-09-232145 RHEL 9 /etc/passwd- file must be group-owned by root. (Automated) | a mistake can block sign-in or start-up |
| 1.146 | RHEL-09-232190 RHEL 9 system commands must be owned by root. (Automated) | it has a placeholder to fill in |
| 1.147 | RHEL-09-232195 RHEL 9 system commands must be group-owned by root or a system account. (Automated) | it has a placeholder to fill in |
| 1.148 | RHEL-09-232200 RHEL 9 library files must be owned by root. (Automated) | it has a placeholder to fill in |
| 1.149 | RHEL-09-232205 RHEL 9 library files must be group-owned by root or a system account. (Automated) | it has a placeholder to fill in |
| 1.150 | RHEL-09-232210 RHEL 9 library directories must be owned by root. (Automated) | it has a placeholder to fill in |
| 1.151 | RHEL-09-232215 RHEL 9 library directories must be group-owned by root or a system account. (Automated) | it has a placeholder to fill in |
| 1.152 | RHEL-09-232220 RHEL 9 audit tools must be owned by root. (Automated) | it has a placeholder to fill in |
| 1.153 | RHEL-09-232225 RHEL 9 audit tools must be group-owned by root. (Automated) | it has a placeholder to fill in |
| 1.154 | RHEL-09-232230 RHEL 9 cron configuration files directory must be owned by root. (Automated) | it has a placeholder to fill in |
| 1.155 | RHEL-09-232235 RHEL 9 cron configuration files directory must be group-owned by root. (Automated) | it has a placeholder to fill in |
| 1.156 | RHEL-09-232240 All RHEL 9 world-writable directories must be owned by root, sys, bin, or an application user. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.157 | RHEL-09-232245 A sticky bit must be set on all RHEL 9 public directories. (Automated) | it has a placeholder to fill in |
| 1.158 | RHEL-09-232250 All RHEL 9 local files and directories must have a valid group owner. (Automated) | it has a placeholder to fill in |
| 1.159 | RHEL-09-232255 All RHEL 9 local files and directories must have a valid owner. (Automated) | it has a placeholder to fill in |
| 1.160 | RHEL-09-232260 RHEL 9 must be configured so that all system device files are correctly labeled to prevent unauthorized modification. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.163 | RHEL-09-251015 The firewalld service on RHEL 9 must be active. (Automated) | a firewall change can cut off remote access |
| 1.164 | RHEL-09-251020 A RHEL 9 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems. (Manual) | CIS marks it as Manual; it comes with an example to adapt; a firewall change can cut off remote access |
| 1.166 | RHEL-09-251035 RHEL 9 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments List ... (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 1.167 | RHEL-09-251040 RHEL 9 network interfaces must not be in promiscuous mode. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.168 | RHEL-09-251045 RHEL 9 must enable hardening for the Berkeley Packet Filter just-in-time compiler. (Automated) | it also needs file content or a setting that is not a command |
| 1.174 | RHEL-09-252035 RHEL 9 systems using Domain Name Servers (DNS) resolution must have at least two name servers configured. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited |
| 1.175 | RHEL-09-252040 RHEL 9 must configure a DNS processing mode in Network Manager. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.178 | RHEL-09-252060 RHEL 9 must forward mail from postmaster to the root account using a postfix alias. (Automated) | it also needs file content or a setting that is not a command |
| 1.179 | RHEL-09-252065 RHEL 9 libreswan package must be installed. (Automated) | it has alternatives or conditions |
| 1.180 | RHEL-09-252070 There must be no shosts.equiv files on RHEL 9. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.181 | RHEL-09-252075 There must be no .shosts files on RHEL 9. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.182 | RHEL-09-253010 RHEL 9 must be configured to use TCP syncookies. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.183 | RHEL-09-253015 RHEL 9 must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.184 | RHEL-09-253020 RHEL 9 must not forward Internet Protocol version 4 (IPv4) source-routed packets. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.185 | RHEL-09-253025 RHEL 9 must log IPv4 packets with impossible addresses. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.186 | RHEL-09-253030 RHEL 9 must log IPv4 packets with impossible addresses by default. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.187 | RHEL-09-253035 RHEL 9 must use reverse path filtering on all IPv4 interfaces. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.188 | RHEL-09-253040 RHEL 9 must prevent IPv4 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.189 | RHEL-09-253045 RHEL 9 must not forward IPv4 source-routed packets by default. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.190 | RHEL-09-253050 RHEL 9 must use a reverse-path filter for IPv4 network traffic when possible by default. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.191 | RHEL-09-253055 RHEL 9 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.192 | RHEL-09-253060 RHEL 9 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.193 | RHEL-09-253065 RHEL 9 must not send Internet Control Message Protocol (ICMP) redirects. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.194 | RHEL-09-253070 RHEL 9 must not allow interfaces to perform Internet Control Message Protocol (ICMP) redirects by default. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.195 | RHEL-09-253075 RHEL 9 must not enable IPv4 packet forwarding unless the system is a router. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.196 | RHEL-09-254010 RHEL 9 must not accept router advertisements on all IPv6 interfaces. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.197 | RHEL-09-254015 RHEL 9 must ignore IPv6 Internet Control Message Protocol (ICMP) redirect messages. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.198 | RHEL-09-254020 RHEL 9 must not forward IPv6 source-routed packets. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.199 | RHEL-09-254025 RHEL 9 must not enable IPv6 packet forwarding unless the system is a router. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.200 | RHEL-09-254030 RHEL 9 must not accept router advertisements on all IPv6 interfaces by default. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.201 | RHEL-09-254035 RHEL 9 must prevent IPv6 Internet Control Message Protocol (ICMP) redirect messages from being accepted. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.202 | RHEL-09-254040 RHEL 9 must not forward IPv6 source-routed packets by default. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.203 | RHEL-09-255010 All RHEL 9 networked systems must have SSH installed. (Automated) | it can cut off remote access |
| 1.205 | RHEL-09-255020 RHEL 9 must have the openssh-clients package installed. (Automated) | it can cut off remote access |
| 1.207 | RHEL-09-255030 RHEL 9 must log SSH connection attempts and failures to the server. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.208 | RHEL-09-255035 RHEL 9 SSHD must accept public key authentication. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.209 | RHEL-09-255040 RHEL 9 SSHD must not allow blank passwords. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.210 | RHEL-09-255045 RHEL 9 must not permit direct logons to the root account using remote access via SSH. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.211 | RHEL-09-255050 RHEL 9 must enable the Pluggable Authentication Module (PAM) interface for SSHD. (Automated) | it also needs file content or a setting that is not a command |
| 1.212 | RHEL-09-255055 RHEL 9 SSH daemon must be configured to use system-wide crypto policies (Automated) | it can cut off remote access |
| 1.213 | RHEL-09-255060 RHEL 9 must implement DOD-approved encryption ciphers to protect the confidentiality of SSH connections. (Automated) | it can cut off remote access |
| 1.214 | RHEL-09-255064 The RHEL 9 SSH client must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH client ... (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 1.215 | RHEL-09-255065 The RHEL 9 SSH server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server ... (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 1.216 | RHEL-09-255070 The RHEL 9 SSH client must be configured to use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of ... (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 1.217 | RHEL-09-255075 The RHEL 9 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server ... (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 1.218 | RHEL-09-255080 RHEL 9 must not allow a noncertificate trusted host SSH logon to the system. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.219 | RHEL-09-255085 RHEL 9 must not allow users to override SSH environment variables. (Automated) | it also needs file content or a setting that is not a command |
| 1.220 | RHEL-09-255090 RHEL 9 must force a frequent session key renegotiation for SSH connections to the server. (Automated) | it also needs file content or a setting that is not a command |
| 1.221 | RHEL-09-255095 RHEL 9 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated) | it also needs file content or a setting that is not a command |
| 1.222 | RHEL-09-255100 RHEL 9 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated) | it also needs file content or a setting that is not a command |
| 1.223 | RHEL-09-255105 RHEL 9 SSH server configuration file must be group-owned by root. (Automated) | a mistake can block sign-in or start-up |
| 1.224 | RHEL-09-255110 RHEL 9 SSH server configuration file must be owned by root. (Automated) | a mistake can block sign-in or start-up |
| 1.225 | RHEL-09-255115 RHEL 9 SSH server configuration files' permissions must not be modified. (Manual) | CIS marks it as Manual; it can cut off remote access |
| 1.228 | RHEL-09-255130 RHEL 9 SSH daemon must not allow compression or must only allow compression after successful authentication. (Automated) | it also needs file content or a setting that is not a command |
| 1.229 | RHEL-09-255135 RHEL 9 SSH daemon must not allow GSSAPI authentication. (Automated) | it also needs file content or a setting that is not a command |
| 1.230 | RHEL-09-255140 RHEL 9 SSH daemon must not allow Kerberos authentication. (Automated) | it also needs file content or a setting that is not a command |
| 1.231 | RHEL-09-255145 RHEL 9 SSH daemon must not allow rhosts authentication. (Automated) | it also needs file content or a setting that is not a command |
| 1.232 | RHEL-09-255150 RHEL 9 SSH daemon must not allow known hosts authentication. (Automated) | it also needs file content or a setting that is not a command |
| 1.233 | RHEL-09-255155 RHEL 9 SSH daemon must disable remote X connections for interactive users. (Automated) | it also needs file content or a setting that is not a command |
| 1.234 | RHEL-09-255160 RHEL 9 SSH daemon must perform strict mode checking of home directory configuration files. (Automated) | it also needs file content or a setting that is not a command |
| 1.235 | RHEL-09-255165 RHEL 9 SSH daemon must display the date and time of the last successful account logon upon an SSH logon. (Automated) | it also needs file content or a setting that is not a command |
| 1.236 | RHEL-09-255175 RHEL 9 SSH daemon must prevent remote hosts from connecting to the proxy display. (Automated) | it also needs file content or a setting that is not a command |
| 1.237 | RHEL-09-271010 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon. (Automated) | it also needs file content or a setting that is not a command |
| 1.238 | RHEL-09-271015 RHEL 9 must prevent a user from overriding the banner-message-enable setting for the graphical user interface. (Automated) | it also needs file content or a setting that is not a command |
| 1.239 | RHEL-09-271020 RHEL 9 must disable the graphical user interface automount function unless required. (Automated) | it also needs file content or a setting that is not a command |
| 1.240 | RHEL-09-271025 RHEL 9 must prevent a user from overriding the disabling of the graphical user interface automount function. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.241 | RHEL-09-271030 RHEL 9 must disable the graphical user interface autorun function unless required. (Automated) | it also needs file content or a setting that is not a command |
| 1.242 | RHEL-09-271035 RHEL 9 must prevent a user from overriding the disabling of the graphical user interface autorun function. (Automated) | it also needs file content or a setting that is not a command |
| 1.244 | RHEL-09-271045 RHEL 9 must be able to initiate directly a session lock for all connection types using smart card when the smart card is removed. (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 1.245 | RHEL-09-271050 RHEL 9 must prevent a user from overriding the disabling of the graphical user smart card removal action. (Automated) | it also needs file content or a setting that is not a command |
| 1.246 | RHEL-09-271055 RHEL 9 must enable a user session lock until that user re-establishes access using established identification and authentication procedures for graphical user sessions. (Automated) | part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt |
| 1.247 | RHEL-09-271060 RHEL 9 must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface. (Automated) | it also needs file content or a setting that is not a command |
| 1.248 | RHEL-09-271065 RHEL 9 must automatically lock graphical user sessions after 15 minutes of inactivity. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited |
| 1.249 | RHEL-09-271070 RHEL 9 must prevent a user from overriding the session idle-delay setting for the graphical user interface. (Automated) | it also needs file content or a setting that is not a command |
| 1.250 | RHEL-09-271075 RHEL 9 must initiate a session lock for graphical user interfaces when the screensaver is activated. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.251 | RHEL-09-271080 RHEL 9 must prevent a user from overriding the session lock-delay setting for the graphical user interface. (Automated) | it also needs file content or a setting that is not a command |
| 1.252 | RHEL-09-271085 RHEL 9 must conceal, via the session lock, information previously visible on the display with a publicly viewable image. (Automated) | it also needs file content or a setting that is not a command |
| 1.253 | RHEL-09-271090 RHEL 9 effective dconf policy must match the policy keyfiles. (Manual) | CIS marks it as Manual |
| 1.255 | RHEL-09-271100 RHEL 9 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface. (Automated) | it also needs file content or a setting that is not a command |
| 1.256 | RHEL-09-271105 RHEL 9 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot. (Manual) | CIS marks it as Manual |
| 1.257 | RHEL-09-271110 RHEL 9 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface. (Automated) | it also needs file content or a setting that is not a command |
| 1.258 | RHEL-09-271115 RHEL 9 must disable the user list at logon for graphical user interfaces. (Automated) | part of it is file content or output, not a command |
| 1.260 | RHEL-09-291015 RHEL 9 must have the USBGuard package installed. (Automated) | it can block keyboards and other USB devices |
| 1.261 | RHEL-09-291020 RHEL 9 must have the USBGuard package enabled. (Automated) | it can block keyboards and other USB devices |
| 1.263 | RHEL-09-291030 RHEL 9 must block unauthorized peripherals before establishing a connection. (Manual) | CIS marks it as Manual; it can block keyboards and other USB devices |
| 1.265 | RHEL-09-291040 RHEL 9 wireless network adapters must be disabled. (Automated) | it turns off Wi-Fi |
| 1.271 | RHEL-09-411035 RHEL 9 system accounts must not have an interactive login shell. (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.272 | RHEL-09-411040 RHEL 9 must automatically expire temporary accounts within 72 hours. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.277 | RHEL-09-411065 All RHEL 9 local interactive user home directories defined in the /etc/passwd file must exist. (Automated) | it uses an example user name |
| 1.278 | RHEL-09-411070 All RHEL 9 local interactive user home directories must be group-owned by the home directory owner's primary group. (Automated) | it uses an example user name |
| 1.280 | RHEL-09-411080 RHEL 9 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.281 | RHEL-09-411085 RHEL 9 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.282 | RHEL-09-411090 RHEL 9 must maintain an account lock until the locked account is released by an administrator. (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.283 | RHEL-09-411095 RHEL 9 must not have unauthorized accounts. (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it restarts the computer or removes data |
| 1.287 | RHEL-09-411115 Local RHEL 9 initialization files must not execute world-writable programs. (Automated) | it has a placeholder to fill in |
| 1.288 | RHEL-09-412035 RHEL 9 must automatically exit interactive command shell user sessions after 10 minutes of inactivity. (Automated) | a file has to be edited |
| 1.290 | RHEL-09-412045 RHEL 9 must log username information when unsuccessful logon attempts occur. (Automated) | it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.297 | RHEL-09-412080 RHEL 9 must terminate idle user sessions. (Automated) | it also needs file content or a setting that is not a command |
| 1.300 | RHEL-09-431016 RHEL 9 must elevate the SELinux context when an administrator calls the sudo command. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 1.301 | RHEL-09-431020 RHEL 9 must configure SELinux context type to allow the use of a nondefault faillock tally directory. (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 1.303 | RHEL-09-431030 RHEL 9 policycoreutils-python-utils package must be installed. (Automated) | it has alternatives or conditions |
| 1.307 | RHEL-09-432025 RHEL 9 must require users to reauthenticate for privilege escalation. (Automated) | a mistake can block sign-in or start-up |
| 1.309 | RHEL-09-432035 RHEL 9 must restrict the use of the "su" command. (Automated) | a mistake can block sign-in or start-up |
| 1.311 | RHEL-09-433015 RHEL 9 fapolicy module must be enabled. (Automated) | it blocks programs that are not on its list |
| 1.314 | RHEL-09-611025 RHEL 9 must not allow blank or null passwords. (Automated) | a mistake can block sign-in or start-up |
| 1.315 | RHEL-09-611030 RHEL 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/system-auth file. (Automated) | it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.316 | RHEL-09-611035 RHEL 9 must configure the use of the pam_faillock.so module in the /etc/pam.d/password-auth file. (Automated) | it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.325 | RHEL-09-611080 RHEL 9 passwords must have a 24 hours minimum password lifetime restriction in /etc/shadow. (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.326 | RHEL-09-611085 RHEL 9 must require users to provide a password for privilege escalation. (Automated) | a mistake can block sign-in or start-up |
| 1.338 | RHEL-09-611155 RHEL 9 must not have accounts configured with blank or null passwords. (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.339 | RHEL-09-611160 RHEL 9 must use the common access card (CAC) smart card driver. (Manual) | CIS marks it as Manual |
| 1.341 | RHEL-09-611170 RHEL 9 must implement certificate status checking for multifactor authentication. (Automated) | it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.345 | RHEL-09-611190 RHEL 9, for PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.349 | RHEL-09-631015 RHEL 9 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.351 | RHEL-09-651010 RHEL 9 must have the AIDE package installed. (Automated) | it also needs file content or a setting that is not a command |
| 1.352 | RHEL-09-651015 RHEL 9 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it uses a value that you have to set first |
| 1.360 | RHEL-09-652025 RHEL 9 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 1.361 | RHEL-09-652030 All RHEL 9 remote access methods must be monitored. (Automated) | it also needs file content or a setting that is not a command |
| 1.366 | RHEL-09-652060 RHEL 9 must use cron logging. (Automated) | it also needs file content or a setting that is not a command |
| 1.367 | RHEL-09-653010 RHEL 9 audit package must be installed. (Automated) | it has alternatives or conditions |
| 1.381 | RHEL-09-653080 RHEL 9 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated) | it uses a value that you have to set first |
| 1.383 | RHEL-09-653090 RHEL 9 audit logs file must have mode 0600 or less permissive to prevent unauthorized access to the audit log. (Automated) | it has a placeholder to fill in; it uses a value that you have to set first |
| 1.387 | RHEL-09-653110 RHEL 9 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Automated) | it has a placeholder to fill in |
| 1.389 | RHEL-09-653120 RHEL 9 must allocate an audit_backlog_limit of sufficient size to capture processes that start prior to the audit daemon. (Automated) | a mistake can block sign-in or start-up |
| 1.390 | RHEL-09-653125 RHEL 9 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) in the event of an audit processing failure. (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.392 | RHEL-09-654010 RHEL 9 must audit uses of the "execve" system call. (Automated) | it also needs file content or a setting that is not a command |
| 1.393 | RHEL-09-654015 RHEL 9 must audit all uses of the chmod, fchmod, and fchmodat system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.394 | RHEL-09-654020 RHEL 9 must audit all uses of the chown, fchown, fchownat, and lchown system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.395 | RHEL-09-654025 RHEL 9 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.396 | RHEL-09-654030 RHEL 9 must audit all uses of umount system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.397 | RHEL-09-654035 RHEL 9 must audit all uses of the chacl command. (Automated) | it also needs file content or a setting that is not a command |
| 1.398 | RHEL-09-654040 RHEL 9 must audit all uses of the setfacl command. (Automated) | it also needs file content or a setting that is not a command |
| 1.399 | RHEL-09-654045 RHEL 9 must audit all uses of the chcon command. (Automated) | it also needs file content or a setting that is not a command |
| 1.400 | RHEL-09-654050 RHEL 9 must audit all uses of the semanage command. (Automated) | it also needs file content or a setting that is not a command |
| 1.401 | RHEL-09-654055 RHEL 9 must audit all uses of the setfiles command. (Automated) | it also needs file content or a setting that is not a command |
| 1.402 | RHEL-09-654060 RHEL 9 must audit all uses of the setsebool command. (Automated) | it also needs file content or a setting that is not a command |
| 1.403 | RHEL-09-654065 RHEL 9 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.404 | RHEL-09-654070 RHEL 9 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.405 | RHEL-09-654075 RHEL 9 must audit all uses of the delete_module system call. (Automated) | it also needs file content or a setting that is not a command |
| 1.406 | RHEL-09-654080 RHEL 9 must audit all uses of the init_module and finit_module system calls. (Automated) | it also needs file content or a setting that is not a command |
| 1.407 | RHEL-09-654085 RHEL 9 must audit all uses of the chage command. (Automated) | it also needs file content or a setting that is not a command |
| 1.408 | RHEL-09-654090 RHEL 9 must audit all uses of the chsh command. (Automated) | it also needs file content or a setting that is not a command |
| 1.409 | RHEL-09-654095 RHEL 9 must audit all uses of the crontab command. (Automated) | it also needs file content or a setting that is not a command |
| 1.410 | RHEL-09-654100 RHEL 9 must audit all uses of the gpasswd command. (Automated) | it also needs file content or a setting that is not a command |
| 1.411 | RHEL-09-654105 RHEL 9 must audit all uses of the kmod command. (Automated) | it also needs file content or a setting that is not a command |
| 1.412 | RHEL-09-654110 RHEL 9 must audit all uses of the newgrp command. (Automated) | it also needs file content or a setting that is not a command |
| 1.413 | RHEL-09-654115 RHEL 9 must audit all uses of the pam_timestamp_check command. (Automated) | it also needs file content or a setting that is not a command |
| 1.414 | RHEL-09-654120 RHEL 9 must audit all uses of the passwd command. (Automated) | it also needs file content or a setting that is not a command |
| 1.415 | RHEL-09-654125 RHEL 9 must audit all uses of the postdrop command. (Automated) | it also needs file content or a setting that is not a command |
| 1.416 | RHEL-09-654130 RHEL 9 must audit all uses of the postqueue command. (Automated) | it also needs file content or a setting that is not a command |
| 1.417 | RHEL-09-654135 RHEL 9 must audit all uses of the ssh-agent command. (Automated) | it also needs file content or a setting that is not a command |
| 1.418 | RHEL-09-654140 RHEL 9 must audit all uses of the ssh-keysign command. (Automated) | it also needs file content or a setting that is not a command |
| 1.419 | RHEL-09-654145 RHEL 9 must audit all uses of the su command. (Automated) | it also needs file content or a setting that is not a command |
| 1.420 | RHEL-09-654150 RHEL 9 must audit all uses of the sudo command. (Automated) | it also needs file content or a setting that is not a command |
| 1.421 | RHEL-09-654155 RHEL 9 must audit all uses of the sudoedit command. (Automated) | it also needs file content or a setting that is not a command |
| 1.422 | RHEL-09-654160 RHEL 9 must audit all uses of the unix_chkpwd command. (Automated) | it also needs file content or a setting that is not a command |
| 1.423 | RHEL-09-654165 RHEL 9 must audit all uses of the unix_update command. (Automated) | it also needs file content or a setting that is not a command |
| 1.424 | RHEL-09-654170 RHEL 9 must audit all uses of the userhelper command. (Automated) | it also needs file content or a setting that is not a command |
| 1.425 | RHEL-09-654175 RHEL 9 must audit all uses of the usermod command. (Automated) | it also needs file content or a setting that is not a command |
| 1.426 | RHEL-09-654180 RHEL 9 must audit all uses of the mount command. (Automated) | it also needs file content or a setting that is not a command |
| 1.427 | RHEL-09-654185 Successful/unsuccessful uses of the init command in RHEL 9 must generate an audit record. (Automated) | it also needs file content or a setting that is not a command |
| 1.428 | RHEL-09-654190 Successful/unsuccessful uses of the poweroff command in RHEL 9 must generate an audit record. (Automated) | it also needs file content or a setting that is not a command |
| 1.429 | RHEL-09-654195 Successful/unsuccessful uses of the reboot command in RHEL 9 must generate an audit record. (Automated) | it also needs file content or a setting that is not a command |
| 1.430 | RHEL-09-654200 Successful/unsuccessful uses of the shutdown command in RHEL 9 must generate an audit record. (Automated) | it also needs file content or a setting that is not a command |
| 1.431 | RHEL-09-654205 Successful/unsuccessful uses of the umount system call in RHEL 9 must generate an audit record. (Automated) | it also needs file content or a setting that is not a command |
| 1.432 | RHEL-09-654210 Successful/unsuccessful uses of the umount2 system call in RHEL 9 must generate an audit record. (Automated) | it also needs file content or a setting that is not a command |
| 1.433 | RHEL-09-654215 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers. (Automated) | it also needs file content or a setting that is not a command |
| 1.434 | RHEL-09-654220 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.d/ directory. (Automated) | it also needs file content or a setting that is not a command |
| 1.440 | RHEL-09-654250 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock. (Automated) | it also needs file content or a setting that is not a command |
| 1.441 | RHEL-09-654255 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog. (Automated) | it also needs file content or a setting that is not a command |
| 1.446 | RHEL-09-671010 RHEL 9 must enable FIPS mode. (Automated) | FIPS mode can stop software and remote connections from working |
| 1.450 | RHEL-09-672020 RHEL 9 cryptographic policy must not be overridden. (Manual) | CIS marks it as Manual; part of it is file content or output, not a command |
| 1.451 | RHEL-09-672025 RHEL 9 must use mechanisms meeting the requirements of applicable federal laws, executive orders, directives, policies, regulations, standards, and guidance for authentication to a cryptographic ... (Manual) | CIS marks it as Manual |

## Not in the scripts (152)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.2 | RHEL-09-211010 RHEL 9 must be a vendor-supported release. (Manual) | the benchmark gives no command |
| 1.4 | RHEL-09-211020 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a command line user logon. (Manual) | the benchmark gives no command |
| 1.28 | RHEL-09-213045 RHEL 9 must be configured to disable the Asynchronous Transfer Mode kernel module. (Automated) | the benchmark gives no command |
| 1.29 | RHEL-09-213050 RHEL 9 must be configured to disable the Controller Area Network kernel module. (Automated) | the benchmark gives no command |
| 1.30 | RHEL-09-213055 RHEL 9 must be configured to disable the FireWire kernel module. (Automated) | the benchmark gives no command |
| 1.31 | RHEL-09-213060 RHEL 9 must disable the Stream Control Transmission Protocol (SCTP) kernel module. (Automated) | the benchmark gives no command |
| 1.32 | RHEL-09-213065 RHEL 9 must disable the Transparent Inter Process Communication (TIPC) kernel module. (Automated) | the benchmark gives no command |
| 1.36 | RHEL-09-213085 RHEL 9 must disable core dump backtraces. (Automated) | the benchmark gives no command |
| 1.37 | RHEL-09-213090 RHEL 9 must disable storing core dumps. (Automated) | the benchmark gives no command |
| 1.38 | RHEL-09-213095 RHEL 9 must disable core dumps for all users. (Automated) | the benchmark gives no command |
| 1.44 | RHEL-09-214015 RHEL 9 must check the GPG signature of software packages originating from external software repositories before installation. (Automated) | the benchmark gives no command |
| 1.45 | RHEL-09-214020 RHEL 9 must check the GPG signature of locally installed software packages before installation. (Automated) | the benchmark gives no command |
| 1.48 | RHEL-09-214035 RHEL 9 must remove all software components after updated versions have been installed. (Automated) | the benchmark gives no command |
| 1.70 | RHEL-09-231010 A separate RHEL 9 file system must be used for user home directories (such as /home or an equivalent). (Automated) | the benchmark gives no command |
| 1.71 | RHEL-09-231015 RHEL 9 must use a separate file system for /tmp. (Automated) | the benchmark gives no command |
| 1.72 | RHEL-09-231020 RHEL 9 must use a separate file system for /var. (Automated) | the benchmark gives no command |
| 1.73 | RHEL-09-231025 RHEL 9 must use a separate file system for /var/log. (Automated) | the benchmark gives no command |
| 1.74 | RHEL-09-231030 (Automated) | the benchmark gives no command |
| 1.75 | RHEL-09-231035 RHEL 9 must use a separate file system for /var/tmp. (Automated) | the benchmark gives no command |
| 1.77 | RHEL-09-231045 RHEL 9 must prevent device files from being interpreted on file systems that contain user home directories. (Automated) | the benchmark gives no command |
| 1.78 | RHEL-09-231050 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on file systems that contain user home directories. (Automated) | the benchmark gives no command |
| 1.79 | RHEL-09-231055 RHEL 9 must prevent code from being executed on file systems that contain user home directories. (Automated) | the benchmark gives no command |
| 1.80 | RHEL-09-231065 RHEL 9 must prevent special devices on file systems that are imported via Network File System (NFS). (Manual) | the benchmark gives no command |
| 1.81 | RHEL-09-231070 RHEL 9 must prevent code from being executed on file systems that are imported via Network File System (NFS). (Manual) | the benchmark gives no command |
| 1.82 | RHEL-09-231075 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on file systems that are imported via Network File System (NFS). (Manual) | the benchmark gives no command |
| 1.83 | RHEL-09-231080 RHEL 9 must prevent code from being executed on file systems that are used with removable media. (Manual) | the benchmark gives no command |
| 1.84 | RHEL-09-231085 RHEL 9 must prevent special devices on file systems that are used with removable media. (Manual) | the benchmark gives no command |
| 1.85 | RHEL-09-231090 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on file systems that are used with removable media. (Manual) | the benchmark gives no command |
| 1.86 | RHEL-09-231095 RHEL 9 must mount /boot with the nodev option. (Automated) | the benchmark gives no command |
| 1.87 | RHEL-09-231100 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on the /boot directory. (Automated) | the benchmark gives no command |
| 1.88 | RHEL-09-231105 RHEL 9 must prevent files with the setuid and setgid bit set from being executed on the /boot/efi directory. (Automated) | the benchmark gives no command |
| 1.89 | RHEL-09-231110 RHEL 9 must mount /dev/shm with the nodev option. (Automated) | the benchmark gives no command |
| 1.90 | RHEL-09-231115 RHEL 9 must mount /dev/shm with the noexec option. (Automated) | the benchmark gives no command |
| 1.91 | RHEL-09-231120 RHEL 9 must mount /dev/shm with the nosuid option. (Automated) | the benchmark gives no command |
| 1.92 | RHEL-09-231125 RHEL 9 must mount /tmp with the nodev option. (Automated) | the benchmark gives no command |
| 1.93 | RHEL-09-231130 RHEL 9 must mount /tmp with the noexec option. (Automated) | the benchmark gives no command |
| 1.94 | RHEL-09-231135 RHEL 9 must mount /tmp with the nosuid option. (Automated) | the benchmark gives no command |
| 1.95 | RHEL-09-231140 RHEL 9 must mount /var with the nodev option. (Automated) | the benchmark gives no command |
| 1.96 | RHEL-09-231145 RHEL 9 must mount /var/log with the nodev option. (Automated) | the benchmark gives no command |
| 1.97 | RHEL-09-231150 RHEL 9 must mount /var/log with the noexec option. (Automated) | the benchmark gives no command |
| 1.98 | RHEL-09-231155 RHEL 9 must mount /var/log with the nosuid option. (Automated) | the benchmark gives no command |
| 1.99 | RHEL-09-231160 (Automated) | the benchmark gives no command |
| 1.100 | RHEL-09-231165 RHEL 9 must mount /var/log/audit with the noexec option. (Automated) | the benchmark gives no command |
| 1.101 | RHEL-09-231170 RHEL 9 must mount /var/log/audit with the nosuid option. (Automated) | the benchmark gives no command |
| 1.102 | RHEL-09-231175 RHEL 9 must mount /var/tmp with the nodev option. (Automated) | the benchmark gives no command |
| 1.103 | RHEL-09-231180 RHEL 9 must mount /var/tmp with the noexec option. (Automated) | the benchmark gives no command |
| 1.104 | RHEL-09-231185 RHEL 9 must mount /var/tmp with the nosuid option. (Automated) | the benchmark gives no command |
| 1.105 | RHEL-09-231190 RHEL 9 local disk partitions must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information that requires at rest protection. (Manual) | the benchmark gives no command |
| 1.106 | RHEL-09-231195 RHEL 9 must disable mounting of cramfs. (Automated) | the benchmark gives no command |
| 1.107 | RHEL-09-231200 RHEL 9 must prevent special devices on non-root local partitions. (Manual) | the benchmark gives no command |
| 1.120 | RHEL-09-232070 RHEL 9 /etc/gshadow- file must have mode 0000 or less permissive to prevent unauthorized access. (Automated) | the benchmark gives no command |
| 1.132 | RHEL-09-232120 RHEL 9 /etc/gshadow- file must be owned by root. (Automated) | the benchmark gives no command |
| 1.133 | RHEL-09-232125 RHEL 9 /etc/gshadow- file must be group-owned by root. (Automated) | the benchmark gives no command |
| 1.135 | RHEL-09-232135 RHEL 9 /etc/passwd file must be group-owned by root. (Automated) | the benchmark gives no command |
| 1.136 | RHEL-09-232140 RHEL 9 /etc/passwd- file must be owned by root. (Automated) | the benchmark gives no command |
| 1.138 | RHEL-09-232150 RHEL 9 /etc/shadow file must be owned by root. (Automated) | the benchmark gives no command |
| 1.165 | RHEL-09-251030 RHEL 9 must protect against or limit the effects of denial-of-service (DoS) attacks by ensuring rate-limiting measures on impacted network interfaces are implemented. (Automated) | the benchmark gives no command |
| 1.171 | RHEL-09-252020 RHEL 9 must securely compare internal information system clocks at least every 24 hours. (Automated) | the benchmark gives no command |
| 1.172 | RHEL-09-252025 RHEL 9 must disable the chrony daemon from acting as a server. (Automated) | the benchmark gives no command |
| 1.173 | RHEL-09-252030 RHEL 9 must disable network management of the chrony daemon. (Automated) | the benchmark gives no command |
| 1.176 | RHEL-09-252045 RHEL 9 must not have unauthorized IP tunnels configured. (Automated) | the benchmark gives no command |
| 1.206 | RHEL-09-255025 RHEL 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a SSH logon. (Automated) | the benchmark gives no command |
| 1.243 | RHEL-09-271040 RHEL 9 must not allow unattended or automatic logon via the graphical user interface. (Automated) | the benchmark gives no command |
| 1.259 | RHEL-09-291010 RHEL 9 must be configured to disable USB mass storage. (Automated) | the benchmark gives no command |
| 1.262 | RHEL-09-291025 RHEL 9 must enable Linux audit logging for the USBGuard daemon. (Automated) | the benchmark gives no command |
| 1.264 | RHEL-09-291035 RHEL 9 Bluetooth must be disabled. (Automated) | the benchmark gives no command |
| 1.266 | RHEL-09-411010 RHEL 9 user account passwords for new users or password changes must have a 60-day maximum password lifetime restriction in /etc/login.defs. (Automated) | the benchmark gives no command |
| 1.267 | RHEL-09-411015 RHEL 9 user account passwords must have a 60-day maximum password lifetime restriction. (Automated) | the benchmark gives no command |
| 1.268 | RHEL-09-411020 All RHEL 9 local interactive user accounts must be assigned a home directory upon creation. (Automated) | the benchmark gives no command |
| 1.269 | RHEL-09-411025 RHEL 9 must set the umask value to 077 for all local interactive user accounts. (Manual) | the benchmark gives no command |
| 1.270 | RHEL-09-411030 RHEL 9 duplicate User IDs (UIDs) must not exist for interactive users. (Automated) | the benchmark gives no command |
| 1.273 | RHEL-09-411045 All RHEL 9 interactive users must have a primary group that exists. (Automated) | the benchmark gives no command |
| 1.275 | RHEL-09-411055 Executable search paths within the initialization files of all local interactive RHEL 9 users must only contain paths that resolve to the system default or the users home directory. (Automated) | the benchmark gives no command |
| 1.276 | RHEL-09-411060 All RHEL 9 local interactive users must have a home directory assigned in the /etc/passwd file. (Automated) | the benchmark gives no command |
| 1.279 | RHEL-09-411075 RHEL 9 must automatically lock an account when three unsuccessful logon attempts occur. (Automated) | the benchmark gives no command |
| 1.284 | RHEL-09-411100 The root account must be the only account having unrestricted access to RHEL 9 system. (Automated) | the benchmark gives no command |
| 1.285 | RHEL-09-411105 RHEL 9 must ensure account lockouts persist. (Automated) | the benchmark gives no command |
| 1.286 | RHEL-09-411110 RHEL 9 groups must have unique Group ID (GID). (Automated) | the benchmark gives no command |
| 1.289 | RHEL-09-412040 RHEL 9 must limit the number of concurrent sessions to ten for all accounts and/or account types. (Automated) | the benchmark gives no command |
| 1.291 | RHEL-09-412050 RHEL 9 must enforce a delay of at least four seconds between logon prompts following a failed logon attempt. (Automated) | the benchmark gives no command |
| 1.292 | RHEL-09-412055 RHEL 9 must define default permissions for the bash shell. (Automated) | the benchmark gives no command |
| 1.293 | RHEL-09-412060 RHEL 9 must define default permissions for the c shell. (Automated) | the benchmark gives no command |
| 1.294 | RHEL-09-412065 RHEL 9 must define default permissions for all authenticated users in such a way that the user can only read and modify their own files. (Automated) | the benchmark gives no command |
| 1.295 | RHEL-09-412070 RHEL 9 must define default permissions for the system default profile. (Automated) | the benchmark gives no command |
| 1.296 | RHEL-09-412075 RHEL 9 must display the date and time of the last successful account logon upon logon. (Automated) | the benchmark gives no command |
| 1.298 | RHEL-09-431010 RHEL 9 must use a Linux Security Module configured to enforce limits on system services. (Automated) | the benchmark gives no command |
| 1.299 | RHEL-09-431015 RHEL 9 must enable the SELinux targeted policy. (Automated) | the benchmark gives no command |
| 1.305 | RHEL-09-432015 RHEL 9 must require reauthentication when using the "sudo" command. (Automated) | the benchmark gives no command |
| 1.306 | RHEL-09-432020 RHEL 9 must use the invoking user's password for privilege escalation when using "sudo". (Manual) | the benchmark gives no command |
| 1.308 | RHEL-09-432030 RHEL 9 must restrict privilege elevation to authorized personnel. (Automated) | the benchmark gives no command |
| 1.312 | RHEL-09-433016 The RHEL 9 fapolicy module must be configured to employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual) | the benchmark gives no command |
| 1.313 | RHEL-09-611010 RHEL 9 must ensure the password complexity module in the system-auth file is configured for three retries or less. (Automated) | the benchmark gives no command |
| 1.317 | RHEL-09-611040 RHEL 9 must ensure the password complexity module is enabled in the password-auth file. (Automated) | the benchmark gives no command |
| 1.318 | RHEL-09-611045 RHEL 9 must ensure the password complexity module is enabled in the system-auth file. (Automated) | the benchmark gives no command |
| 1.319 | RHEL-09-611050 RHEL 9 password-auth must be configured to use a sufficient number of hashing rounds. (Automated) | the benchmark gives no command |
| 1.320 | RHEL-09-611055 RHEL 9 system-auth must be configured to use a sufficient number of hashing rounds. (Automated) | the benchmark gives no command |
| 1.321 | RHEL-09-611060 RHEL 9 must enforce password complexity rules for the root account. (Automated) | the benchmark gives no command |
| 1.322 | RHEL-09-611065 RHEL 9 must enforce password complexity by requiring that at least one lowercase character be used. (Automated) | the benchmark gives no command |
| 1.323 | RHEL-09-611070 RHEL 9 must enforce password complexity by requiring that at least one numeric character be used. (Automated) | the benchmark gives no command |
| 1.324 | RHEL-09-611075 RHEL 9 passwords for new users or password changes must have a 24 hours minimum password lifetime restriction in /etc/login.defs. (Automated) | the benchmark gives no command |
| 1.327 | RHEL-09-611090 RHEL 9 passwords must be created with a minimum of 15 characters. (Automated) | the benchmark gives no command |
| 1.328 | RHEL-09-611100 RHEL 9 must enforce password complexity by requiring that at least one special character be used. (Automated) | the benchmark gives no command |
| 1.329 | RHEL-09-611105 RHEL 9 must prevent the use of dictionary words for passwords. (Automated) | the benchmark gives no command |
| 1.330 | RHEL-09-611110 RHEL 9 must enforce password complexity by requiring that at least one uppercase character be used. (Automated) | the benchmark gives no command |
| 1.331 | RHEL-09-611115 RHEL 9 must require the change of at least eight characters when passwords are changed. (Automated) | the benchmark gives no command |
| 1.332 | RHEL-09-611120 RHEL 9 must require the maximum number of repeating characters of the same character class be limited to four when passwords are changed. (Automated) | the benchmark gives no command |
| 1.333 | RHEL-09-611125 RHEL 9 must require the maximum number of repeating characters be limited to three when passwords are changed. (Automated) | the benchmark gives no command |
| 1.334 | RHEL-09-611130 RHEL 9 must require the change of at least four character classes when passwords are changed. (Automated) | the benchmark gives no command |
| 1.335 | RHEL-09-611135 RHEL 9 must be configured so that user and group account administration utilities are configured to store only encrypted representations of passwords. (Automated) | the benchmark gives no command |
| 1.336 | RHEL-09-611140 RHEL 9 must be configured to use the shadow file to store only encrypted representations of passwords. (Automated) | the benchmark gives no command |
| 1.337 | RHEL-09-611145 RHEL 9 must not be configured to bypass password requirements for privilege escalation. (Automated) | the benchmark gives no command |
| 1.340 | RHEL-09-611165 RHEL 9 must enable certificate based smart card authentication. (Automated) | the benchmark gives no command |
| 1.346 | RHEL-09-611195 RHEL 9 must require authentication to access emergency mode. (Automated) | the benchmark gives no command |
| 1.347 | RHEL-09-611200 RHEL 9 must require authentication to access single-user mode. (Automated) | the benchmark gives no command |
| 1.348 | RHEL-09-631010 RHEL 9, for PKI-based authentication, must validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor. (Manual) | the benchmark gives no command |
| 1.350 | RHEL-09-631020 RHEL 9 must prohibit the use of cached authenticators after one day. (Manual) | the benchmark gives no command |
| 1.353 | RHEL-09-651020 RHEL 9 must use a file integrity tool that is configured to use FIPS 140-3-approved cryptographic hashes for validating file contents and directories. (Manual) | the benchmark gives no command |
| 1.354 | RHEL-09-651025 RHEL 9 must use cryptographic mechanisms to protect the integrity of audit tools. (Automated) | the benchmark gives no command |
| 1.355 | RHEL-09-651030 RHEL 9 must be configured so that the file integrity tool verifies Access Control Lists (ACLs). (Manual) | the benchmark gives no command |
| 1.356 | RHEL-09-651035 RHEL 9 must be configured so that the file integrity tool verifies extended attributes. (Manual) | the benchmark gives no command |
| 1.362 | RHEL-09-652040 RHEL 9 must authenticate the remote logging server for offloading audit logs via rsyslog. (Automated) | the benchmark gives no command |
| 1.363 | RHEL-09-652045 RHEL 9 must encrypt the transfer of audit records offloaded onto a different system or media from the system being audited via rsyslog. (Automated) | the benchmark gives no command |
| 1.364 | RHEL-09-652050 RHEL 9 must encrypt via the gtls driver the transfer of audit records offloaded onto a different system or media from the system being audited via rsyslog. (Automated) | the benchmark gives no command |
| 1.365 | RHEL-09-652055 RHEL 9 must be configured to forward audit records via TCP to a different system or media from the system being audited via rsyslog. (Manual) | the benchmark gives no command |
| 1.369 | RHEL-09-653020 RHEL 9 audit system must take appropriate action when an error writing to the audit storage volume occurs. (Automated) | the benchmark gives no command |
| 1.370 | RHEL-09-653025 RHEL 9 audit system must take appropriate action when the audit storage volume is full. (Automated) | the benchmark gives no command |
| 1.371 | RHEL-09-653030 RHEL 9 must allocate audit record storage capacity to store at least one week's worth of audit records. (Manual) | the benchmark gives no command |
| 1.372 | RHEL-09-653035 RHEL 9 must take action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity. (Automated) | the benchmark gives no command |
| 1.373 | RHEL-09-653040 RHEL 9 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume 75 percent utilization. (Automated) | the benchmark gives no command |
| 1.374 | RHEL-09-653045 RHEL 9 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity. (Automated) | the benchmark gives no command |
| 1.375 | RHEL-09-653050 RHEL 9 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity. (Automated) | the benchmark gives no command |
| 1.376 | RHEL-09-653055 RHEL 9 audit system must take appropriate action when the audit files have reached maximum size. (Automated) | the benchmark gives no command |
| 1.377 | RHEL-09-653060 RHEL 9 must label all offloaded audit logs before sending them to the central log server. (Automated) | the benchmark gives no command |
| 1.378 | RHEL-09-653065 RHEL 9 must take appropriate action when the internal event queue is full. (Automated) | the benchmark gives no command |
| 1.379 | RHEL-09-653070 RHEL 9 System Administrator (SA) and/or information system security officer (ISSO) (at a minimum) must be alerted of an audit processing failure event. (Automated) | the benchmark gives no command |
| 1.380 | RHEL-09-653075 RHEL 9 audit system must audit local events. (Automated) | the benchmark gives no command |
| 1.384 | RHEL-09-653095 RHEL 9 must periodically flush audit records to disk to prevent the loss of audit records. (Automated) | the benchmark gives no command |
| 1.385 | RHEL-09-653100 RHEL 9 must produce audit records containing information to establish the identity of any individual or process associated with the event. (Automated) | the benchmark gives no command |
| 1.386 | RHEL-09-653105 RHEL 9 must write audit records to disk. (Automated) | the benchmark gives no command |
| 1.435 | RHEL-09-654225 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated) | the benchmark gives no command |
| 1.436 | RHEL-09-654230 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated) | the benchmark gives no command |
| 1.437 | RHEL-09-654235 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated) | the benchmark gives no command |
| 1.438 | RHEL-09-654240 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated) | the benchmark gives no command |
| 1.439 | RHEL-09-654245 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated) | the benchmark gives no command |
| 1.442 | RHEL-09-654260 RHEL 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/tallylog. (Automated) | the benchmark gives no command |
| 1.443 | RHEL-09-654265 RHEL 9 must take appropriate action when a critical audit processing failure occurs. (Automated) | the benchmark gives no command |
| 1.444 | RHEL-09-654270 RHEL 9 audit system must protect logon UIDs from unauthorized change. (Automated) | the benchmark gives no command |
| 1.445 | RHEL-09-654275 RHEL 9 audit system must protect auditing rules from unauthorized change. (Automated) | the benchmark gives no command |
| 1.447 | RHEL-09-671015 RHEL 9 must employ FIPS 140-3 approved cryptographic hashing algorithms for all stored passwords. (Automated) | the benchmark gives no command |
| 1.448 | RHEL-09-671020 RHEL 9 IP tunnels must use FIPS 140-3 approved cryptographic algorithms. (Automated) | the benchmark gives no command |
| 1.449 | RHEL-09-671025 RHEL 9 pam_unix.so module must be configured in the password-auth file to use a FIPS 140-3 approved cryptographic hashing algorithm for system authentication. (Automated) | the benchmark gives no command |
| 1.452 | RHEL-09-672050 RHEL 9 must implement DOD-approved encryption in the bind package. (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
