# Remediation steps - CIS Aliyun Linux 2 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure mounting of squashfs filesystems is disabled (Scored)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/squashfs.conf
and add the following line:

```text
install squashfs /bin/true
```

Run the following command to unload the squashfs module:

```text
# rmmod squashfs
```

## 1.1.2 Ensure /tmp is configured (Scored)

Level: L1

For new installations, during installation create a custom partition setup and specify a
separate partition for /tmp .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

```text
example:
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to mount /tmp.

```text
mount tmpfs /tmp -t tmpfs
```

## 1.1.3 Ensure nodev option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nodev /tmp
```

or
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nodev to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to remount /tmp :

```text
# mount -o remount,nodev /tmp
```

## 1.1.4 Ensure nosuid option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

OR
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nosuid to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

## 1.1.5 Ensure noexec option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

OR
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add noexec to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

## 1.1.6 Ensure separate partition exists for /var (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.7 Ensure separate partition exists for /var/tmp (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.8 Ensure nodev option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nodev /var/tmp
```

## 1.1.9 Ensure nosuid option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nosuid /var/tmp
```

## 1.1.10 Ensure noexec option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,noexec /var/tmp
```

## 1.1.11 Ensure separate partition exists for /var/log (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.12 Ensure separate partition exists for /var/log/audit (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.13 Ensure separate partition exists for /home (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.14 Ensure nodev option set on /home partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /home
partition. See the fstab(5) manual page for more information.

```text
# mount -o remount,nodev /home
```

## 1.1.15 Ensure nodev option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,nodev /dev/shm
```

## 1.1.16 Ensure nosuid option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,nosuid /dev/shm
```

## 1.1.17 Ensure noexec option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,noexec /dev/shm
```

## 1.1.18 Ensure sticky bit is set on all world-writable directories (Scored)

Level: L1

Run the following command to set the sticky bit on all world writable directories:

```text
# df --local -P | awk {'if (NR!=1) print $6'} | xargs -I '{}' find '{}' -xdev -type d -perm -0002 2>/dev/null | xargs chmod a+t
```

## 1.1.19 Disable Automounting (Scored)

Level: L1

Run the following command to disable autofs :

```text
# systemctl disable autofs
# systemctl stop autofs
```

## 1.2.1 Ensure package manager repositories are configured (Not Scored)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.2 Ensure GPG keys are configured (Not Scored)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.3 Ensure gpgcheck is globally activated (Scored)

Level: L1

Edit /etc/yum.conf and set 'gpgcheck=1' in the [main] section.
Edit any failing files in /etc/yum.repos.d/* and set all instances of gpgcheck to '1'.

## 1.3.1 Ensure AIDE is installed (Scored)

Level: L1

Run the following command to install aide :

```text
# yum install aide
```

Configure AIDE as appropriate for your environment. Consult the AIDE documentation for
options.
Initialize AIDE:

```text
# aide --init
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 1.3.2 Ensure filesystem integrity is regularly checked (Scored)

Level: L1

Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/sbin/aide --check
```

## 1.4.1 Ensure permissions on bootloader config are configured (Scored)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub2/grub.cfg
# chmod 600 /boot/grub2/grub.cfg
```

## 1.4.2 Ensure authentication required for single user mode (Scored)

Level: L1

Edit /usr/lib/systemd/system/rescue.service and
/usr/lib/systemd/system/emergency.service and set ExecStart to use /sbin/sulogin or
/usr/sbin/sulogin:

```text
ExecStart=-/bin/sh -c "/sbin/sulogin; /usr/bin/systemctl --fail --no-block default"
```

## 1.5.1 Ensure core dumps are restricted (Scored)

Level: L1

Add the following line to /etc/security/limits.conf or a /etc/security/limits.d/*
file:

```text
* hard core 0
```

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
fs.suid_dumpable = 0
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w fs.suid_dumpable=0
```

## 1.5.2 Ensure address space layout randomization (ASLR) is enabled (Scored)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
kernel.randomize_va_space = 2
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.5.3 Ensure prelink is disabled (Scored)

Level: L1

Run the following commands to restore binaries to normal and uninstall prelink :

```text
# prelink -ua
# yum remove prelink
```

## 1.6.1.1 Ensure SELinux is not disabled in bootloader configuration (Scored)

Level: L2

Edit /etc/default/grub and remove all instances of selinux=0 and enforcing=0 from all
CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX_DEFAULT="quiet"
GRUB_CMDLINE_LINUX=""
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.6.1.2 Ensure the SELinux state is enforcing (Scored)

Level: L2

Edit the /etc/selinux/config file to set the SELINUX parameter:

```text
SELINUX=enforcing
```

## 1.6.1.3 Ensure SELinux policy is configured (Scored)

Level: L2

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

## 1.6.1.4 Ensure SETroubleshoot is not installed (Scored)

Level: L2

Run the following command to uninstall s etroubleshoot :

```text
# yum remove setroubleshoot
```

## 1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not installed (Scored)

Level: L2

Run the following command to uninstall mcstrans:

```text
# yum remove mcstrans
```

## 1.6.1.6 Ensure no unconfined daemons exist (Scored)

Level: L2

Investigate any unconfined daemons found during the audit action. They may need to have
an existing security context assigned to them or a policy built for them.

## 1.6.2 Ensure SELinux is installed (Scored)

Level: L2

Run the following command to install libselinux :

```text
# yum install libselinux
```

## 1.7.1.1 Ensure message of the day is configured properly (Scored)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy, remove
any instances of \m , \r , \s ,\v. , or references to the OS platform

## 1.7.1.2 Ensure local login warning banner is configured properly (Not Scored)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform:

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
```

## 1.7.1.3 Ensure remote login warning banner is configured properly (Not Scored)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , or \v , or references to the OS platform:

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.7.1.4 Ensure permissions on /etc/motd are configured (Not Scored)

Level: L1

Run the following commands to set permissions on /etc/motd :

```text
# chown root:root /etc/motd
# chmod 644 /etc/motd
```

## 1.7.1.5 Ensure permissions on /etc/issue are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/issue :

```text
# chown root:root /etc/issue
# chmod 644 /etc/issue
```

## 1.7.1.6 Ensure permissions on /etc/issue.net are configured (Not Scored)

Level: L1

Run the following commands to set permissions on /etc/issue.net :

```text
# chown root:root /etc/issue.net
# chmod 644 /etc/issue.net
```

## 1.8 Ensure updates, patches, and additional security software are installed (Scored)

Level: L1

Use your package manager to update all packages on the system according to site policy.
The following command will install all available security updates:

```text
# yum update --security
```

## 2.1.1.1 Ensure time synchronization is in use (Not Scored)

Level: L1

On physical systems or virtual systems where host based time synchronization is not
available run one of the following commands to install either ntp or chrony :

```text
# yum install ntp
```

Or

```text
# yum install chrony
```

On virtual systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.

## 2.1.1.2 Ensure ntp is configured (Scored)

Level: L1

Add or edit restrict lines in /etc/ntp.conf to match the following:

```text
restrict -4 default kod nomodify notrap nopeer noquery
restrict -6 default kod nomodify notrap nopeer noquery
```

Add or edit server or pool lines to /etc/ntp.conf as appropriate:

```text
server <remote-server>
```

Add or edit the OPTIONS in /etc/sysconfig/ntpd to include ' -u ntp:ntp ':

```text
OPTIONS="-u ntp:ntp"
```

## 2.1.1.3 Ensure chrony is configured (Scored)

Level: L1

Add or edit server or pool lines to /etc/chrony.conf as appropriate:

```text
server <remote-server>
```

Add or edit the OPTIONS in /etc/sysconfig/chronyd to include '-u chrony':

```text
OPTIONS="-u chrony"
```

## 2.1.2 Ensure X Window System is not installed (Scored)

Level: L1

Run the following command to remove the X Windows System packages:

```text
# yum remove xorg-x11*
```

## 2.1.3 Ensure Avahi Server is not enabled (Scored)

Level: L1

Run the following command to disable avahi-daemon :

```text
# systemctl disable avahi-daemon
# systemctl stop avahi-daemon.socket
# systemctl disable avahi-daemon.socket
```

## 2.1.4 Ensure CUPS is not enabled (Scored)

Level: L1

Run the following command to disable cups :

```text
# systemctl disable cups
# systemctl stop cups
```

## 2.1.5 Ensure DHCP Server is not enabled (Scored)

Level: L1

Run the following command to disable dhcpd :

```text
# systemctl disable dhcpd
# systemctl stop dhcpd
```

## 2.1.6 Ensure LDAP server is not enabled (Scored)

Level: L1

Run the following command to disable slapd :

```text
# systemctl disable slapd
# systemctl stop slapd
```

## 2.1.7 Ensure NFS and RPC are not enabled (Scored)

Level: L1

Run the following commands to disable nfs, nfs-server and rpcbind:

```text
# systemctl disable nfs
# systemctl disable nfs-server
# systemctl disable rpcbind
# systemctl stop nfs
# systemctl stop nfs-server
# systemctl stop rpcbind
```

## 2.1.8 Ensure DNS Server is not enabled (Scored)

Level: L1

Run the following command to disable named :

```text
# systemctl disable named
# systemctl stop named
```

## 2.1.9 Ensure FTP Server is not enabled (Scored)

Level: L1

Run the following command to disable vsftpd :

```text
# systemctl disable vsftpd
# systemctl stop vsftpd
```

## 2.1.10 Ensure HTTP server is not enabled (Scored)

Level: L1

Run the following command to disable httpd :

```text
# systemctl disable httpd
# systemctl stop httpd
```

## 2.1.11 Ensure IMAP and POP3 server is not enabled (Scored)

Level: L1

Run the following command to disable dovecot :

```text
# systemctl disable dovecot
# systemctl stop dovecot
```

## 2.1.12 Ensure Samba is not enabled (Scored)

Level: L1

Run the following command to disable smb :

```text
# systemctl disable smb
# systemctl stop smb
```

## 2.1.13 Ensure HTTP Proxy Server is not enabled (Scored)

Level: L1

Run the following command to disable squid :

```text
# systemctl disable squid
# systemctl stop squid
```

## 2.1.14 Ensure SNMP Server is not enabled (Scored)

Level: L1

Run the following command to disable snmpd:

```text
# systemctl disable snmpd
```

## 2.1.15 Ensure mail transfer agent is configured for local-only mode (Scored)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section. If
the line already exists, change it to look like the line below:

```text
inet_interfaces = loopback-only
```

Restart postfix:

```text
# systemctl restart postfix
```

## 2.1.16 Ensure NIS Server is not enabled (Scored)

Level: L1

Run the following command to disable ypserv :

```text
# systemctl disable ypserv
# systemctl stop ypserv
```

## 2.1.17 Ensure rsh server is not enabled (Scored)

Level: L1

Run the following commands to disable rsh , rlogin , and rexec :

```text
# systemctl disable rsh.socket
# systemctl disable rlogin.socket
# systemctl disable rexec.socket
# systemctl stop rsh.socket
# systemctl stop rlogin.socket
# systemctl stop rexec.socket
```

## 2.1.18 Ensure telnet server is not enabled (Scored)

Level: L1

Run the following command to disable telnet:

```text
# systemctl disable telnet.socket
# systemctl stop telnet.socket
```

## 2.1.19 Ensure tftp server is not enabled (Scored)

Level: L1

Run the following command to disable tftp:

```text
# systemctl disable tftp.socket
# systemctl stop tftp.socket
# systemctl disable tftp.service
# systemctl stop tftp.service
```

## 2.1.20 Ensure rsync service is not enabled (Scored)

Level: L1

Run the following command to disable rsync :

```text
# systemctl disable rsyncd
# systemctl stop rsyncd
```

## 2.1.21 Ensure talk server is not enabled (Scored)

Level: L1

Run the following command to disable talk:

```text
# systemctl stop ntalk ntalk.socket
# systemctl disable ntalk ntalk.socket
```

## 2.2.1 Ensure NIS Client is not installed (Scored)

Level: L1

Run the following command to uninstall ypbind :

```text
# yum remove ypbind
```

## 2.2.2 Ensure rsh client is not installed (Scored)

Level: L1

Run the following command to uninstall rsh :

```text
# yum remove rsh
```

## 2.2.3 Ensure talk client is not installed (Scored)

Level: L1

Run the following command to uninstall talk :

```text
# yum remove talk
```

## 2.2.4 Ensure telnet client is not installed (Scored)

Level: L1

Run the following command to uninstall telnet :

```text
# yum remove telnet
```

## 2.2.5 Ensure LDAP client is not installed (Scored)

Level: L1

Run the following command to uninstall openldap-clients :

```text
# yum remove openldap-clients
```

## 3.1.1 Ensure IP forwarding is disabled (Scored)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.ip_forward = 0
net.ipv6.conf.all.forwarding = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.ip_forward=0
# sysctl -w net.ipv6.conf.all.forwarding=0
# sysctl -w net.ipv4.route.flush=1
# sysctl -w net.ipv6.route.flush=1
```

## 3.1.2 Ensure packet redirect sending is disabled (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.default.send_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.send_redirects=0
# sysctl -w net.ipv4.conf.default.send_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.1 Ensure source routed packets are not accepted (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_source_route = 0 net.ipv4.conf.default.accept_source_route = 0 net.ipv6.conf.all.accept_source_route = 0 net.ipv6.conf.default.accept_source_route = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_source_route=0
# sysctl -w net.ipv4.conf.default.accept_source_route=0
# sysctl -w net.ipv6.conf.all.accept_source_route=0
# sysctl -w net.ipv6.conf.default.accept_source_route=0
# sysctl -w net.ipv4.route.flush=1
# sysctl -w net.ipv6.route.flush=1
```

## 3.2.2 Ensure ICMP redirects are not accepted (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_redirects = 0 net.ipv4.conf.default.accept_redirects = 0 net.ipv6.conf.all.accept_redirects = 0 net.ipv6.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_redirects=0
# sysctl -w net.ipv4.conf.default.accept_redirects=0
# sysctl -w net.ipv6.conf.all.accept_redirects=0
# sysctl -w net.ipv6.conf.default.accept_redirects=0
# sysctl -w net.ipv4.route.flush=1
# sysctl -w net.ipv6.route.flush=1
```

## 3.2.3 Ensure secure ICMP redirects are not accepted (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.secure_redirects = 0 net.ipv4.conf.default.secure_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.secure_redirects=0
# sysctl -w net.ipv4.conf.default.secure_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.4 Ensure suspicious packets are logged (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.log_martians = 1
net.ipv4.conf.default.log_martians = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.log_martians=1
# sysctl -w net.ipv4.conf.default.log_martians=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.5 Ensure broadcast ICMP requests are ignored (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.6 Ensure bogus ICMP responses are ignored (Scored)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.7 Ensure Reverse Path Filtering is enabled (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.default.rp_filter = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.rp_filter=1
# sysctl -w net.ipv4.conf.default.rp_filter=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.8 Ensure TCP SYN Cookies is enabled (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.tcp_syncookies = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.tcp_syncookies=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.9 Ensure IPv6 router advertisements are not accepted (Scored)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.accept_ra = 0
net.ipv6.conf.default.accept_ra = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_ra=0
# sysctl -w net.ipv6.conf.default.accept_ra=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.1 Ensure TCP Wrappers is installed (Scored)

Level: L1

Run the following command to install tcp_wrappers :

```text
# yum install tcp_wrappers
```

## 3.3.2 Ensure /etc/hosts.allow is configured (Not Scored)

Level: L1

Run the following command to create /etc/hosts.allow :

```text
# echo "ALL: <net>/<mask>, <net>/<mask>, ..." >/etc/hosts.allow
```

where each \<net\>/\<mask\> combination (for example, "192.168.1.0/255.255.255.0")
represents one network block in use by your organization that requires access to this
system.

## 3.3.3 Ensure /etc/hosts.deny is configured (Not Scored)

Level: L1

Run the following command to create /etc/hosts.deny :

```text
# echo "ALL: ALL" >> /etc/hosts.deny
```

## 3.3.4 Ensure permissions on /etc/hosts.allow are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/hosts.allow :

```text
# chown root:root /etc/hosts.allow
# chmod 644 /etc/hosts.allow
```

## 3.3.5 Ensure permissions on /etc/hosts.deny are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/hosts.deny :

```text
# chown root:root /etc/hosts.deny
# chmod 644 /etc/hosts.deny
```

## 3.4.1 Ensure DCCP is disabled (Not Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install dccp /bin/true
```

## 3.4.2 Ensure SCTP is disabled (Not Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install sctp /bin/true
```

## 3.4.3 Ensure RDS is disabled (Not Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install rds /bin/true
```

## 3.4.4 Ensure TIPC is disabled (Not Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install tipc /bin/true
```

## 3.5.1.1 Ensure default deny firewall policy (Scored)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
# service iptables save
```

## 3.5.1.2 Ensure loopback traffic is configured (Scored)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
# service iptables save
```

## 3.5.1.3 Ensure outbound and established connections are configured (Not Scored)

Level: L1

Configure iptables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
# service iptables save
```

## 3.5.1.4 Ensure firewall rules exist for all open ports (Scored)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

For example:

```text
# ss -tunlp |awk 'NR!=1' |awk -F ' ' '{print $1":"$5}' |awk -F ':' '($2!="127.0.0.1"){print $1" "$NF}'| while read protocol port; do iptables -A INPUT -p $protocol --dport $port -m state --state NEW -j ACCEPT; done
# service iptables save
```

## 3.5.2.1 Ensure IPv6 default deny firewall policy (Scored)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.5.2.2 Ensure IPv6 loopback traffic is configured (Scored)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
# service iptables save
```

## 3.5.2.3 Ensure IPv6 outbound and established connections are configured (Not Scored)

Level: L1

Configure iptables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
# service iptables save
```

## 3.5.2.4 Ensure IPv6 firewall rules exist for all open ports (Not Scored)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
# service iptables save
```

## 3.5.3 Ensure iptables is installed (Scored)

Level: L1

Run the following command to install iptables :

```text
# yum install iptables
```

## 3.6 Disable IPv6 (Not Scored)

Level: L2

Edit /etc/default/grub and remove add ipv6.disable=1 to the GRUB_CMDLINE_LINUX
parameters:

```text
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 4.1.1.1 Ensure audit log storage size is configured (Not Scored)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site policy:

```text
max_log_file = <MB>
```

Run the following command：

```text
# service auditd restart
```

## 4.1.1.2 Ensure system is disabled when audit logs are full (Scored)

Level: L2

Set the following parameters in /etc/audit/auditd.conf:

```text
space_left_action = email
action_mail_acct = root
admin_space_left_action = halt
```

## 4.1.1.3 Ensure audit logs are not automatically deleted (Scored)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 4.1.2 Ensure auditd service is enabled (Scored)

Level: L2

Run the following command to enable auditd :

```text
# systemctl enable auditd
# systemctl start auditd
```

## 4.1.3 Ensure auditing for processes that start prior to auditd is enabled (Scored)

Level: L2

Edit /etc/default/grub and add audit=1 to GRUB_CMDLINE_LINUX:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 4.1.4 Ensure events that modify date and time information are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S adjtimex -S settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b64 -S clock_settime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

## 4.1.5 Ensure events that modify user/group information are collected (Scored)

Level: L2

```text
Add the following lines to the /etc/audit/rules.d/audit.rules file:
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
```

## 4.1.6 Ensure events that modify the system's network environment are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
-w /etc/sysconfig/network-scripts/ -p wa -k system-locale
```

For 64 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
-w /etc/sysconfig/network-scripts/ -p wa -k system-locale
```

## 4.1.7 Ensure events that modify the system's Mandatory Access Controls are collected (Scored)

Level: L2

Add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-w /etc/selinux/ -p wa -k MAC-policy
-w /usr/share/selinux/ -p wa -k MAC-policy
```

## 4.1.8 Ensure login and logout events are collected (Scored)

Level: L2

Add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-w /var/log/lastlog -p wa -k logins
-w /var/run/faillock/ -p wa -k logins
```

## 4.1.9 Ensure session initiation information is collected (Scored)

Level: L2

Add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k logins
-w /var/log/btmp -p wa -k logins
```

## 4.1.10 Ensure discretionary access control permission modification events are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

For 64 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b64 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

## 4.1.11 Ensure unsuccessful unauthorized file access attempts are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

For 64 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

## 4.1.12 Ensure use of privileged commands is collected (Scored)

Level: L2

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them. The
audit parameters associated with this are as follows:
-F path=" $1 " - will populate each file name found through the find command and
processed by awk. -F perm=x - will write an audit record if the file is executed. -F
auid\>=1000 - will write a record if the user executing the command is not a privileged user.
-F auid!= 4294967295 - will ignore Daemon events
All audit records should be tagged with the identifier "privileged".
Run the following command replacing \<partition\> with a list of partitions where
programs can be executed from on your system:

```text
# find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print \
"-a always,exit -F path=" $1 " -F perm=x -F auid>=1000 -F auid!=4294967295 \
-k privileged" }'
```

Add all resulting lines to the /etc/audit/rules.d/audit.rules file.

## 4.1.13 Ensure successful file system mounts are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

For 64 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

## 4.1.14 Ensure file deletion events by users are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

For 64 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

## 4.1.15 Ensure changes to system administration scope (sudoers) is collected (Scored)

Level: L2

Add the following line to the /etc/audit/rules.d/audit.rules file:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d/ -p wa -k scope
```

## 4.1.16 Ensure system administrator actions (sudolog) are collected (Scored)

Level: L2

Add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-w /var/log/sudo.log -p wa -k actions
```

## 4.1.17 Ensure kernel module loading and unloading is collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules
```

For 64 bit systems add the following lines to the /etc/audit/rules.d/audit.rules file:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

## 4.1.18 Ensure the audit configuration is immutable (Scored)

Level: L2

Add the following line to the end of the /etc/audit/rules.d/audit.rules file.

```text
-e 2
```

## 4.2.1.1 Ensure rsyslog Service is enabled (Scored)

Level: L1

Run the following command to enable rsyslog :

```text
# systemctl enable rsyslog
# systemctl start rsyslog
```

## 4.2.1.2 Ensure logging is configured (Not Scored)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files as
appropriate for your environment:

```text
*.emerg                                  :omusrmsg:*
mail.*                                  -/var/log/mail
mail.info                               -/var/log/mail.info
mail.warning                            -/var/log/mail.warn
mail.err                                 /var/log/mail.err
news.crit                               -/var/log/news/news.crit
news.err                                -/var/log/news/news.err
news.notice                             -/var/log/news/news.notice *.=warning;*.=err                       -/var/log/warn
*.crit                                   /var/log/warn *.*;mail.none;news.none                 -/var/log/messages
local0,local1.*                         -/var/log/localmessages local2,local3.*                         -/var/log/localmessages local4,local5.*                         -/var/log/localmessages local6,local7.*                         -/var/log/localmessages
```

Run the following command to reload the rsyslogd configuration:

```text
# pkill -HUP rsyslogd
```

## 4.2.1.3 Ensure rsyslog default file permissions configured (Scored)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and set $FileCreateMode to
0640 or more restrictive:

```text
$FileCreateMode 0640
```

Run the following command to reload the rsyslogd configuration:

```text
# pkill -HUP rsyslogd
```

## 4.2.1.4 Ensure rsyslog is configured to send logs to a remote log host (Scored)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and add the following line
(where loghost.example.com is the name of your central log host).

```text
*.* @@loghost.example.com
```

Run the following command to reload the rsyslogd configuration:

```text
# pkill -HUP rsyslogd
```

## 4.2.1.5 Ensure remote rsyslog messages are only accepted on designated log hosts. (Not Scored)

Level: L1

For hosts that are designated as log hosts, edit the /etc/rsyslog.conf file and un-
comment or add the following lines:

```text
$ModLoad imtcp
$InputTCPServerRun 514
```

For hosts that are not designated as log hosts, edit the /etc/rsyslog.conf file and
comment or remove the following lines:

```text
# $ModLoad imtcp
# $InputTCPServerRun 514
```

Run the following command to reload the rsyslogd configuration:

```text
# pkill -HUP rsyslogd
```

## 4.2.2 Ensure rsyslog is installed (Scored)

Level: L1

Install rsyslog using one of the following commands:

```text
# yum install rsyslog
```

## 4.2.3 Ensure permissions on all logfiles are configured (Scored)

Level: L1

Run the following command to set permissions on all existing log files:

```text
# find /var/log -type f -exec chmod 640 {} +
```

## 4.3 Ensure logrotate is configured (Not Scored)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated according
to site policy.

## 5.1.1 Ensure cron daemon is enabled (Scored)

Level: L1

Run the following command to enable cron :

```text
# systemctl enable crond
```

## 5.1.2 Ensure permissions on /etc/crontab are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab :

```text
# chown root:root /etc/crontab
# chmod 600 /etc/crontab
```

## 5.1.3 Ensure permissions on /etc/cron.hourly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.hourly :

```text
# chown root:root /etc/cron.hourly
# chmod 600 /etc/cron.hourly
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.daily :

```text
# chown root:root /etc/cron.daily
# chmod 600 /etc/cron.daily
```

## 5.1.5 Ensure permissions on /etc/cron.weekly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.weekly :

```text
# chown root:root /etc/cron.weekly
# chmod 600 /etc/cron.weekly
```

## 5.1.6 Ensure permissions on /etc/cron.monthly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.monthly :

```text
# chown root:root /etc/cron.monthly
# chmod 600 /etc/cron.monthly
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.d :

```text
# chown root:root /etc/cron.d
# chmod 600 /etc/cron.d
```

## 5.1.8 Ensure at/cron is restricted to authorized users (Scored)

Level: L1

Run the following commands to remove /etc/cron.deny and /etc/at.deny and create and
set permissions and ownership for /etc/cron.allow and /etc/at.allow :

```text
# rm /etc/cron.deny
# rm /etc/at.deny
# touch /etc/cron.allow
# touch /etc/at.allow
# chmod 600 /etc/cron.allow
# chmod 600 /etc/at.allow
# chown root:root /etc/cron.allow
# chown root:root /etc/at.allow
```

## 5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod 600 /etc/ssh/sshd_config
```

## 5.2.2 Ensure SSH Protocol is set to 2 (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.3 Ensure permissions on SSH private host key files are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on the private SSH host key
files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:ssh_keys {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod 0640 {} \;
```

## 5.2.4 Ensure permissions on SSH public host key files are configured (Scored)

Level: L1

Run the following commands to set permissions and ownership on the SSH host public key
files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod 0644 {} \;
#find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
```

## 5.2.5 Ensure SSH LogLevel is appropriate (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel VERBOSE
```

or

```text
LogLevel INFO
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.6 Ensure SSH X11 forwarding is disabled (Scored)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.7 Ensure SSH MaxAuthTries is set to 4 or less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.8 Ensure SSH IgnoreRhosts is enabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.9 Ensure SSH HostbasedAuthentication is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.10 Ensure SSH root login is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 5.2.11 Ensure SSH PermitEmptyPasswords is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.12 Ensure SSH PermitUserEnvironment is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.13 Ensure only strong MAC algorithms are used (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved MACs
Example:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.14 Ensure SSH Idle Timeout Interval is configured (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.15 Ensure SSH LoginGraceTime is set to one minute or less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.16 Ensure that strong Key Exchange algorithms are used (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of the site approved key exchange algorithms
Example:

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group14-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.17 Ensure only strong ciphers are used (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the Ciphers line to contain a comma
separated list of the site approved ciphers
Example:

```text
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.18 Ensure SSH access is limited (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
DenyUsers <userlist>
DenyGroups <grouplist>
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.2.19 Ensure SSH warning banner is configured (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

Restart sshd :

```text
systemctl restart sshd
```

## 5.3.1 Ensure password creation requirements are configured (Scored)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include the
appropriate options for pam_pwquality.so and to conform to site policy:

```text
password requisite pam_pwquality.so try_first_pass retry=3
```

Edit /etc/security/pwquality.conf to add or update the following settings to conform to
site policy:

```text
minlen = 14
dcredit = -1
ucredit = -1
ocredit = -1
lcredit = -1
```

## 5.3.2 Ensure lockout for failed password attempts is configured (Scored)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files and add the
following pam_faillock.so lines surrounding a pam_unix.so line modify the pam_unix.so
is [success=1 default=bad] as listed in both:

```text
auth required pam_faillock.so preauth audit silent deny=5 unlock_time=900 auth [success=1 default=bad] pam_unix.so
auth [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 auth sufficient pam_faillock.so authsucc audit deny=5 unlock_time=900
```

## 5.3.3 Ensure password reuse is limited (Scored)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include the
remember option and conform to site policy as shown:

```text
password sufficient pam_unix.so remember=5
```

or

```text
password required pam_pwhistory.so remember=5
```

## 5.3.4 Ensure password hashing algorithm is SHA-512 (Scored)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include the
sha512 option for pam_unix.so as shown:

```text
password sufficient pam_unix.so sha512
```

## 5.4.1.1 Ensure password expiration is 365 days or less (Scored)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 90
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 90 <user>
```

## 5.4.1.2 Ensure minimum days between password changes is 7 or more (Scored)

Level: L1

Set the PASS_MIN_DAYS parameter to 7 in /etc/login.defs :

```text
PASS_MIN_DAYS 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 7 <user>
```

## 5.4.1.3 Ensure password expiration warning days is 7 or more (Scored)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs :

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

## 5.4.1.4 Ensure inactive password lock is 30 days or less (Scored)

Level: L1

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

## 5.4.1.5 Ensure all users last password change date is in the past (Scored)

Level: L1

Investigate any users with a password change date in the future and correct them. Locking
the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.4.2 Ensure system accounts are non-login (Scored)

Level: L1

Set the shell for any accounts returned by the audit script to /sbin/nologin :

```text
# usermod -s /sbin/nologin <user>
```

The following script will automatically set all user shells required to /sbin/nologin and
lock the sync , shutdown , and halt users:

```text
#!/bin/bash
for user in `awk -F: '($3 < 1000) {print $1 }' /etc/passwd` ; do
  if [ $user != "root" ]; then
    usermod -L $user
    if [ $user != "sync" ] && [ $user != "shutdown" ] && [ $user != "halt" ];
then
      usermod -s /sbin/nologin $user
    fi
  fi
done
```

## 5.4.3 Ensure default group for the root account is GID 0 (Scored)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 5.4.4 Ensure default user umask is 027 or more restrictive (Scored)

Level: L1

Edit the /etc/bashrc, /etc/profile and /etc/profile.d/*.sh files (and the appropriate
files for any other shell supported on your system) and add or edit any umask parameters
as follows:

```text
umask 027
```

## 5.4.5 Ensure default user shell timeout is 900 seconds or less (Scored)

Level: L2

Edit the /etc/bashrc and /etc/profile files (and the appropriate files for any other shell
supported on your system) and add or edit any umask parameters as follows:

```text
TMOUT=600
```

## 5.5 Ensure root login is restricted to system console (Not Scored)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.6 Ensure access to the su command is restricted (Scored)

Level: L1

Add the following line to the /etc/pam.d/su file:

```text
auth required pam_wheel.so use_uid
```

Create a comma separated list of users in the wheel statement in the /etc/group file:

```text
wheel:x:10:root,<user list>
```

## 6.1.1 Audit system file permissions (Not Scored)

Level: L2

Correct any discrepancies found and rerun the audit until output is clean or risk is
mitigated or accepted.

## 6.1.2 Ensure permissions on /etc/passwd are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/passwd :

```text
# chown root:root /etc/passwd
# chmod 644 /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/shadow are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/shadow :

```text
# chown root:root /etc/shadow
# chmod 000 /etc/shadow
```

## 6.1.4 Ensure permissions on /etc/group are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/group :

```text
# chown root:root /etc/group
# chmod 644 /etc/group
```

## 6.1.5 Ensure permissions on /etc/gshadow are configured (Scored)

Level: L1

Run the following chown to set permissions on /etc/gshadow :

```text
# chown root:root /etc/gshadow
# chmod 000 /etc/gshadow
```

## 6.1.6 Ensure permissions on /etc/passwd- are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/passwd- :

```text
# chown root:root /etc/passwd-
# chmod u-x,go-wx /etc/passwd-
```

## 6.1.7 Ensure permissions on /etc/shadow- are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/shadow-:

```text
# chown root:root /etc/shadow-
# chmod 000 /etc/shadow-
```

## 6.1.8 Ensure permissions on /etc/group- are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/group- :

```text
# chown root:root /etc/group-
# chmod u-x,go-wx /etc/group-
```

## 6.1.9 Ensure permissions on /etc/gshadow- are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/gshadow- :

```text
# chown root:root /etc/gshadow-
# chmod 000 /etc/gshadow-
```

## 6.1.10 Ensure no world writable files exist (Not Scored)

Level: L1

Removing write access for the "other" category ( chmod o-w \<filename\> ) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 6.1.11 Ensure no unowned files or directories exist (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.12 Ensure no ungrouped files or directories exist (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.13 Audit SUID executables (Not Scored)

Level: L1

Ensure that no rogue SUID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.1.14 Audit SGID executables (Not Scored)

Level: L1

Ensure that no rogue SGID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.2.1 Ensure password fields are not empty (Scored)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following command
to lock the account until it can be determined why it does not have a password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.2 Ensure no legacy "+" entries exist in /etc/passwd (Scored)

Level: L1

Remove any legacy '+' entries from /etc/passwd if they exist.

## 6.2.3 Ensure no legacy "+" entries exist in /etc/shadow (Scored)

Level: L1

Remove any legacy '+' entries from /etc/shadow if they exist.

## 6.2.4 Ensure no legacy "+" entries exist in /etc/group (Scored)

Level: L1

Remove any legacy '+' entries from /etc/group if they exist.

## 6.2.5 Ensure root is the only UID 0 account (Scored)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.6 Ensure root PATH Integrity (Scored)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.7 Ensure all users' home directories exist (Scored)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory. Users without an assigned home directory should be removed or
assigned a home directory as appropriate.

## 6.2.8 Ensure users' home directories permissions are 750 or more restrictive (Scored)

Level: L1

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.

## 6.2.9 Ensure users own their home directories (Scored)

Level: L1

Change the ownership of any home directories that are not owned by the defined user to
the correct user.

## 6.2.10 Ensure users' dot files are not group or world writable (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.

## 6.2.11 Ensure no users have .forward files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.

## 6.2.12 Ensure no users have .netrc files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc files and determine the action to be taken in
accordance with site policy.

## 6.2.13 Ensure users' .netrc Files are not group or world accessible (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc file permissions and determine the action to be
taken in accordance with site policy.

## 6.2.14 Ensure no users have .rhosts files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .rhosts files and determine the action to be taken in
accordance with site policy.

## 6.2.15 Ensure all groups in /etc/passwd exist in /etc/group (Scored)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.16 Ensure no duplicate UIDs exist (Scored)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned by
the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.17 Ensure no duplicate GIDs exist (Scored)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files owned by
the shared GID to determine which group they are supposed to belong to.

## 6.2.18 Ensure no duplicate user names exist (Scored)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.19 Ensure no duplicate group names exist (Scored)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have unique
GIDs.
