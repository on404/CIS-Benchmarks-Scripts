# CIS Red Hat Enterprise Linux 8 STIG Benchmark v2.0.0

Working files for the CIS Red Hat Enterprise Linux 8 STIG Benchmark v2.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Red_Hat_Enterprise_Linux_8_STIG_Benchmark_v2.0.0.xlsx` | All 556 recommendations with their audit and remediation details |
| `CIS_Red_Hat_Enterprise_Linux_8_STIG_Benchmark_v2.0.0.json` | The same recommendations as JSON |
| `l1_red_hat_enterprise_linux_8_stig_v2.sh` | Shell script: 33 ready to run, 163 to review first |
| `l2_red_hat_enterprise_linux_8_stig_v2.sh` | Shell script: 12 ready to run, 43 to review first |
| `stig_red_hat_enterprise_linux_8_stig_v2.sh` | Shell script: 32 ready to run, 127 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 174 |
| L1 Server , L1 Workstation , STIG | 56 |
| L1 Server , L2 Workstation | 4 |
| L1 Server , L2 Workstation , STIG | 2 |
| L1 Server , STIG | 1 |
| L1 Workstation , L2 Server | 1 |
| L1 Workstation , L2 Server , STIG | 1 |
| L2 | 33 |
| L2 Server , L2 Workstation , STIG | 27 |
| L2 Server , STIG | 1 |
| STIG | 256 |

## Requirements

- Red Hat Enterprise Linux 8 STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_red_hat_enterprise_linux_8_stig_v2.sh --show                 # list the settings and their commands
sudo ./l1_red_hat_enterprise_linux_8_stig_v2.sh --apply           # run the ready settings
sudo ./l1_red_hat_enterprise_linux_8_stig_v2.sh --apply --only ID # run one setting, also a review one
./l1_red_hat_enterprise_linux_8_stig_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_red_hat_enterprise_linux_8_stig_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (327)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure cramfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.2 | Ensure freevxfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.3 | Ensure hfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.4 | Ensure hfsplus kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.5 | Ensure jffs2 kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.6 | Ensure overlayfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.7 | Ensure squashfs kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.8 | Ensure udf kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.9 | Ensure usb-storage kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 1.1.1.10 | Ensure unused filesystems kernel modules are not available (Manual) | CIS marks it as Manual; a long script had wrapped lines; it has alternatives or conditions; it comes with an example to adapt |
| 1.1.2.1.1 | Ensure /tmp is a separate partition (Automated) | it also needs file content or a setting that is not a command |
| 1.1.2.1.2 | Ensure nodev option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.3 | Ensure nosuid option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.1.4 | Ensure noexec option set on /tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.2 | Ensure nodev option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.3 | Ensure nosuid option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.2.4 | Ensure noexec option set on /dev/shm partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.3.2 | Ensure nodev option set on /home partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.3.3 | Ensure nosuid option set on /home partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.4.2 | Ensure nodev option set on /var partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.4.3 | Ensure nosuid option set on /var partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.2 | Ensure nodev option set on /var/tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.3 | Ensure nosuid option set on /var/tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.5.4 | Ensure noexec option set on /var/tmp partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.2 | Ensure nodev option set on /var/log partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.3 | Ensure nosuid option set on /var/log partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.6.4 | Ensure noexec option set on /var/log partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.2 | Ensure nodev option set on /var/log/audit partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.3 | Ensure nosuid option set on /var/log/audit partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.1.2.7.4 | Ensure noexec option set on /var/log/audit partition (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.2.1.2 | Ensure gpgcheck is globally activated (Automated) | the next step depends on what the command shows; it comes with an example to adapt |
| 1.2.1.6 | Ensure cryptographic verification of vendor software packages (Manual) | CIS marks it as Manual |
| 1.2.2.1 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.2.2.2 | Ensure vendor packaged system security patches and updates are installed (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.2.2.3 | Ensure Operating System is a vendor-supported release (Manual) | CIS marks it as Manual |
| 1.3.1.2 | Ensure SELinux is not disabled in bootloader configuration (Automated) | it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up |
| 1.3.1.4 | Ensure the SELinux mode is not disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.3.1.5 | Ensure the SELinux mode is enforcing (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 1.3.1.6 | Ensure no unconfined services exist (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt |
| 1.3.1.7 | Ensure the MCS Translation Service (mcstrans) is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.3.1.9 | Ensure SETroubleshoot is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.3.1.10 | Ensure SELinux prevents nonprivileged users from executing privileged functions (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 1.4.1 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 1.4.2 | Ensure access to bootloader config is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 1.4.5 | Ensure a unique name is set as the superusers account (BIOS) (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.4.6 | Ensure a unique name is set as the superusers account (UEFI) (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.4.7 | Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed seven times within two seconds (Automated) | it also needs file content or a setting that is not a command |
| 1.4.8 | Ensure GRUB 2 is configured to enable page poisoning to mitigate use-after-free vulnerabilities (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.4.9 | Ensure GRUB 2 is configured to enable poisoning of SLUB/SLAB objects to mitigate use-after-free vulnerabilities (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.4.10 | Ensure GRUB 2 is configured to disable vsyscalls (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.5.1 | Ensure address space layout randomization is enabled (Automated) | part of it is file content or output, not a command |
| 1.5.2 | Ensure ptrace_scope is restricted (Automated) | it also needs file content or a setting that is not a command |
| 1.5.3 | Ensure core dump backtraces are disabled (Automated) | a long script had wrapped lines |
| 1.5.4 | Ensure core dump storage is disabled (Automated) | a long script had wrapped lines |
| 1.5.5 | Ensure the storing of core dumps is disabled (Automated) | it also needs file content or a setting that is not a command |
| 1.5.6 | Ensure the operating system is not configured to acquire save or process core dumps (Automated) | part of it is file content or output, not a command |
| 1.5.9 | Ensure kernel page-table isolation is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 1.5.14 | Ensure the operating system is configured to boot to the command line (Manual) | CIS marks it as Manual; it turns off the graphical desktop |
| 1.5.16 | Ensure the operating system restricts exposed kernel pointer addresses access (Automated) | it also needs file content or a setting that is not a command |
| 1.6.1 | Ensure system wide crypto policy is not set to legacy (Automated) | it has a placeholder to fill in; it comes with an example to adapt |
| 1.6.3 | Ensure system wide crypto policy disables sha1 hash and signature support (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it restarts the computer or removes data |
| 1.6.4 | Ensure system wide crypto policy disables macs less than 128 bits (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it restarts the computer or removes data |
| 1.6.5 | Ensure system wide crypto policy disables cbc for ssh (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it restarts the computer or removes data |
| 1.6.6 | Ensure system wide crypto policy disables chacha20- poly1305 for ssh (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt; it restarts the computer or removes data |
| 1.6.7 | Ensure system wide crypto policy disables EtM for ssh (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt; it restarts the computer or removes data |
| 1.6.8 | Ensure system-wide crypto policy is FIPS (Automated) | it also needs file content or a setting that is not a command; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working |
| 1.6.10 | Ensure system-wide crypto policies are in effect (Automated) | the command in the PDF is not complete, so this one was written by hand |
| 1.6.11 | Ensure the operating system implements certificate status checking for multifactor authentication (Automated) | it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.6.12 | Ensure the OpenSSL library is configured to use only ciphers employing FIPS 140-2-approved algorithms (Automated) | FIPS mode can stop software and remote connections from working |
| 1.7.1 | Ensure message of the day is configured properly (Automated) | it has alternatives or conditions; a file has to be edited |
| 1.7.4 | Ensure access to /etc/motd is configured (Automated) | it has alternatives or conditions |
| 1.8.1 | Ensure GNOME Display Manager is removed (Automated) | it removes software, so check that nothing needs it |
| 1.8.2 | Ensure GDM login banner is configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.8.3 | Ensure GDM disable-user-list option is enabled (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.8.4 | Ensure GDM screen locks when the user is idle (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 1.8.5 | Ensure GDM screen locks cannot be overridden (Automated) | a long script had wrapped lines |
| 1.8.6 | Ensure GDM automatic mounting of removable media is disabled (Automated) | a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 1.8.7 | Ensure GDM disabling automatic mounting of removable media is not overridden (Automated) | a long script had wrapped lines |
| 1.8.9 | Ensure GDM autorun-never is enabled (Automated) | a long script had wrapped lines |
| 1.8.10 | Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed when using a graphical user interface (Automated) | it also needs file content or a setting that is not a command |
| 1.8.11 | Ensure GDM autorun-never is not overridden (Automated) | a long script had wrapped lines |
| 1.8.12 | Ensure the operating system initiates a session lock a for graphical user interfaces when the screensaver is activated (Automated) | part of it is file content or output, not a command |
| 1.8.14 | Ensure the operating system disables the user logon list for graphical user interfaces (Automated) | a long script had wrapped lines |
| 1.8.15 | Ensure GDM login banner displays the Mandatory DoD Notice and Consent Banner (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 1.8.16 | Ensure the operating system prevents users from overriding the session idle-delay setting for the graphical user interface (Automated) | it also needs file content or a setting that is not a command |
| 1.8.17 | Ensure the operating system prevents users from overriding the screensaver lock-enabled setting for the graphical user interface (Automated) | it also needs file content or a setting that is not a command |
| 1.8.18 | Ensure the operating system initiates a session lock for all connection types using smartcard when the smartcard is removed (Manual) | CIS marks it as Manual; it has alternatives or conditions; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 1.8.19 | Ensure the operating system enables a user's session lock until that user re-establishes access (Automated) | part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt |
| 1.9 | Ensure the "tmux" package installed (Automated) | it has alternatives or conditions |
| 2.1.1 | Ensure autofs services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.2 | Ensure avahi daemon services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.3 | Ensure dhcp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.4 | Ensure dns server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.5 | Ensure dnsmasq services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.6 | Ensure ftp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.7 | Ensure message access server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.8 | Ensure network file system services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.9 | Ensure nis server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.10 | Ensure print server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.11 | Ensure rpcbind services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.12 | Ensure rsync services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.13 | Ensure samba file server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.14 | Ensure snmp services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.15 | Ensure telnet server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.16 | Ensure tftp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.17 | Ensure web proxy server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.18 | Ensure web server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.19 | Ensure xinetd services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.20 | Ensure X window server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.21 | Ensure only approved services are listening on a network interface (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.22 | Ensure automated bug reporting tools are not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.23 | Ensure mail transfer agents are configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.1.24 | Ensure the sendmail package is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.25 | Ensure the rsh-server package is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.1.26 | Ensure system daemons are prevented from using Kerberos for authentication (Automated) | it deletes the Kerberos keys, which can block domain sign-in |
| 2.1.27 | Ensure the operating system is configured to mask the debug-shell systemd service (Automated) | part of it is file content or output, not a command |
| 2.1.28 | Ensure the gssproxy package has not been installed on the system (Automated) | it removes software, so check that nothing needs it |
| 2.1.29 | Ensure the iprutils package has not been installed on the system (Automated) | it removes software, so check that nothing needs it |
| 2.1.30 | Ensure the krb5-server package has not been installed on the system (Automated) | it removes software, so check that nothing needs it |
| 2.1.31 | Ensure a TFTP server has not been installed on the system (Automated) | it removes software, so check that nothing needs it |
| 2.1.32 | Ensure the tuned package has not been installed on the system (Automated) | it removes software, so check that nothing needs it |
| 2.2.1 | Ensure ftp client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.2 | Ensure ldap client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.3 | Ensure nis client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.5 | Ensure tftp client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.6 | Ensure krb5-workstation is not installed (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.3.2 | Ensure chrony is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command |
| 2.3.3 | Ensure chrony is not run as the root user (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.4.1.1 | Ensure cron daemon is enabled and active (Automated) | it has alternatives or conditions |
| 2.4.1.2 | Ensure permissions on /etc/crontab are configured (Automated) | it has alternatives or conditions |
| 2.4.1.3 | Ensure permissions on /etc/cron.hourly are configured (Automated) | it has alternatives or conditions |
| 2.4.1.4 | Ensure permissions on /etc/cron.daily are configured (Automated) | it has alternatives or conditions |
| 2.4.1.5 | Ensure permissions on /etc/cron.weekly are configured (Automated) | it has alternatives or conditions |
| 2.4.1.6 | Ensure permissions on /etc/cron.monthly are configured (Automated) | it has alternatives or conditions |
| 2.4.1.7 | Ensure permissions on /etc/cron.d are configured (Automated) | it has alternatives or conditions |
| 2.4.1.8 | Ensure crontab is restricted to authorized users (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 2.4.2.1 | Ensure at is restricted to authorized users (Automated) | it has alternatives or conditions |
| 2.5.1 | Ensure USBGuard is installed on the operating system (Automated) | it can block keyboards and other USB devices |
| 2.5.2 | Ensure USBGuard has a policy configured (Manual) | CIS marks it as Manual; it can block keyboards and other USB devices |
| 2.5.4 | Ensure the usbguard service is enabled and active (Automated) | it can block keyboards and other USB devices |
| 2.6.2 | Ensure fapolicyd employs a deny-all, permit-by-exception policy (Automated) | it also needs file content or a setting that is not a command |
| 2.6.3 | Ensure fapolicyd is enabled and running (Automated) | it blocks programs that are not on its list |
| 3.1.2 | Ensure wireless interfaces are disabled (Automated) | a long script had wrapped lines; it turns off Wi-Fi |
| 3.1.3 | Ensure bluetooth services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.1.4 | Ensure network interfaces are not in promiscuous mode (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.2.1 | Ensure dccp kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.2.2 | Ensure tipc kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.2.3 | Ensure rds kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.2.4 | Ensure sctp kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.2.5 | Ensure atm kernel module is not available (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 3.2.6 | Ensure bluetooth kernel module is not available (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 3.2.7 | Ensure can kernel module is not available (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 3.3.1 | Ensure ip forwarding is disabled (Automated) | it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.5 | Ensure icmp redirects are not accepted (Automated) | it has alternatives or conditions |
| 3.3.8 | Ensure source routed packets are not accepted (Automated) | it has alternatives or conditions |
| 3.3.11 | Ensure ipv6 router advertisements are not accepted (Automated) | it has alternatives or conditions; computers that get their IPv6 address automatically can lose it |
| 3.3.12 | Ensure net.ipv4.conf.all.forwarding is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 3.4 | Ensure at least two name servers are configured if using DNS resolution (Automated) | it empties the DNS settings, so names stop working unless this machine resolves them itself |
| 4.1.1.1 | Ensure nftables base chains exist (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt; a firewall change can cut off remote access |
| 4.1.1.2 | Ensure host based firewall loopback traffic is configured (Automated) | a long script had wrapped lines; a firewall change can cut off remote access |
| 4.1.1.3 | Ensure firewalld drops unnecessary services and ports (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 4.1.1.4 | Ensure nftables established connections are configured (Manual) | CIS marks it as Manual; a firewall change can cut off remote access |
| 4.1.1.5 | Ensure nftables default deny firewall policy (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access |
| 4.1.3 | Ensure firewalld service is enabled and running (Automated) | a firewall change can cut off remote access |
| 4.1.5 | Ensure a single firewall configuration utility is in use (Automated) | a long script had wrapped lines; a firewall change can cut off remote access |
| 4.1.8 | Ensure "firewalld" is configured to employ a deny-all, allow- by-exception policy for allowing connections to other systems (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access |
| 5.1.1 | Ensure openssh-server is installed (Automated) | it can cut off remote access |
| 5.1.2 | Ensure permissions on /etc/ssh/sshd_config are configured (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.1.3 | Ensure permissions on SSH private host key files are configured (Automated) | a long script had wrapped lines; it can cut off remote access |
| 5.1.4 | Ensure permissions on SSH public host key files are configured (Automated) | a long script had wrapped lines; it can cut off remote access |
| 5.1.6 | Ensure sshd Banner is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 5.1.7 | Ensure sshd Ciphers are configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt |
| 5.1.13 | Ensure sshd KexAlgorithms is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt |
| 5.1.16 | Ensure sshd MACs are configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt |
| 5.1.20 | Ensure sshd PermitEmptyPasswords is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.24 | Ensure sshd private key files have a passcode (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.1.26 | Ensure sshd ClientAliveInterval is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.27 | Ensure sshd ClientAliveCountMax is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.32 | Ensure sshd StrictModes is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.33 | Ensure sshd Banner is configured to display the Standard Mandatory DoD Notice and Consent Banner (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt |
| 5.1.34 | Ensure sshd IgnoreUserKnownHosts is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.36 | Ensure sshd KerberosAuthentication is disabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.37 | Ensure sshd RekeyLimit is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.1.38 | Ensure sshd PrintLastLog is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.2.10 | Ensure access to the su command is restricted (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 5.2.11 | Ensure pam_succeed_if does not exist in /etc/pam.d/sudo (Automated) | a mistake can block sign-in or start-up |
| 5.3.1.1 | Ensure latest version of pam is installed (Automated) | it has alternatives or conditions |
| 5.3.1.2 | Ensure latest version of authselect is installed (Automated) | it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.2.1 | Ensure active authselect profile includes pam modules (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.2.2 | Ensure pam_faillock module is enabled (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.2.3 | Ensure pam_pwquality module is enabled (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.2.4 | Ensure pam_pwhistory module is enabled (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.2.5 | Ensure pam_unix module is enabled (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.3.1.1 | Ensure password failed attempts lockout is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.3.3.1.2 | Ensure password unlock time is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.3.3.1.3 | Ensure password failed attempts lockout includes root account (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 5.3.3.1.4 | Ensure deny is configured on the pam_faillock module (Automated) | it also needs file content or a setting that is not a command |
| 5.3.3.1.6 | Ensure fail_interval is configured on the pam_faillock module (Automated) | it also needs file content or a setting that is not a command |
| 5.3.3.1.8 | Ensure unlock_time is configured on the pam_faillock module (Automated) | it also needs file content or a setting that is not a command |
| 5.3.3.1.10 | Ensure dir is configured on the pam_faillock module (Automated) | it also needs file content or a setting that is not a command |
| 5.3.3.1.12 | Ensure silent is set on the pam_faillock module (Automated) | it also needs file content or a setting that is not a command |
| 5.3.3.1.14 | Ensure audit is set on the pam_faillock module (Automated) | it also needs file content or a setting that is not a command |
| 5.3.3.1.16 | Ensure even_deny_root is set on the pam_faillock module (Automated) | it also needs file content or a setting that is not a command |
| 5.3.3.1.18 | Ensure the use of a non-default faillock tally directory while SELinux enforces a targeted policy (Manual) | CIS marks it as Manual; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3.1.19 | Ensure the use of a non-default faillock tally directory on the pam_faillock module while SELinux enforces a targeted policy (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 5.3.3.2.1 | Ensure password number of changed characters is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.3.3.2.2 | Ensure password length is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.3.3.2.3 | Ensure password complexity is configured (Manual) | CIS marks it as Manual; a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.3.3.2.4 | Ensure password same consecutive characters is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.3.3.2.5 | Ensure password maximum sequential characters is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.3.3.2.6 | Ensure password dictionary check is enabled (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.3.3.2.7 | Ensure password quality is enforced for the root user (Automated) | a command was rejoined from several lines |
| 5.3.3.3.1 | Ensure password history remember is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 5.3.3.3.3 | Ensure pam_pwhistory includes use_authtok (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.3.4.1 | Ensure pam_unix does not include nullok (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.3.4.2 | Ensure pam_unix does not include remember (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.3.4.3 | Ensure pam_unix includes a strong password hashing algorithm (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.3.4.4 | Ensure pam_unix includes use_authtok (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.3.4.5 | Ensure pam_unix includes a FIPS 140-2 approved hashing algorithm (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.3.3.6.1 | Ensure the operating system uses multifactor authentication for local access to accounts (Automated) | it also needs file content or a setting that is not a command |
| 5.3.3.6.3 | Ensure the certificate of the user or group is mapped to the corresponding user or group in the "sssd.conf" file (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 5.4.1.1 | Ensure password expiration is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.1.2 | Ensure minimum password days is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.1.3 | Ensure password expiration warning days is configured (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.1.5 | Ensure inactive password lock is configured (Automated) | it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.1.9 | Ensure existing passwords use FIPS 140-2 approved cryptographic hashing algorithm (Automated) | a long script had wrapped lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.4.1.10 | Ensure temporary accounts have been provisioned with an expiration date of 72 hours (Manual) | CIS marks it as Manual; a mistake can block sign-in or start-up |
| 5.4.1.13 | Ensure the maximum time period for existing passwords is restricted to 60 days (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.2.1 | Ensure root is the only UID 0 account (Automated) | a mistake can block sign-in or start-up |
| 5.4.2.2 | Ensure root is the only GID 0 account (Automated) | a mistake can block sign-in or start-up |
| 5.4.2.4 | Ensure root account access is controlled (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.4.2.7 | Ensure system accounts do not have a valid login shell (Automated) | a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.4.2.8 | Ensure accounts without a valid login shell are locked (Automated) | a long script had wrapped lines; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.3.3 | Ensure default user umask is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 5.4.3.4 | Ensure emergency accounts have been provisioned with an expiration date of 72 hours (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.3.13 | Ensure the operating system enables the user to initiate a session lock (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 5.4.3.16 | Ensure StopIdleSessionSec is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 6.1.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 6.1.3 | Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; the next step depends on what the command shows |
| 6.1.4 | Ensure AIDE is configured to use cryptographic mechanisms to protect the integrity of audit tools (Automated) | part of it is file content or output, not a command |
| 6.2.1.1.4 | Ensure journald ForwardToSyslog is disabled (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 6.2.1.1.5 | Ensure journald Storage is configured (Automated) | a long script had wrapped lines |
| 6.2.1.1.6 | Ensure journald Compress is configured (Automated) | a long script had wrapped lines |
| 6.2.1.2.2 | Ensure systemd-journal-remote authentication is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 6.2.2.2 | Ensure rsyslog service is enabled and active (Automated) | it has alternatives or conditions |
| 6.2.2.3 | Ensure all remote access methods are monitored (Automated) | it also needs file content or a setting that is not a command |
| 6.2.2.4 | Ensure journald is configured to send logs to rsyslog (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 6.2.2.5 | Ensure rsyslog log file creation mode is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 6.2.2.6 | Ensure rsyslog logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 6.2.2.7 | Ensure rsyslog is configured to send logs to a remote log host (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 6.2.2.8 | Ensure rsyslog is not configured to receive logs from a remote client (Automated) | it also needs file content or a setting that is not a command |
| 6.2.2.10 | Ensure rsyslog is configured to log cron events (Automated) | it also needs file content or a setting that is not a command |
| 6.2.3.1 | Ensure access to all logfiles has been configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 6.3.1.2 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 6.3.1.3 | Ensure audit_backlog_limit is sufficient (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 6.3.1.5 | Ensure the operating system allocates a sufficient audit_backlog_limit to capture processes that start prior to the audit daemon (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 6.3.3.1 | Ensure changes to system administration scope (sudoers) is collected (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.3.3.2 | Ensure actions as another user are always logged (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.3.3.3 | Ensure events that modify the sudo log file are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.3.3.4 | Ensure events that modify date and time information are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.3.3.5 | Ensure events that modify the system's network environment are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.3.3.6 | Ensure use of privileged commands are collected (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited |
| 6.3.3.7 | Ensure unsuccessful file access attempts are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.3.3.8 | Ensure events that modify user/group information are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.3.3.9 | Ensure discretionary access control permission modification events are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.3.3.10 | Ensure successful file system mounts are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.3.3.11 | Ensure session initiation information is collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.3.3.12 | Ensure login and logout events are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.3.3.13 | Ensure file deletion events by users are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.3.3.14 | Ensure events that modify the system's Mandatory Access Controls are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.3.3.15 | Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.3.3.16 | Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.3.3.17 | Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.3.3.18 | Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.3.3.19 | Ensure kernel module loading unloading and modification is collected (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 6.3.3.20 | Ensure the audit configuration is immutable (Automated) | it has alternatives or conditions |
| 6.3.3.21 | Ensure the running and on disk configuration is the same (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.22 | Ensure successful and unsuccessful attempts to use the su command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.23 | Ensure successful and unsuccessful attempts to use the sudo command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.24 | Ensure successful and unsuccessful attempts to use the chsh command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.25 | Ensure successful and unsuccessful attempts to use the crontab command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.26 | Ensure successful and unsuccessful attempts to use the gpasswd command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.27 | Ensure successful and unsuccessful attempts to use the newgrp command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.28 | Ensure successful and unsuccessful attempts to use the pam_timestamp_check command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.29 | Ensure successful and unsuccessful attempts to use the ssh-keysign command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; it can cut off remote access |
| 6.3.3.30 | Ensure successful and unsuccessful attempts to use the unix_chkpwd command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.31 | Ensure successful and unsuccessful attempts to use the setsebool command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.32 | Ensure successful and unsuccessful attempts to use the userhelper command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.33 | Ensure successful and unsuccessful attempts to use the setfiles command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.34 | Ensure successful and unsuccessful attempts to use the semanage command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.35 | Ensure successful and unsuccessful attempts to use the postqueue command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.36 | Ensure successful and unsuccessful attempts to use the postdrop command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.37 | Ensure successful and unsuccessful attempts to use the unix_update command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.38 | Ensure successful and unsuccessful attempts to use the umount command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.39 | Ensure successful and unsuccessful attempts to use the mount command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.40 | Ensure successful and unsuccessful attempts to use the ssh-agent command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.3.3.41 | Ensure successful and unsuccessful attempts to use the passwd command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.3.3.42 | Ensure successful and unsuccessful attempts to use the chage command are collected (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.3.3.43 | Ensure the audit system prevents unauthorized changes to logon UIDs (Automated) | it has alternatives or conditions |
| 6.3.4.12 | Ensure audit tools are mode 0755 or more restrictive (Automated) | it has a placeholder to fill in |
| 6.3.4.13 | Ensure the audit tools are owned by root (Automated) | it has a placeholder to fill in |
| 6.3.4.14 | Ensure audit tools are group owned by root (Automated) | it has a placeholder to fill in |
| 6.3.4.15 | Ensure the audit log file directories are mode 0700 or more restrictive (Automated) | it has a placeholder to fill in |
| 6.3.4.16 | Ensure the audit log file directory is owned by root (Automated) | it has a placeholder to fill in |
| 6.3.4.17 | Ensure audit log files group owner is root (Automated) | it has a placeholder to fill in |
| 7.1.11 | Ensure world writable files and directories are secured (Automated) | a long script had wrapped lines |
| 7.1.14 | Ensure there are no ".shosts" files on the operating system (Automated) | it has a placeholder to fill in |
| 7.1.16 | Ensure system-wide shared library directories have mode 755 or less permissive (Automated) | it has a placeholder to fill in |
| 7.1.17 | Ensure system-wide shared library directories must be owned by root (Automated) | it has a placeholder to fill in |
| 7.1.18 | Ensure the system-wide shared library directories are group-owned by root or a system account (Automated) | it has a placeholder to fill in |
| 7.1.21 | Ensure local initialization files do not execute world- writable programs (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.1.22 | Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are mode 0755 or more restrictive (Automated) | it has a placeholder to fill in |
| 7.1.23 | Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are owned by root (Automated) | it has a placeholder to fill in |
| 7.1.24 | Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are group-owned by root (Automated) | it has a placeholder to fill in |
| 7.1.25 | Ensure the system-wide shared library files are mode 0755 or more restrictive (Automated) | it has a placeholder to fill in |
| 7.1.26 | Ensure the system-wide shared library files are owned by root (Automated) | it has a placeholder to fill in |
| 7.1.27 | Ensure the system-wide shared library files are group- owned by root (Automated) | it has a placeholder to fill in |
| 7.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions |
| 7.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 7.2.4 | Ensure shadow group is empty (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 7.2.9 | Ensure local interactive user home directories are configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 7.2.10 | Ensure local interactive user dot files access is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |
| 7.2.11 | Ensure all files and directories in the local interactive user home directory are group-owned by a group that the user is a member of (Automated) | it has a placeholder to fill in; it uses an example user name |
| 7.2.12 | Ensure all files and directories in a local interactive user home directory are mode 0750 or more restrictive (Automated) | it has a placeholder to fill in; it uses an example user name |
| 7.2.13 | Ensure all local initialization files are mode 0740 or more restrictive (Automated) | it has a placeholder to fill in; it uses an example user name |
| 7.2.14 | Ensure local interactive user home directories group-owner is their primary GID (Automated) | it uses an example user name |

## Not in the scripts (152)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.11 | Ensure the operating system disables the ability to load the firewire-core kernel module (Automated) | the benchmark gives no command |
| 1.1.1.12 | Ensure a camera is not installed (Automated) | the benchmark gives no command |
| 1.1.2.2.1 | Ensure /dev/shm is a separate partition (Automated) | the benchmark gives no command |
| 1.1.2.3.1 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.2.3.4 | Ensure a separate file system/partition has been created for non-privileged local interactive user home directories (Automated) | the benchmark gives no command |
| 1.1.2.3.5 | Ensure file systems that contain user home directories are mounted with the nosuid option (Automated) | the benchmark gives no command |
| 1.1.2.3.6 | Ensure file systems that contain user home directories are mounted with the "noexec" option (Automated) | the benchmark gives no command |
| 1.1.2.4.1 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.2.5.1 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.2.6.1 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.2.7.1 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.1.2.8.1 | Ensure the "/boot" directory is mounted with the "nosuid" option (Automated) | the benchmark gives no command |
| 1.1.2.9.1 | Ensure the "/boot/efi" directory is mounted with the "nosuid" option (Automated) | the benchmark gives no command |
| 1.1.2.10.1 | Ensure file systems that are being NFS-imported are mounted with the "nodev" option (Automated) | the benchmark gives no command |
| 1.1.2.10.2 | Ensure file systems being imported via NFS are mounted with the "nosuid" option (Automated) | the benchmark gives no command |
| 1.1.2.10.3 | Ensure file systems being imported via NFS are mounted with the "noexec" option (Automated) | the benchmark gives no command |
| 1.1.2.11.1 | Ensure nodev option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.2.11.2 | Ensure nosuid option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.2.11.3 | Ensure noexec option set on removable media partitions (Manual) | the benchmark gives no command |
| 1.1.2.12 | Ensure all non-root local partitions are mounted with the "nodev" option (Automated) | the benchmark gives no command |
| 1.1.3.1 | Ensure all information at rest is encrypted (Manual) | the benchmark gives no command |
| 1.2.1.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.1.3 | Ensure repo_gpgcheck is globally activated (Manual) | the benchmark gives no command |
| 1.2.1.4 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 1.2.1.5 | Ensure DNF is configured to perform a signature check on local packages (Automated) | the benchmark gives no command |
| 1.2.2.4 | Ensure the operating system removes all software components after updated versions have been installed (Automated) | the benchmark gives no command |
| 1.3.1.3 | Ensure SELinux policy is configured (Automated) | the benchmark gives no command |
| 1.3.1.11 | Ensure SELinux targeted policy is configured (Manual) | the benchmark gives no command |
| 1.4.3 | Ensure the operating system requires authentication for rescue mode (Automated) | the benchmark gives no command |
| 1.4.4 | Ensure the operating system requires authentication upon booting into emergency mode (Automated) | the benchmark gives no command |
| 1.5.10 | Ensure the NX (no-execution) bit flag is set on the system (Automated) | the benchmark gives no command |
| 1.5.18 | Ensure the operating system disables core dumps for all users (Automated) | the benchmark gives no command |
| 1.5.23 | Ensure the operating system implements the Endpoint Security for Linux Threat Prevention tool (Automated) | the benchmark gives no command |
| 1.6.9 | Ensure PKI-based authentication has valid certificates (Manual) | the benchmark gives no command |
| 1.6.13 | Ensure the OpenSSL library is configured to use only DoD- approved TLS encryption (Automated) | the benchmark gives no command |
| 1.6.14 | Ensure the GnuTLS library is configured to only allow DoD- approved SSL/TLS Versions (Automated) | the benchmark gives no command |
| 1.7.7 | Ensure the operating system displays the Standard Mandatory DoD Notice and Consent Banner before granting access to the operating system via a command line user logon (Manual) | the benchmark gives no command |
| 1.8.8 | Ensure the operating system does not allow an unattended or automatic logon to the system via a graphical user interface (Automated) | the benchmark gives no command |
| 1.8.13 | Ensure XDMCP is not enabled (Automated) | the benchmark gives no command |
| 2.1.35 | Ensure the TFTP daemon is configured to operate in secure mode (Automated) | the benchmark gives no command |
| 2.3.4 | Ensure the operating system is securely comparing internal information system clocks at least every 24 hours with an NTP server (Automated) | the benchmark gives no command |
| 2.3.5 | Ensure the operating system disables network management of the chrony daemon (Automated) | the benchmark gives no command |
| 2.3.6 | Ensure the operating system disables the chrony daemon from acting as a server (Automated) | the benchmark gives no command |
| 2.5.3 | Ensure the operating system enables Linux audit logging of the USBGuard daemon (Automated) | the benchmark gives no command |
| 3.1.1 | Ensure IPv6 status is identified (Manual) | the benchmark gives no command |
| 4.1.2 | Ensure the firewall is configured to remove unnecessary use of functions, ports, protocols, and/or services (Manual) | the benchmark gives no command |
| 4.1.6 | Ensure "nftables" is configured to allow rate limits on any connection to the system (Automated) | the benchmark gives no command |
| 5.1.5 | Ensure sshd access is configured (Automated) | the benchmark gives no command |
| 5.1.8 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated) | the benchmark gives no command |
| 5.1.9 | Ensure sshd DisableForwarding is enabled (Automated) | the benchmark gives no command |
| 5.1.10 | Ensure sshd GSSAPIAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.1.11 | Ensure sshd HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.1.12 | Ensure sshd IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.1.14 | Ensure sshd LoginGraceTime is configured (Automated) | the benchmark gives no command |
| 5.1.15 | Ensure sshd LogLevel is configured (Automated) | the benchmark gives no command |
| 5.1.17 | Ensure sshd MaxAuthTries is configured (Automated) | the benchmark gives no command |
| 5.1.18 | Ensure sshd MaxSessions is configured (Automated) | the benchmark gives no command |
| 5.1.19 | Ensure sshd MaxStartups is configured (Automated) | the benchmark gives no command |
| 5.1.21 | Ensure sshd PermitRootLogin is disabled (Automated) | the benchmark gives no command |
| 5.1.22 | Ensure sshd PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.1.23 | Ensure sshd UsePAM is enabled (Automated) | the benchmark gives no command |
| 5.1.25 | Ensure sshd X11Forwarding is disabled (Automated) | the benchmark gives no command |
| 5.1.28 | Ensure the SSH server is configured to use only MACs employing FIPS 140-2-approved algorithms (Automated) | the benchmark gives no command |
| 5.1.29 | Ensure the SSH server is configured to use only ciphers employing FIPS 140-2-approved algorithms (Automated) | the benchmark gives no command |
| 5.1.30 | Ensure sshd is configured to use only FIPS-validated key exchange algorithms (Automated) | the benchmark gives no command |
| 5.1.31 | Ensure the SSH server uses strong entropy (Automated) | the benchmark gives no command |
| 5.1.35 | Ensure sshd X11UseLocalhost is enabled (Automated) | the benchmark gives no command |
| 5.2.2 | Ensure the sudoers file has the default include directory (Automated) | the benchmark gives no command |
| 5.2.3 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 5.2.4 | Ensure sudo log file exists (Automated) | the benchmark gives no command |
| 5.2.5 | Ensure users must provide password for escalation (Automated) | the benchmark gives no command |
| 5.2.6 | Ensure the sudoers file restricts sudo access to authorized personnel (Automated) | the benchmark gives no command |
| 5.2.7 | Ensure re-authentication for privilege escalation is not disabled globally (Automated) | the benchmark gives no command |
| 5.2.8 | Ensure the sudoers security policy is configured to use the invoking user's password for privilege escalation (Automated) | the benchmark gives no command |
| 5.2.9 | Ensure sudo timestamp_timeout is configured (Automated) | the benchmark gives no command |
| 5.3.3.1.5 | Ensure deny is configured in /etc/security/faillock.conf (Automated) | the benchmark gives no command |
| 5.3.3.1.7 | Ensure fail_interval is configured in /etc/security/faillock.conf (Automated) | the benchmark gives no command |
| 5.3.3.1.9 | Ensure unlock_time is configured in /etc/security/faillock.conf (Automated) | the benchmark gives no command |
| 5.3.3.1.11 | Ensure dir is configured in /etc/security/faillock.conf (Automated) | the benchmark gives no command |
| 5.3.3.1.13 | Ensure silent is set in /etc/security/faillock.conf (Automated) | the benchmark gives no command |
| 5.3.3.1.15 | Ensure audit is set in /etc/security/faillock.conf (Automated) | the benchmark gives no command |
| 5.3.3.1.17 | Ensure even_deny_root is set in /etc/security/faillock.conf (Automated) | the benchmark gives no command |
| 5.3.3.2.8 | Ensure the operating system enforces a minimum 15- character password length (Automated) | the benchmark gives no command |
| 5.3.3.2.9 | Ensure ucredit is configured in /etc/security/pwquality.conf (Automated) | the benchmark gives no command |
| 5.3.3.2.10 | Ensure lcredit is configured in /etc/security/pwquality.conf (Automated) | the benchmark gives no command |
| 5.3.3.2.11 | Ensure dcredit is configured in /etc/security/pwquality.conf (Automated) | the benchmark gives no command |
| 5.3.3.2.12 | Ensure ocredit is configured in /etc/security/pwquality.conf (Automated) | the benchmark gives no command |
| 5.3.3.2.13 | Ensure maxclassrepeat is configured in /etc/security/pwquality.conf (Automated) | the benchmark gives no command |
| 5.3.3.2.14 | Ensure minclass is configured in /etc/security/pwquality.conf (Automated) | the benchmark gives no command |
| 5.3.3.2.15 | Ensure difok is configured in /etc/security/pwquality.conf (Automated) | the benchmark gives no command |
| 5.3.3.2.16 | Ensure dictcheck is configured (Automated) | the benchmark gives no command |
| 5.3.3.2.17 | Ensure retry is configured on the pam_pwquality module in /etc/pam.d/system-auth (Automated) | the benchmark gives no command |
| 5.3.3.2.18 | Ensure retry is configured on the pam_pwquality module in /etc/pam.d/password-auth (Automated) | the benchmark gives no command |
| 5.3.3.2.19 | Ensure retry is configured in /etc/security/pwquality.conf (Automated) | the benchmark gives no command |
| 5.3.3.3.2 | Ensure password history is enforced for the root user (Automated) | the benchmark gives no command |
| 5.3.3.3.4 | Ensure remember is configured on the pam_pwhistory module in /etc/pam.d/password-auth (Automated) | the benchmark gives no command |
| 5.3.3.3.5 | Ensure remember is configured on the pam_pwhistory module in /etc/pam.d/system-auth (Automated) | the benchmark gives no command |
| 5.3.3.5.1 | Ensure the date and time of the last successful account logon upon logon is displayed (Automated) | the benchmark gives no command |
| 5.3.3.6.2 | Ensure SSSD prohibits the use of cached authentications after one day (Automated) | the benchmark gives no command |
| 5.4.1.4 | Ensure strong password hashing algorithm is configured (Automated) | the benchmark gives no command |
| 5.4.1.6 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.4.1.7 | Ensure passwords use FIPS 140-2 approved cryptographic hashing algorithm (Automated) | the benchmark gives no command |
| 5.4.1.8 | Ensure minimum number of hashing rounds is configured (Automated) | the benchmark gives no command |
| 5.4.1.11 | Ensure fail_delay is configured (Automated) | the benchmark gives no command |
| 5.4.1.12 | Ensure pass_min_len is configured (Automated) | the benchmark gives no command |
| 5.4.2.5 | Ensure root path integrity (Automated) | the benchmark gives no command |
| 5.4.2.6 | Ensure root user umask is configured (Automated) | the benchmark gives no command |
| 5.4.2.9 | Ensure all accounts on the system are assigned to an active system, application, or user account (Manual) | the benchmark gives no command |
| 5.4.3.1 | Ensure nologin is not listed in /etc/shells (Automated) | the benchmark gives no command |
| 5.4.3.2 | Ensure default user shell timeout is configured (Automated) | the benchmark gives no command |
| 5.4.3.6 | Ensure the operating system defines default permissions for all authenticated users in such a way that the user can only read and modify their own files (Automated) | the benchmark gives no command |
| 5.4.3.7 | Ensure the operating system enforces a 60-day maximum password lifetime for new user accounts (Automated) | the benchmark gives no command |
| 5.4.3.8 | Ensure the umask default for installed shells is "077" (Automated) | the benchmark gives no command |
| 5.4.3.9 | Ensure the default umask for all local interactive users is "077" (Manual) | the benchmark gives no command |
| 5.4.3.10 | Ensure the operating system initiates a session lock after 15 minutes of inactivity (Automated) | the benchmark gives no command |
| 5.4.3.11 | Ensure the operating system prevents users from disabling the tmux terminal multiplexer (Automated) | the benchmark gives no command |
| 5.4.3.12 | Ensure the operating system's shell initialization file is configured to start each shell with the tmux terminal multiplexer (Automated) | the benchmark gives no command |
| 5.4.3.14 | Ensure the number of concurrent sessions is configured (Automated) | the benchmark gives no command |
| 5.4.3.15 | Ensure all local interactive users are assigned a home directory upon creation (Automated) | the benchmark gives no command |
| 6.1.5 | Ensure the file integrity tool is configured to verify ACLs (Manual) | the benchmark gives no command |
| 6.1.6 | Ensure the file integrity tool is configured to verify extended attributes (Manual) | the benchmark gives no command |
| 6.2.1.1.2 | Ensure journald log file access is configured (Manual) | the benchmark gives no command |
| 6.2.1.1.3 | Ensure journald log file rotation is configured (Manual) | the benchmark gives no command |
| 6.2.2.9 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 6.2.2.13 | Ensure the operating system authenticates the remote logging server for off-loading audit logs (Automated) | the benchmark gives no command |
| 6.2.2.14 | Ensure the operating system encrypts audit records off- loaded onto a different system or media from the system being audited (Automated) | the benchmark gives no command |
| 6.2.2.15 | Ensure the audit system off-loads audit records onto a different system or media from the system being audited (Automated) | the benchmark gives no command |
| 6.2.3.8 | Ensure administrators are notified if an audit processing failure occurs by modifying /etc/aliases (Automated) | the benchmark gives no command |
| 6.3.1.6 | Ensure the operating system's audit daemon is configured to include local events (Automated) | the benchmark gives no command |
| 6.3.1.7 | Ensure the operating system's audit daemon is configured to label all off-loaded audit logs (Automated) | the benchmark gives no command |
| 6.3.1.8 | Ensure the operating system's audit daemon is configured to resolve audit information before writing to disk (Automated) | the benchmark gives no command |
| 6.3.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 6.3.2.2 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 6.3.2.3 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 6.3.2.4 | Ensure system warns when audit logs are low on space (Automated) | the benchmark gives no command |
| 6.3.2.5 | Ensure the operating system allocates audit record storage capacity (Manual) | the benchmark gives no command |
| 6.3.2.6 | Ensure the SA and ISSO are notified in the event of an audit processing failure (Automated) | the benchmark gives no command |
| 6.3.2.7 | Ensure the operating system notifies the SA and ISSO when allocated audit record storage volume reaches 75 percent (Automated) | the benchmark gives no command |
| 6.3.2.8 | Ensure the operating system takes action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity (Automated) | the benchmark gives no command |
| 6.3.2.9 | Ensure the audit system is configured to take an appropriate action when the internal event queue is full (Automated) | the benchmark gives no command |
| 6.3.3.44 | Ensure successful and unsuccessful modifications to the faillock file are collected (Automated) | the benchmark gives no command |
| 6.3.4.11 | Ensure the audit logs are group-owned by root (Automated) | the benchmark gives no command |
| 7.1.12 | Ensure no files or directories without an owner and a group exist (Automated) | the benchmark gives no command |
| 7.1.13 | Ensure SUID and SGID files are reviewed (Manual) | the benchmark gives no command |
| 7.1.19 | Ensure world-writable directories owner is configured (Manual) | the benchmark gives no command |
| 7.1.20 | Ensure world-writable directories group-owner is configured (Manual) | the benchmark gives no command |
| 7.2.3 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 7.2.5 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 7.2.6 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 7.2.7 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 7.2.8 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |
| 7.2.15 | Ensure file executable search path statements do not share sensitive home directory information (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
