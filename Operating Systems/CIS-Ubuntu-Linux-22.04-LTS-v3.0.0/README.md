# CIS Ubuntu Linux 22.04 LTS Benchmark v3.0.0

Working files for the CIS Ubuntu Linux 22.04 LTS Benchmark v3.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Ubuntu_Linux_22.04_LTS_Benchmark_v3.0.0.xlsx` | All 306 recommendations with their audit and remediation details |
| `CIS_Ubuntu_Linux_22.04_LTS_Benchmark_v3.0.0.json` | The same recommendations as JSON |
| `l1_ubuntu_linux_22_04_lts_v3.sh` | Shell script: 51 ready to run, 158 to review first |
| `l2_ubuntu_linux_22_04_lts_v3.sh` | Shell script: 7 ready to run, 48 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 238 |
| L1 Server , L2 Workstation | 8 |
| L1 Workstation , L2 Server | 3 |
| L2 | 57 |

## Requirements

- Ubuntu Linux 22.04 LTS (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ubuntu_linux_22_04_lts_v3.sh --show                 # list the settings and their commands
sudo ./l1_ubuntu_linux_22_04_lts_v3.sh --apply           # run the ready settings
sudo ./l1_ubuntu_linux_22_04_lts_v3.sh --apply --only ID # run one setting, also a review one
./l1_ubuntu_linux_22_04_lts_v3.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ubuntu_linux_22_04_lts_v3.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Some settings are only for one kind of computer. Choose it with `--profile server` or `--profile workstation`.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (198)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1.1 | Ensure cramfs kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.2 | Ensure freevxfs kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.3 | Ensure hfs kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.4 | Ensure hfsplus kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.5 | Ensure jffs2 kernel module is not available (Automated) | part of it is file content or output, not a command |
| 1.1.1.6 | Ensure overlay kernel module is not available (Automated) | part of it is file content or output, not a command; it can stop Snap packages or Docker from working |
| 1.1.1.7 | Ensure squashfs kernel module is not available (Automated) | part of it is file content or output, not a command; it can stop Snap packages or Docker from working |
| 1.1.1.9 | Ensure usb-storage kernel module is not available (Automated) | part of it is file content or output, not a command; USB drives stop working |
| 1.1.1.10 | Ensure unused filesystems kernel modules are not available (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; a long script had wrapped lines; it has alternatives or conditions; it comes with an example to adapt |
| 1.1.2.1.1 | Ensure /tmp is tmpfs or a separate partition (Automated) | it also needs file content or a setting that is not a command |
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
| 1.2.2.1 | Ensure updates, patches, and additional security software are installed (Manual) | CIS marks it as Manual; it has alternatives or conditions |
| 1.3.1.2 | Ensure AppArmor is enabled (Automated) | a file has to be edited; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 1.3.1.3 | Ensure all AppArmor Profiles are not disabled (Automated) | it has alternatives or conditions |
| 1.4.1 | Ensure bootloader password is set (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 1.5.3 | Ensure suid_dumpable is configured (Automated) | part of it is file content or output, not a command |
| 1.5.5 | Ensure prelink is not installed (Automated) | it removes software, so check that nothing needs it |
| 1.5.6 | Ensure Automatic Error Reporting is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 1.6.1 | Ensure /etc/motd is configured (Automated) | it has alternatives or conditions; a file has to be edited |
| 1.6.4 | Ensure access to /etc/motd is configured (Automated) | it has alternatives or conditions |
| 1.7.1 | Ensure GDM is removed (Automated) | it removes software, so check that nothing needs it |
| 1.7.2 | Ensure GDM login banner is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.7.3 | Ensure GDM disable-user-list option is enabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 1.7.4 | Ensure GDM screen locks when the user is idle (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it comes with an example to adapt |
| 1.7.5 | Ensure GDM screen locks cannot be overridden (Automated) | part of it is file content or output, not a command; the next step depends on what the command shows |
| 1.7.6 | Ensure GDM automatic mounting of removable media is disabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.7.7 | Ensure GDM disabling automatic mounting of removable media is not overridden (Automated) | it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.7.8 | Ensure GDM autorun-never is enabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 1.7.9 | Ensure GDM autorun-never is not overridden (Automated) | it also needs file content or a setting that is not a command; the next step depends on what the command shows |
| 1.7.10 | Ensure XDMCP is not enabled (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt |
| 1.7.11 | Ensure Xwayland is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt |
| 2.1.1 | Ensure autofs services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.2 | Ensure avahi daemon services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.3 | Ensure dhcp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.4 | Ensure dns server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.5 | Ensure dnsmasq services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.6 | Ensure ftp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.7 | Ensure ldap server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.8 | Ensure message access server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.9 | Ensure network file system services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.10 | Ensure nis server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.11 | Ensure print server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.12 | Ensure rpcbind services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.13 | Ensure rsync services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.14 | Ensure samba file server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.15 | Ensure snmp services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.16 | Ensure tftp server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.17 | Ensure web proxy server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.18 | Ensure web server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.19 | Ensure xinetd services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.20 | Ensure X window server services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.1.21 | Ensure mail transfer agents are configured for local-only mode (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 2.1.22 | Ensure only approved services are listening on a network interface (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.2.1 | Ensure nis client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.2 | Ensure rsh client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.3 | Ensure talk client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.4 | Ensure telnet client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.5 | Ensure ldap client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.2.6 | Ensure ftp client is not installed (Automated) | it removes software, so check that nothing needs it |
| 2.3.1.1 | Ensure a single time synchronization daemon is in use (Automated) | it removes software, so check that nothing needs it |
| 2.3.2.1 | Ensure systemd-timesyncd configured with authorized timeserver (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command |
| 2.3.2.2 | Ensure systemd-timesyncd is enabled and running (Automated) | it has alternatives or conditions |
| 2.3.3.1 | Ensure chrony is configured with authorized timeserver (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command |
| 2.3.3.2 | Ensure chrony is running as user _chrony (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it removes software, so check that nothing needs it |
| 2.3.3.3 | Ensure chrony is enabled and running (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 2.4.1.1 | Ensure cron daemon is enabled and active (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 2.4.1.2 | Ensure access to /etc/crontab is configured (Automated) | it has alternatives or conditions |
| 2.4.1.3 | Ensure access to /etc/cron.hourly is configured (Automated) | it has alternatives or conditions |
| 2.4.1.4 | Ensure access to /etc/cron.daily is configured (Automated) | it has alternatives or conditions |
| 2.4.1.5 | Ensure access to /etc/cron.weekly is configured (Automated) | it has alternatives or conditions |
| 2.4.1.6 | Ensure access to /etc/cron.monthly is configured (Automated) | it has alternatives or conditions |
| 2.4.1.7 | Ensure access to /etc/cron.yearly is configured (Automated) | it has alternatives or conditions |
| 2.4.1.8 | Ensure access to /etc/cron.d is configured (Automated) | it has alternatives or conditions |
| 2.4.1.9 | Ensure access to crontab is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 2.4.2.1 | Ensure access to at is configured (Automated) | it has alternatives or conditions |
| 3.1.2 | Ensure wireless interfaces are not available (Automated) | a command was rejoined from several lines; it turns off Wi-Fi |
| 3.1.3 | Ensure bluetooth services are not in use (Automated) | it has alternatives or conditions; it removes software, so check that nothing needs it |
| 3.3.1.1 | Ensure net.ipv4.ip_forward is configured (Automated) | part of it is file content or output, not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.1.2 | Ensure net.ipv4.conf.all.forwarding is configured (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.1.3 | Ensure net.ipv4.conf.default.forwarding is configured (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2.1 | Ensure net.ipv6.conf.all.forwarding is configured (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2.2 | Ensure net.ipv6.conf.default.forwarding is configured (Automated) | part of it is file content or output, not a command; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.3.2.7 | Ensure net.ipv6.conf.all.accept_ra is configured (Automated) | computers that get their IPv6 address automatically can lose it |
| 3.3.2.8 | Ensure net.ipv6.conf.default.accept_ra is configured (Automated) | computers that get their IPv6 address automatically can lose it |
| 4.1.2 | Ensure ufw service is configured (Automated) | part of it is file content or output, not a command; a firewall change can cut off remote access |
| 4.1.3 | Ensure ufw incoming default is configured (Automated) | a firewall change can cut off remote access |
| 4.1.4 | Ensure ufw outgoing default is configured (Automated) | a firewall change can cut off remote access |
| 4.1.5 | Ensure ufw routed default is configured (Automated) | a firewall change can cut off remote access |
| 5.1.1 | Ensure access to /etc/ssh/sshd_config is configured (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.1.2 | Ensure access to SSH private host key files is configured (Automated) | it can cut off remote access |
| 5.1.3 | Ensure access to SSH public host key files is configured (Automated) | it can cut off remote access |
| 5.1.5 | Ensure sshd Banner is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt |
| 5.2.1 | Ensure sudo is installed (Automated) | it comes with an example to adapt |
| 5.2.7 | Ensure access to the su command is restricted (Automated) | it also needs file content or a setting that is not a command; it comes with an example to adapt |
| 5.3.2.1 | Ensure pam_unix module is enabled (Automated) | a mistake can block sign-in or start-up |
| 5.3.2.2 | Ensure pam_faillock module is enabled (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.2.3 | Ensure pam_pwquality module is enabled (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.2.4 | Ensure pam_pwhistory module is enabled (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3.1.1 | Ensure password failed attempts lockout is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 5.3.3.1.2 | Ensure password unlock time is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 5.3.3.1.3 | Ensure password failed attempts lockout includes root account (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows |
| 5.3.3.2.3 | Ensure password complexity is configured (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a long script had wrapped lines |
| 5.3.3.2.4 | Ensure password same consecutive characters is configured (Automated) | part of it is file content or output, not a command |
| 5.3.3.2.5 | Ensure password maximum sequential characters is configured (Automated) | a long script had wrapped lines; part of it is file content or output, not a command |
| 5.3.3.2.6 | Ensure password dictionary check is enabled (Automated) | part of it is file content or output, not a command; the next step depends on what the command shows |
| 5.3.3.2.7 | Ensure password quality checking is enforced (Automated) | part of it is file content or output, not a command; the next step depends on what the command shows |
| 5.3.3.2.8 | Ensure password quality is enforced for the root user (Automated) | a long script had wrapped lines |
| 5.3.3.3.1 | Ensure password history remember is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3.3.2 | Ensure password history is enforced for the root user (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3.3.3 | Ensure pam_pwhistory includes use_authtok (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3.4.1 | Ensure pam_unix does not include nullok (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3.4.2 | Ensure pam_unix does not include remember (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3.4.3 | Ensure pam_unix includes a strong password hashing algorithm (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.3.3.4.4 | Ensure pam_unix includes use_authtok (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.1.1 | Ensure password expiration is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.1.2 | Ensure minimum password days is configured (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.1.3 | Ensure password expiration warning days is configured (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.1.5 | Ensure inactive password lock is configured (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up |
| 5.4.2.1 | Ensure root is the only UID 0 account (Automated) | a mistake can block sign-in or start-up |
| 5.4.2.2 | Ensure root is the only GID 0 account (Automated) | a mistake can block sign-in or start-up |
| 5.4.2.4 | Ensure root account access is controlled (Automated) | it has alternatives or conditions; a mistake can block sign-in or start-up |
| 5.4.2.7 | Ensure system accounts do not have a valid login shell (Automated) | it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up |
| 5.4.2.8 | Ensure accounts without a valid login shell are locked (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 5.4.3.2 | Ensure default user shell timeout is configured (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 5.4.3.3 | Ensure default user umask is configured (Automated) | a long script had wrapped lines; it also needs file content or a setting that is not a command |
| 6.1.1.1.4 | Ensure journald ForwardToSyslog is disabled (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 6.1.1.1.5 | Ensure journald Storage is configured (Automated) | a long script had wrapped lines |
| 6.1.1.1.6 | Ensure journald Compress is configured (Automated) | a long script had wrapped lines |
| 6.1.1.2.2 | Ensure systemd-journal-upload authentication is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |
| 6.1.2.2 | Ensure rsyslog service is enabled and active (Automated) | it has alternatives or conditions |
| 6.1.2.3 | Ensure journald is configured to send logs to rsyslog (Automated) | a long script had wrapped lines; it has alternatives or conditions |
| 6.1.2.4 | Ensure rsyslog log file creation mode is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited |
| 6.1.2.5 | Ensure rsyslog logging is configured (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 6.1.2.6 | Ensure rsyslog is configured to send logs to a remote log host (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited |
| 6.1.2.7 | Ensure rsyslog is not configured to receive logs from a remote client (Automated) | it also needs file content or a setting that is not a command |
| 6.1.3.1 | Ensure access to all logfiles has been configured (Automated) | a mistake can block sign-in or start-up |
| 6.2.1.3 | Ensure auditing for processes that start prior to auditd is enabled (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 6.2.1.4 | Ensure audit_backlog_limit is configured (Automated) | it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up |
| 6.2.3.1 | Ensure changes to system administration scope (sudoers) is collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.2 | Ensure actions as another user are always logged (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.3 | Ensure events that modify the sudo log file are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.4 | Ensure events that modify date and time information are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.5 | Ensure events that modify the system's network environment are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.6 | Ensure use of privileged commands are collected (Automated) | a long script had wrapped lines; part of it is file content or output, not a command; it has alternatives or conditions; a file has to be edited |
| 6.2.3.7 | Ensure unsuccessful file access attempts are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.8 | Ensure events that modify user/group information are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.9 | Ensure discretionary access control permission modification events are collected (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions |
| 6.2.3.10 | Ensure successful file system mounts are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.11 | Ensure session initiation information is collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.12 | Ensure login and logout events are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.13 | Ensure file deletion events by users are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.14 | Ensure events that modify the system's Mandatory Access Controls are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.15 | Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.16 | Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.17 | Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.18 | Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated) | part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 6.2.3.19 | Ensure kernel module loading unloading and modification is collected (Automated) | a long script had wrapped lines; part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.20 | Ensure the audit configuration is immutable (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 6.2.3.21 | Ensure the running and on disk configuration is the same (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.2.4.1 | Ensure audit log files mode is configured (Automated) | part of it is file content or output, not a command |
| 6.2.4.2 | Ensure audit log files owner is configured (Automated) | part of it is file content or output, not a command |
| 6.2.4.3 | Ensure audit log files group owner is configured (Automated) | part of it is file content or output, not a command |
| 6.2.4.6 | Ensure audit configuration files owner is configured (Automated) | part of it is file content or output, not a command |
| 6.2.4.7 | Ensure audit configuration files group owner is configured (Automated) | part of it is file content or output, not a command |
| 6.2.4.8 | Ensure audit tools mode is configured (Automated) | part of it is file content or output, not a command |
| 6.2.4.9 | Ensure audit tools owner is configured (Automated) | part of it is file content or output, not a command |
| 6.2.4.10 | Ensure audit tools group owner is configured (Automated) | part of it is file content or output, not a command |
| 6.3.2 | Ensure filesystem integrity is regularly checked (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited |
| 6.3.3 | Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows; it comes with an example to adapt |
| 7.1.5 | Ensure access to /etc/shadow is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 7.1.6 | Ensure access to /etc/shadow- is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 7.1.7 | Ensure access to /etc/gshadow is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 7.1.8 | Ensure access to /etc/gshadow- is configured (Automated) | part of it is file content or output, not a command; it has alternatives or conditions |
| 7.1.10 | Ensure access to /etc/security/opasswd is configured (Automated) | part of it is file content or output, not a command |
| 7.1.11 | Ensure world writable files and directories are secured (Automated) | a long script had wrapped lines |
| 7.2.1 | Ensure accounts in /etc/passwd use shadowed passwords (Automated) | it has alternatives or conditions |
| 7.2.2 | Ensure /etc/shadow password fields are not empty (Automated) | it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up |
| 7.2.4 | Ensure shadow group is empty (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 7.2.9 | Ensure local interactive user home directories are configured (Automated) | a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up |
| 7.2.10 | Ensure local interactive user dot files access is configured (Automated) | a long script had wrapped lines; a mistake can block sign-in or start-up |

## Not in the scripts (51)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.2.2.1 | Ensure /dev/shm is tmpfs or a separate partition (Automated) | the benchmark gives no command |
| 1.1.2.3.1 | Ensure separate partition exists for /home (Automated) | the benchmark gives no command |
| 1.1.2.4.1 | Ensure separate partition exists for /var (Automated) | the benchmark gives no command |
| 1.1.2.5.1 | Ensure separate partition exists for /var/tmp (Automated) | the benchmark gives no command |
| 1.1.2.6.1 | Ensure separate partition exists for /var/log (Automated) | the benchmark gives no command |
| 1.1.2.7.1 | Ensure separate partition exists for /var/log/audit (Automated) | the benchmark gives no command |
| 1.2.1.1 | Ensure GPG keys are configured (Manual) | the benchmark gives no command |
| 1.2.1.2 | Ensure package manager repositories are configured (Manual) | the benchmark gives no command |
| 3.1.1 | Ensure IPv6 status is identified (Manual) | the benchmark gives no command |
| 5.1.4 | Ensure sshd access is configured (Automated) | the benchmark gives no command |
| 5.1.6 | Ensure sshd Ciphers are configured (Automated) | the benchmark gives no command |
| 5.1.7 | Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated) | the benchmark gives no command |
| 5.1.8 | Ensure sshd DisableForwarding is enabled (Automated) | the benchmark gives no command |
| 5.1.9 | Ensure sshd GSSAPIAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.1.10 | Ensure sshd HostbasedAuthentication is disabled (Automated) | the benchmark gives no command |
| 5.1.11 | Ensure sshd IgnoreRhosts is enabled (Automated) | the benchmark gives no command |
| 5.1.12 | Ensure sshd KexAlgorithms is configured (Automated) | the benchmark gives no command |
| 5.1.13 | Ensure sshd LoginGraceTime is configured (Automated) | the benchmark gives no command |
| 5.1.14 | Ensure sshd LogLevel is configured (Automated) | the benchmark gives no command |
| 5.1.15 | Ensure sshd MACs are configured (Automated) | the benchmark gives no command |
| 5.1.16 | Ensure sshd MaxAuthTries is configured (Automated) | the benchmark gives no command |
| 5.1.17 | Ensure sshd MaxSessions is configured (Automated) | the benchmark gives no command |
| 5.1.18 | Ensure sshd MaxStartups is configured (Automated) | the benchmark gives no command |
| 5.1.19 | Ensure sshd PermitEmptyPasswords is disabled (Automated) | the benchmark gives no command |
| 5.1.20 | Ensure sshd PermitRootLogin is disabled (Automated) | the benchmark gives no command |
| 5.1.21 | Ensure sshd PermitUserEnvironment is disabled (Automated) | the benchmark gives no command |
| 5.1.22 | Ensure sshd UsePAM is enabled (Automated) | the benchmark gives no command |
| 5.2.2 | Ensure sudo commands use pty (Automated) | the benchmark gives no command |
| 5.2.3 | Ensure sudo log file exists (Automated) | the benchmark gives no command |
| 5.2.4 | Ensure users must provide password for escalation (Automated) | the benchmark gives no command |
| 5.2.5 | Ensure re-authentication for privilege escalation is not disabled globally (Automated) | the benchmark gives no command |
| 5.2.6 | Ensure sudo timestamp_timeout is configured (Automated) | the benchmark gives no command |
| 5.4.1.4 | Ensure strong password hashing algorithm is configured (Automated) | the benchmark gives no command |
| 5.4.1.6 | Ensure all users last password change date is in the past (Automated) | the benchmark gives no command |
| 5.4.2.5 | Ensure root path integrity (Automated) | the benchmark gives no command |
| 5.4.2.6 | Ensure root user umask is configured (Automated) | the benchmark gives no command |
| 5.4.3.1 | Ensure nologin is not listed in /etc/shells (Automated) | the benchmark gives no command |
| 6.1.1.1.2 | Ensure journald log file access is configured (Manual) | the benchmark gives no command |
| 6.1.1.1.3 | Ensure journald log file rotation is configured (Manual) | the benchmark gives no command |
| 6.1.2.8 | Ensure logrotate is configured (Manual) | the benchmark gives no command |
| 6.2.2.1 | Ensure audit log storage size is configured (Automated) | the benchmark gives no command |
| 6.2.2.2 | Ensure audit logs are not automatically deleted (Automated) | the benchmark gives no command |
| 6.2.2.3 | Ensure system is disabled when audit logs are full (Automated) | the benchmark gives no command |
| 6.2.2.4 | Ensure system warns when audit logs are low on space (Automated) | the benchmark gives no command |
| 7.1.12 | Ensure no files or directories without an owner and a group exist (Automated) | the benchmark gives no command |
| 7.1.13 | Ensure SUID and SGID files are reviewed (Manual) | the benchmark gives no command |
| 7.2.3 | Ensure all groups in /etc/passwd exist in /etc/group (Automated) | the benchmark gives no command |
| 7.2.5 | Ensure no duplicate UIDs exist (Automated) | the benchmark gives no command |
| 7.2.6 | Ensure no duplicate GIDs exist (Automated) | the benchmark gives no command |
| 7.2.7 | Ensure no duplicate user names exist (Automated) | the benchmark gives no command |
| 7.2.8 | Ensure no duplicate group names exist (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
