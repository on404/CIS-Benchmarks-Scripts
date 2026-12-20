# Remediation steps - CIS SUSE Linux Enterprise 11 Benchmark v2.1.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of cramfs filesystems is disabled (Automated)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install cramfs /bin/true
```

Run the following command to unload the cramfs module:

```text
# rmmod cramfs
```

## 1.1.1.2 Ensure mounting of freevxfs filesystems is disabled (Automated)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install freevxfs /bin/true
```

Run the following command to unload the freevxfs module:

```text
# rmmod freevxfs
```

## 1.1.1.3 Ensure mounting of jffs2 filesystems is disabled (Automated)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install jffs2 /bin/true
```

Run the following command to unload the jffs2 module:

```text
# rmmod jffs2
```

## 1.1.1.4 Ensure mounting of hfs filesystems is disabled (Automated)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install hfs /bin/true
```

Run the following command to unload the hfs module:

```text
# rmmod hfs
```

## 1.1.1.5 Ensure mounting of hfsplus filesystems is disabled (Automated)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install hfsplus /bin/true
```

Run the following command to unload the hfsplus module:

```text
# rmmod hfsplus
```

## 1.1.1.6 Ensure mounting of squashfs filesystems is disabled (Automated)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install squashfs /bin/true
```

Run the following command to unload the squashfs module:

```text
# rmmod squashfs
```

## 1.1.1.7 Ensure mounting of udf filesystems is disabled (Automated)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install udf /bin/true
```

Run the following command to unload the udf module:

```text
# rmmod udf
```

## 1.1.1.8 Ensure mounting of FAT filesystems is disabled (Automated)

Level: L2

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install vfat /bin/true
```

Run the following command to unload the vfat module:

```text
# rmmod vfat
```

## 1.1.2 Ensure separate partition exists for /tmp (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /tmp .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.3 Ensure nodev option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nodev /tmp
```

## 1.1.4 Ensure nosuid option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

## 1.1.5 Ensure noexec option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

## 1.1.6 Ensure separate partition exists for /var (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.7 Ensure separate partition exists for /var/tmp (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.8 Ensure nodev option set on /var/tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nodev /var/tmp
```

## 1.1.9 Ensure nosuid option set on /var/tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nosuid /var/tmp
```

## 1.1.10 Ensure noexec option set on /var/tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,noexec /var/tmp
```

## 1.1.11 Ensure separate partition exists for /var/log (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.12 Ensure separate partition exists for /var/log/audit (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.13 Ensure separate partition exists for /home (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.14 Ensure nodev option set on /home partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /home
partition. See the fstab(5) manual page for more information.

```text
# mount -o remount,nodev /home
```

## 1.1.15 Ensure nodev option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,nodev /dev/shm
```

## 1.1.16 Ensure nosuid option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,nosuid /dev/shm
```

## 1.1.17 Ensure noexec option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,noexec /dev/shm
```

## 1.1.18 Ensure nodev option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.19 Ensure nosuid option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.20 Ensure noexec option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.21 Ensure sticky bit is set on all world-writable directories (Automated)

Level: L1

Run the following command to set the sticky bit on all world writable directories:

```text
# df --local -P | awk {'if (NR!=1) print $6'} | xargs -I '{}' find '{}' -xdev -type d -perm -0002 2>/dev/null | xargs chmod a+t
```

## 1.1.22 Disable Automounting (Automated)

Level: L1 Server , L2 Workstation

Run the following command to disable autofs :

```text
# chkconfig autofs off
```

## 1.2.1 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.2 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.3.1 Ensure AIDE is installed (Automated)

Level: L1

Run the following command to install aide :

```text
# zypper install aide
```

Configure AIDE as appropriate for your environment. Consult the AIDE documentation for
options.
Initialize AIDE:

```text
# aide --init
# mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

The name of the aide.db.new database may be different on your system.

## 1.3.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/bin/aide --check
```

## 1.4.1 Ensure permissions on bootloader config are configured (Automated)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub/menu.lst
# chmod og-rwx /boot/grub/menu.lst
```

## 1.4.2 Ensure bootloader password is set (Automated)

Level: L1

Create an encrypted password with grub-md5-crypt :

```text
# grub-md5-crypt
Password: <password>
Retype Password: <password>
<encrypted-password>
```

Copy and paste the \<encrypted-password\> into the global section of /boot/grub/menu.lst:

```text
password --md5 <encrypted-password>
```

## 1.4.3 Ensure authentication required for single user mode (Automated)

Level: L1

Edit /etc/inittab and set ~~:S:respawn to ' /sbin/sulogin ':

```text
~~:S:respawn:/sbin/sulogin
```

1.5 Additional Process Hardening

## 1.5.1 Ensure core dumps are restricted (Automated)

Level: L1

Add the following line to the /etc/security/limits.conf file:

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

## 1.5.2 Ensure XD/NX support is enabled (Manual)

Level: L1

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
You may need to enable NX or XD support in your bios.

## 1.5.3 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
kernel.randomize_va_space = 2
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.5.4 Ensure prelink is disabled (Automated)

Level: L1

Run the following commands to restore binaries to normal and uninstall prelink :

```text
# prelink -ua
# zypper remove prelink
```

## 1.6.1.1 Ensure SELinux is not disabled in bootloader configuration (Automated)

Level: L2

Edit /boot/grub/menu.lst and remove all instances of selinux=0 and enforcing=0 on all
kernel lines.

## 1.6.1.2 Ensure the SELinux state is enforcing (Automated)

Level: L2

Edit the /etc/selinux/config file to set the SELINUX parameter:

```text
SELINUX=enforcing
```

## 1.6.1.3 Ensure SELinux policy is configured (Automated)

Level: L2

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

## 1.6.1.4 Ensure SETroubleshoot is not installed (Automated)

Level: L2

Run the following command to uninstall s etroubleshoot :

```text
# zypper remove setroubleshoot
```

## 1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not installed (Automated)

Level: L2

Run the following command to uninstall mcstrans :

```text
# zypper remove mcstrans
```

## 1.6.1.6 Ensure no unconfined daemons exist (Automated)

Level: L2

Investigate any unconfined daemons found during the audit action. They may need to have
an existing security context assigned to them or a policy built for them.

## 1.6.2.1 Ensure AppArmor is not disabled in bootloader configuration (Automated)

Level: L2

Edit /boot/grub/menu.lst and remove all instances of apparmor=0 on all kernel lines.

## 1.6.2.2 Ensure all AppArmor Profiles are enforcing (Automated)

Level: L2

Run the following command to set all profiles to enforce mode:

```text
# enforce /etc/apparmor.d/*
```

Any unconfined processes may need to have a profile created or activated for them and
then be restarted.

## 1.6.3 Ensure SELinux or AppArmor are installed (Automated)

Level: L2

Install SELinux or apparmor using one of the following commands:

```text
# zypper install libselinux1
# zypper install libapparmor1 apparmor-utils
```

The previous commands install SELinux, use the appropriate package if AppArmor is
desired.

## 1.7.1.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy, remove
any instances of \m , \r , \s , or \v.

## 1.7.1.2 Ensure local login warning banner is configured properly (Manual)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , or \v :

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
```

## 1.7.1.3 Ensure remote login warning banner is configured properly (Manual)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , or \v :

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.7.1.4 Ensure permissions on /etc/motd are configured (Manual)

Level: L1

Run the following commands to set permissions on /etc/motd :

```text
# chown root:root /etc/motd
# chmod 644 /etc/motd
```

## 1.7.1.5 Ensure permissions on /etc/issue are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue :

```text
# chown root:root /etc/issue
# chmod 644 /etc/issue
```

## 1.7.1.6 Ensure permissions on /etc/issue.net are configured (Manual)

Level: L1

Run the following commands to set permissions on /etc/issue.net :

```text
# chown root:root /etc/issue.net
# chmod 644 /etc/issue.net
```

## 1.7.2 Ensure GDM login banner is configured (Automated)

Level: L1

Create the /etc/dconf/profile/gdm file with the following contents:

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Create or edit the banner-message-enable and banner-message-text options in
/etc/dconf/db/gdm.d/01-banner-message:

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='Authorized uses only. All activity may be monitored and reported.'
```

Run the following command to update the system databases:

```text
# dconf update
```

## 1.8 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Use your package manager to update all packages on the system according to site policy.
The following command will install all available updates:

```text
# zypper update
```

## 2.1.1 Ensure chargen services are not enabled (Automated)

Level: L1

Run the following commands to disable chargen and chargen-udp :

```text
# chkconfig chargen off
# chkconfig chargen-udp off
```

## 2.1.2 Ensure daytime services are not enabled (Automated)

Level: L1

Run the following commands to disable daytime - and daytime -udp:

```text
# chkconfig daytime-off
# chkconfig daytime-udp off
```

## 2.1.3 Ensure discard services are not enabled (Automated)

Level: L1

Run the following commands to disable discard and discard -udp:

```text
# chkconfig discard off
# chkconfig discard-udp off
```

## 2.1.4 Ensure echo services are not enabled (Automated)

Level: L1

Run the following commands to disable echo and echo -udp:

```text
# chkconfig echo off
# chkconfig echo-udp off
```

## 2.1.5 Ensure time services are not enabled (Automated)

Level: L1

Run the following commands to disable time and time-udp:

```text
# chkconfig time off
# chkconfig time-udp off
```

## 2.1.6 Ensure rsh server is not enabled (Automated)

Level: L1

Run the following commands to disable rsh , rlogin , and rexec :

```text
# chkconfig rexec off
# chkconfig rlogin off
# chkconfig rsh off
```

## 2.1.7 Ensure talk server is not enabled (Automated)

Level: L1

Run the following command to disable talk:

```text
# chkconfig talk off
```

## 2.1.8 Ensure telnet server is not enabled (Automated)

Level: L1

Run the following command to disable telnet:

```text
# chkconfig telnet off
```

## 2.1.9 Ensure tftp server is not enabled (Automated)

Level: L1

Run the following command to disable tftp:

```text
# chkconfig tftp off
```

## 2.1.10 Ensure rsync service is not enabled (Automated)

Level: L1

Run the following command to disable rsync:

```text
# chkconfig rsync off
```

## 2.1.11 Ensure xinetd is not enabled (Automated)

Level: L1

Run one of the following command to disable xinetd :

```text
# chkconfig xinetd off
```

## 2.2.1.1 Ensure time synchronization is in use (Manual)

Level: L1

On physical systems or virtual systems where host based time synchronization is not
available run one of the following commands to install either ntp or chrony :

```text
# zypper install ntp
# zypper install chrony
```

On virtual systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.

## 2.2.1.2 Ensure ntp is configured (Automated)

Level: L1

Add or edit restrict lines in /etc/ntp.conf to match the following:

```text
restrict -4 default kod limited nomodify notrap nopeer noquery
restrict -6 default kod limited nomodify notrap nopeer noquery
```

Add or edit server or pool lines to /etc/ntp.conf as appropriate:

```text
server <remote-server>
```

Add or edit the NTPD_OPTIONS in /etc/sysconfig/ntp to include '-u ntp:ntp':

```text
NTPD_OPTIONS="-u ntp:ntp"
```

## 2.2.2 Ensure X Window System is not installed (Automated)

Level: L1

Run the following command to remove the X Windows System packages:

```text
# zypper remove xorg-x11*
```

## 2.2.3 Ensure Avahi Server is not enabled (Automated)

Level: L1

Run the following command to disable avahi-daemon :

```text
# chkconfig avahi-daemon off
```

## 2.2.4 Ensure CUPS is not enabled (Automated)

Level: L1 Server , L2 Workstation

Run the following command to disable cups :

```text
# chkconfig cups off
```

## 2.2.5 Ensure DHCP Server is not enabled (Automated)

Level: L1

Run the following command to disable dhcpd :

```text
# chkconfig dhcpd off
```

## 2.2.6 Ensure LDAP server is not enabled (Automated)

Level: L1

Run the following command to disable ldap :

```text
# chkconfig ldap off
```

## 2.2.7 Ensure NFS and RPC are not enabled (Automated)

Level: L1

Run the following commands to disable nfs and rpcbind :

```text
# chkconfig nfs off
# chkconfig rpcbind off
```

## 2.2.8 Ensure DNS Server is not enabled (Automated)

Level: L1

Run the following command to disable named :

```text
# chkconfig named off
```

## 2.2.9 Ensure FTP Server is not enabled (Automated)

Level: L1

Run the following command to disable vsftpd :

```text
# chkconfig vsftpd off
```

## 2.2.10 Ensure HTTP server is not enabled (Automated)

Level: L1

Run the following command to disable apache2 :

```text
# chkconfig apache2 off
```

## 2.2.11 Ensure IMAP and POP3 server is not enabled (Automated)

Level: L1

Run the following command to disable cyrus :

```text
# chkconfig cyrus off
```

## 2.2.12 Ensure Samba is not enabled (Automated)

Level: L1

Run the following command to disable smb :

```text
# chkconfig smb off
```

## 2.2.13 Ensure HTTP Proxy Server is not enabled (Automated)

Level: L1

Run the following command to disable squid:

```text
# chkconfig squid off
```

## 2.2.14 Ensure SNMP Server is not enabled (Automated)

Level: L1

Run the following command to disable snmpd:

```text
# chkconfig snmpd off
```

## 2.2.15 Ensure mail transfer agent is configured for local-only mode (Automated)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section. If
the line already exists, change it to look like the line below:

```text
inet_interfaces = loopback-only
```

Restart postfix:

```text
# service postfix restart
```

## 2.2.16 Ensure NIS Server is not enabled (Automated)

Level: L1

Run the following command to disable ypserv :

```text
# chkconfig ypserv off
```

## 2.2.17 Ensure rsync service is not enabled (Automated)

Level: L1

Run the following command to disable rsyncd:

```text
# chkconfig rsyncd off
```

## 2.3.1 Ensure NIS Client is not installed (Automated)

Level: L1

Run the following command to uninstall ypbind :

```text
# zypper remove ypbind
```

## 2.3.2 Ensure rsh client is not installed (Automated)

Level: L1

Run the following command to uninstall rsh:

```text
# zypper remove rsh
```

## 2.3.3 Ensure talk client is not installed (Automated)

Level: L1

Run the following command to uninstall talk:

```text
# zypper remove talk
```

## 2.3.4 Ensure telnet client is not installed (Automated)

Level: L1

Run the following command to uninstall telnet:

```text
# zypper remove telnet
```

## 2.3.5 Ensure LDAP client is not installed (Automated)

Level: L1

Run the following command to uninstall openldap2-client:

```text
# zypper remove openldap2-client
```

## 3.1.1 Ensure IP forwarding is disabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.ip_forward = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.ip_forward=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.1.2 Ensure packet redirect sending is disabled (Automated)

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

3.2 Network Parameters (Host and Router)
The following network parameters are intended for use on both host only and router
systems. A system acts as a router if it has at least two interfaces and is configured to
perform routing functions.

## 3.2.1 Ensure source routed packets are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_source_route = 0 net.ipv4.conf.default.accept_source_route = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_source_route=0
# sysctl -w net.ipv4.conf.default.accept_source_route=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.2 Ensure ICMP redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_redirects = 0 net.ipv4.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_redirects=0
# sysctl -w net.ipv4.conf.default.accept_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.3 Ensure secure ICMP redirects are not accepted (Automated)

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

## 3.2.4 Ensure suspicious packets are logged (Automated)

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

## 3.2.5 Ensure broadcast ICMP requests are ignored (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.6 Ensure bogus ICMP responses are ignored (Automated)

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

## 3.2.7 Ensure Reverse Path Filtering is enabled (Automated)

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

## 3.2.8 Ensure TCP SYN Cookies is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.tcp_syncookies = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.tcp_syncookies=1
# sysctl -w net.ipv4.route.flush=1
```

3.3 IPv6
IPv6 is a networking protocol that supersedes IPv4. It has more routable addresses and has
built in security. If IPv6 is to be used, follow this section of the benchmark to configure
IPv6, otherwise disable IPv6.

## 3.3.1 Ensure IPv6 router advertisements are not accepted (Manual)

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

## 3.3.2 Ensure IPv6 redirects are not accepted (Manual)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.accept_redirects = 0 net.ipv6.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_redirects=0
# sysctl -w net.ipv6.conf.default.accept_redirects=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.3 Ensure IPv6 is disabled (Manual)

Level: L1

Edit /boot/grub/menu.lst to include 'ipv6.disable=1' on all kernel lines.

## 3.4.1 Ensure TCP Wrappers is installed (Automated)

Level: L1

Run the following command to install tcpd :

```text
# zypper install tcpd
```

## 3.4.2 Ensure /etc/hosts.allow is configured (Automated)

Level: L1

Run the following command to create /etc/hosts.allow :

```text
# echo "ALL: <net>/<mask>, <net>/<mask>, ..." >/etc/hosts.allow
```

where each \<net\>/\<mask\> combination (for example, "192.168.1.0/255.255.255.0")
represents one network block in use by your organization that requires access to this
system.

## 3.4.3 Ensure /etc/hosts.deny is configured (Automated)

Level: L1

Run the following command to create /etc/hosts.deny :

```text
# echo "ALL: ALL" >> /etc/hosts.deny
```

## 3.4.4 Ensure permissions on /etc/hosts.allow are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/hosts.allow :

```text
# chown root:root /etc/hosts.allow
# chmod 644 /etc/hosts.allow
```

## 3.4.5 Ensure permissions on /etc/hosts.deny are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/hosts.deny :

```text
# chown root:root /etc/hosts.deny
# chmod 644 /etc/hosts.deny
```

## 3.5.1 Ensure DCCP is disabled (Manual)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install dccp /bin/true
```

## 3.5.2 Ensure SCTP is disabled (Manual)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install sctp /bin/true
```

## 3.5.3 Ensure RDS is disabled (Manual)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install rds /bin/true
```

## 3.5.4 Ensure TIPC is disabled (Manual)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install tipc /bin/true
```

## 3.6.1 Ensure iptables is installed (Automated)

Level: L1

Run the following command to install iptables :

```text
# zypper install iptables
```

## 3.6.2 Ensure default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.6.3 Ensure loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.6.4 Ensure outbound and established connections are configured (Manual)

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
```

## 3.6.5 Ensure firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.7 Ensure wireless interfaces are disabled (Manual)

Level: L1 Server , L2 Workstation

Run the following command to disable any wireless interfaces:

```text
# ip link set <interface> down
```

Disable any wireless interfaces in your network configuration.

## 4.1.1.1 Ensure audit log storage size is configured (Manual)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site policy:

```text
max_log_file = <MB>
```

## 4.1.1.2 Ensure system is disabled when audit logs are full (Automated)

Level: L2

Set the following parameters in /etc/audit/auditd.conf:

```text
space_left_action = email
action_mail_acct = root
admin_space_left_action = halt
```

## 4.1.1.3 Ensure audit logs are not automatically deleted (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 4.1.2 Ensure auditd service is enabled (Automated)

Level: L2

Run the following command to enable auditd:

```text
# chkconfig auditd on
```

## 4.1.3 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Edit /boot/grub/menu.lst to include audit=1 on all kernel lines.

## 4.1.4 Ensure events that modify date and time information are collected (Automated)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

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

## 4.1.5 Ensure events that modify user/group information are collected (Automated)

Level: L2

Add the following lines to the /etc/audit/audit.rules file:

```text
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
```

## 4.1.6 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network/ -p wa -k system-locale
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network/ -p wa -k system-locale
```

## 4.1.7 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

Level: L2

On systems using SELinux add the following line to the /etc/audit/audit.rules file:

```text
-w /etc/selinux/ -p wa -k MAC-policy
-w /usr/share/selinux/ -p wa -k MAC-policy
```

On systems using AppArmor add the following line to the /etc/audit/audit.rules file:

```text
-w /etc/apparmor/ -p wa -k MAC-policy
-w /etc/apparmor.d/ -p wa -k MAC-policy
```

## 4.1.8 Ensure login and logout events are collected (Automated)

Level: L2

Add the following lines to the /etc/audit/audit.rules file:

```text
-w /var/log/faillog -p wa -k logins
-w /var/log/lastlog -p wa -k logins
-w /var/log/tallylog -p wa -k logins
```

## 4.1.9 Ensure session initiation information is collected (Automated)

Level: L2

Add the following lines to the /etc/audit/audit.rules file:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k logins
-w /var/log/btmp -p wa -k logins
```

## 4.1.10 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S chmod -S fchmod -S fchmodat -F auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown -S fchown -S fchownat -S lchown -F
auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
```

## 4.1.11 Ensure unsuccessful unauthorized file access attempts are collected (Automated)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
```

## 4.1.12 Ensure use of privileged commands is collected (Automated)

Level: L2

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them. The
audit parameters associated with this are as follows:
-F path=" $1 " - will populate each file name found through the find command and
processed by awk.
-F perm=x - will write an audit record if the file is executed.
-F auid\>=500 - will write a record if the user executing the command is not a privileged
user.
-F auid!= 4294967295 - will ignore Daemon events
All audit records should be tagged with the identifier "privileged".
Run the following command replacing with a list of partitions where programs can be
executed from on your system:

```text
# find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print \
"-a always,exit -F path=" $1 " -F perm=x -F auid>=500 -F auid!=4294967295 \
-k privileged" }'
```

Add all resulting lines to the /etc/audit/audit.rules file.

## 4.1.13 Ensure successful file system mounts are collected (Automated)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
```

## 4.1.14 Ensure file deletion events by users are collected (Automated)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=500 -F auid!=4294967295 -k delete
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F
auid>=500 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=500 -F auid!=4294967295 -k delete
```

## 4.1.15 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2

Add the following line to the /etc/audit/audit.rules file:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d/ -p wa -k scope
```

## 4.1.16 Ensure system administrator actions (sudolog) are collected (Automated)

Level: L2

Add the following lines to the /etc/audit/audit.rules file:

```text
-w /var/log/sudo.log -p wa -k actions
```

## 4.1.17 Ensure kernel module loading and unloading is collected (Automated)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

## 4.1.18 Ensure the audit configuration is immutable (Automated)

Level: L2

Add the following line to the end of the /etc/audit/audit.rules file.

```text
-e 2
```

## 4.2.1.1 Ensure rsyslog Service is enabled (Automated)

Level: L1

Run the following command to enable syslog:

```text
# chkconfig syslog on
```

Edit the /etc/sysconfig/syslog file and set SYSLOG_DAEMON is set to "rsyslogd":

```text
SYSLOG_DAEMON="rsyslogd"
```

## 4.2.1.2 Ensure logging is configured (Manual)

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

## 4.2.1.3 Ensure rsyslog default file permissions configured (Automated)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and set $FileCreateMode to
0640 or more restrictive:

```text
$FileCreateMode 0640
```

## 4.2.1.4 Ensure rsyslog is configured to send logs to a remote log host (Automated)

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

## 4.2.1.5 Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual)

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

## 4.2.2.1 Ensure syslog-ng service is enabled (Automated)

Level: L1

Run the following command to enable syslog:

```text
# chkconfig syslog on
```

Edit the /etc/sysconfig/syslog file and set SYSLOG_DAEMON is set to " syslog-ng ":

```text
SYSLOG_DAEMON="syslog-ng"
```

## 4.2.2.2 Ensure logging is configured (Manual)

Level: L1

Edit the log lines in the /etc/syslog-ng/syslog-ng.conf file as appropriate for your
environment:

```text
log { source(src); source(chroots); filter(f_console); destination(console); };
log { source(src); source(chroots); filter(f_console); destination(xconsole); };
log { source(src); source(chroots); filter(f_newscrit); destination(newscrit); };
log { source(src); source(chroots); filter(f_newserr); destination(newserr); };
log { source(src); source(chroots); filter(f_newsnotice); destination(newsnotice); };
log { source(src); source(chroots); filter(f_mailinfo); destination(mailinfo); };
log { source(src); source(chroots); filter(f_mailwarn); destination(mailwarn); };
log { source(src); source(chroots); filter(f_mailerr);  destination(mailerr); };
log { source(src); source(chroots); filter(f_mail); destination(mail); }; log { source(src); source(chroots); filter(f_acpid); destination(acpid); flags(final); };
log { source(src); source(chroots); filter(f_acpid_full); destination(devnull); flags(final); };
log { source(src); source(chroots); filter(f_acpid_old); destination(acpid); flags(final); };
log { source(src); source(chroots); filter(f_netmgm); destination(netmgm); flags(final); };
log { source(src); source(chroots); filter(f_local); destination(localmessages); };
log { source(src); source(chroots); filter(f_messages); destination(messages); };
log { source(src); source(chroots); filter(f_iptables); destination(firewall); };
log { source(src); source(chroots); filter(f_warn); destination(warn); };
```

Run the following command to reload the syslog-ng configuration:

```text
# pkill -HUP syslog-ng
```

## 4.2.2.3 Ensure syslog-ng default file permissions configured (Automated)

Level: L1

Edit the /etc/syslog-ng/syslog-ng.conf and set perm option to 0640 or more restrictive:

```text
options { chain_hostnames(off); flush_lines(0); perm(0640); stats_freq(3600); threaded(yes); };
```

## 4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log host (Manual)

Level: L1

Edit the /etc/syslog-ng/syslog-ng.conf file and add the following lines (where
logfile.example.com is the name of your central log host).

```text
destination logserver { tcp("logfile.example.com" port(514)); };
log { source(src); destination(logserver); };
```

Run the following command to reload the syslog-ng configuration:

```text
# pkill -HUP syslog-ng
```

## 4.2.2.5 Ensure remote syslog-ng messages are only accepted on designated log hosts (Manual)

Level: L1

On designated log hosts edit the /etc/syslog-ng/syslog-ng.conf file and configure the
following lines are appropriately:

```text
source net{ tcp(); };
destination remote { file("/var/log/remote/${FULLHOST}-log"); };
log { source(net); destination(remote); };
```

On non designated log hosts edit the /etc/syslog-ng/syslog-ng.conf file and remove or
edit any sources that accept network sourced log messages.
Run the following command to reload the syslog-ng configuration:

```text
# pkill -HUP syslog-ng
```

## 4.2.3 Ensure rsyslog or syslog-ng is installed (Automated)

Level: L1

Install rsyslog or syslog-ng using one of the following commands:

```text
# zypper install rsyslog
# zypper install syslog-ng
```

## 4.2.4 Ensure permissions on all logfiles are configured (Automated)

Level: L1

Run the following command to set permissions on all existing log files:

```text
# find /var/log -type f -exec chmod g-wx,o-rwx {} +
```

## 4.3 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated according
to site policy.

## 5.1.1 Ensure cron daemon is enabled (Automated)

Level: L1

Run the following command to enable cron:

```text
# chkconfig cron on
```

## 5.1.2 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 5.1.3 Ensure permissions on /etc/cron.hourly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.hourly:

```text
# chown root:root /etc/cron.hourly
# chmod og-rwx /etc/cron.hourly
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.daily:

```text
# chown root:root /etc/cron.daily
# chmod og-rwx /etc/cron.daily
```

## 5.1.5 Ensure permissions on /etc/cron.weekly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.weekly :

```text
# chown root:root /etc/cron.weekly
# chmod og-rwx /etc/cron.weekly
```

## 5.1.6 Ensure permissions on /etc/cron.monthly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.monthly:

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.d:

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

## 5.1.8 Ensure at/cron is restricted to authorized users (Automated)

Level: L1

Run the following commands to remove /etc/cron.deny and /etc/at.deny and create and
set permissions and ownership for /etc/cron.allow and /etc/at.allow:

```text
# rm /etc/cron.deny
# rm /etc/at.deny
# touch /etc/cron.allow
# touch /etc/at.allow
# chmod og-rwx /etc/cron.allow
# chmod og-rwx /etc/at.allow
# chown root:root /etc/cron.allow
# chown root:root /etc/at.allow
```

## 5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod og-rwx /etc/ssh/sshd_config
```

## 5.2.2 Ensure SSH Protocol is set to 2 (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

## 5.2.3 Ensure SSH LogLevel is set to INFO (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel INFO
```

## 5.2.4 Ensure SSH X11 forwarding is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 5.2.5 Ensure SSH MaxAuthTries is set to 4 or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 5.2.6 Ensure SSH IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 5.2.7 Ensure SSH HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 5.2.8 Ensure SSH root login is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 5.2.9 Ensure SSH PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 5.2.10 Ensure SSH PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 5.2.11 Ensure only approved MAC algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter in accordance with site policy. The
following includes all supported and accepted MACs:

```text
MACs hmac-sha2-512,hmac-sha2-256
```

## 5.2.12 Ensure SSH Idle Timeout Interval is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

## 5.2.13 Ensure SSH LoginGraceTime is set to one minute or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

## 5.2.14 Ensure SSH access is limited (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameters as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
DenyUsers <userlist>
DenyGroups <grouplist>
```

## 5.2.15 Ensure SSH warning banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

5.3 Configure PAM
PAM (Pluggable Authentication Modules) is a service that implements modular
authentication modules on UNIX systems. PAM is implemented as a set of shared objects
that are loaded and executed when a program needs to authenticate a user. Files for PAM
are typically located in the /etc/pam.d directory. PAM must be carefully configured to
secure system authentication. While this section covers some of PAM, please consult other
PAM resources to fully understand the configuration capabilities.

## 5.3.1 Ensure password creation requirements are configured (Automated)

Level: L1

Edit the /etc/pam.d/common-password file to include the appropriate options for
pam_cracklib.so and to conform to site policy:

```text
password requisite pam_cracklib.so try_first_pass retry=3 minlen=14 dcredit=-1 ucredit=-1 ocredit=-1 lcredit=-1
```

## 5.3.2 Ensure lockout for failed password attempts is configured (Automated)

Level: L1

Edit the /etc/pam.d/common-auth file and add the following pam_tally2.so line:

```text
auth required pam_tally2.so onerr=fail audit silent deny=5 unlock_time=900
```

Edit the /etc/pam.d/common-account file and add the following pam_tally2.so line:

```text
account required pam_tally2.so
```

## 5.3.3 Ensure password reuse is limited (Automated)

Level: L1

Edit the /etc/pam.d/common-password file to include the remember option and conform to
site policy as shown:

```text
password required pam_pwhistory.so remember=5
```

## 5.3.4 Ensure password hashing algorithm is SHA-512 (Automated)

Level: L1

Edit the /etc/pam.d/common-password file to include the sha512 option for pam_unix.so as
shown:

```text
password required pam_unix.so sha512
```

## 5.4.1.1 Ensure password expiration is 365 days or less (Automated)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 90
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 90 <user>
```

## 5.4.1.2 Ensure minimum days between password changes is 7 or more (Automated)

Level: L1

Set the PASS_MIN_DAYS parameter to 7 in /etc/login.defs :

```text
PASS_MIN_DAYS 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 7 <user>
```

## 5.4.1.3 Ensure password expiration warning days is 7 or more (Automated)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs :

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

## 5.4.1.4 Ensure inactive password lock is 30 days or less (Automated)

Level: L1

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

## 5.4.1.5 Ensure all users last password change date is in the past (Automated)

Level: L1

Investigate any users with a password change date in the future and correct them. Locking
the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.4.2 Ensure system accounts are non-login (Automated)

Level: L1

Set the shell for any accounts returned by the audit script to /sbin/nologin:

```text
# usermod -s /sbin/nologin <user>
```

The following script will automatically set all user shells required to /sbin/nologin and
lock the sync, shutdown, and halt users:

```text
#!/bin/bash
for user in `awk -F: '($3 < 500) {print $1 }' /etc/passwd` ; do
  if [ $user != "root" ]; then
    usermod -L $user
    if [ $user != "sync" ] && [ $user != "shutdown" ] && [ $user != "halt" ];
then
      usermod -s /sbin/nologin $user
    fi
  fi
done
```

## 5.4.3 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0:

```text
# usermod -g 0 root
```

## 5.4.4 Ensure default user umask is 027 or more restrictive (Automated)

Level: L1

Edit the /etc/bash.bashrc.local, /etc/profile.local and /etc/profile.d/*.sh files
(and the appropriate files for any other shell supported on your system) and add or edit
any umask parameters as follows:

```text
umask 027
```

## 5.4.5 Ensure default user shell timeout is 900 seconds or less (Automated)

Level: L2

Edit the /etc/bashrc and /etc/profile files (and the appropriate files for any other shell
supported on your system) and add or edit any umask parameters as follows:

```text
TMOUT=600
```

## 5.5 Ensure root login is restricted to system console (Manual)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.6 Ensure access to the su command is restricted (Automated)

Level: L1

Add the following line to the /etc/pam.d/su file:

```text
auth required pam_wheel.so use_uid
```

Create a comma separated list of users in the wheel statement in the /etc/group file:

```text
wheel:x:10:root,<user list>
```

## 6.1.1 Audit system file permissions (Manual)

Level: L2

Correct any discrepancies found and rerun the audit until output is clean or risk is
mitigated or accepted.

## 6.1.2 Ensure permissions on /etc/passwd are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/passwd:

```text
# chown root:root /etc/passwd
# chmod 644 /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/shadow are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/shadow:

```text
# chown root:shadow /etc/shadow
# chmod o-rwx,g-wx /etc/shadow
```

## 6.1.4 Ensure permissions on /etc/group are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/group:

```text
# chown root:root /etc/group
# chmod 644 /etc/group
```

## 6.1.5 Ensure permissions on /etc/passwd.old are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/passwd.old:

```text
# chown root:root /etc/passwd.old
# chmod u-x,go-wx /etc/passwd.old
```

## 6.1.6 Ensure permissions on /etc/shadow.old are configured (Automated)

Level: L1

Run the one of the following chown commands as appropriate and the chmod to set
permissions on /etc/shadow.old:

```text
# chown root:root /etc/shadow.old
# chown root:shadow /etc/shadow.old
# chmod o-rwx,g-rw /etc/shadow.old
```

## 6.1.7 Ensure permissions on /etc/group.old are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/group.old:

```text
# chown root:root /etc/group.old
# chmod u-x,go-wx /etc/group.old
```

## 6.1.8 Ensure no world writable files exist (Automated)

Level: L1

Removing write access for the "other" category (chmod o-w \<filename\>) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 6.1.9 Ensure no unowned files or directories exist (Automated)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.10 Ensure no ungrouped files or directories exist (Automated)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.11 Audit SUID executables (Manual)

Level: L1

Ensure that no rogue SUID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.1.12 Audit SGID executables (Manual)

Level: L1

Ensure that no rogue SGID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.
6.2 User and Group Settings
This section provides guidance on securing aspects of the users and groups.
Note: The recommendations in this section check local users and groups. Any users or
groups from other sources such as LDAP will not be audited. In a domain environment
similar checks should be performed against domain users and groups.

## 6.2.1 Ensure password fields are not empty (Automated)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following command
to lock the account until it can be determined why it does not have a password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.2 Ensure no legacy "+" entries exist in /etc/passwd (Automated)

Level: L1

Remove any legacy '+' entries from /etc/passwd if they exist.

## 6.2.3 Ensure no legacy "+" entries exist in /etc/shadow (Automated)

Level: L1

Remove any legacy '+' entries from /etc/shadow if they exist.

## 6.2.4 Ensure no legacy "+" entries exist in /etc/group (Automated)

Level: L1

Remove any legacy '+' entries from /etc/group if they exist.

## 6.2.5 Ensure root is the only UID 0 account (Automated)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.6 Ensure root PATH Integrity (Automated)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.7 Ensure all users' home directories exist (Automated)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory. Users without an assigned home directory should be removed or
assigned a home directory as appropriate.

## 6.2.8 Ensure users' home directories permissions are 750 or more restrictive (Automated)

Level: L1

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.

## 6.2.9 Ensure users own their home directories (Automated)

Level: L1

Change the ownership of any home directories that are not owned by the defined user to
the correct user.

## 6.2.10 Ensure users' dot files are not group or world writable (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.

## 6.2.11 Ensure no users have .forward files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.

## 6.2.12 Ensure no users have .netrc files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc files and determine the action to be taken in
accordance with site policy.

## 6.2.13 Ensure users' .netrc Files are not group or world accessible (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc file permissions and determine the action to be
taken in accordance with site policy.

## 6.2.14 Ensure no users have .rhosts files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .rhosts files and determine the action to be taken in
accordance with site policy.

## 6.2.15 Ensure all groups in /etc/passwd exist in /etc/group (Automated)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.16 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned by
the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.17 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files owned by
the shared GID to determine which group they are supposed to belong to.

## 6.2.18 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.19 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have unique
GIDs.

## 6.2.20 Ensure shadow group is empty (Automated)

Level: L1

Remove all users from the shadow group, and change the primary group of any users with
shadow as their primary group.
Appendix: Recommendation Summary
Table
Control Set
Correctly
Yes No
1 Initial Setup
1.1 Filesystem Configuration
1.1.1 Disable unused filesystems
1.1.1.1 Ensure mounting of cramfs filesystems is disabled
 
(Automated)
1.1.1.2 Ensure mounting of freevxfs filesystems is disabled
 
(Automated)
1.1.1.3 Ensure mounting of jffs2 filesystems is disabled
 
(Automated)
1.1.1.4 Ensure mounting of hfs filesystems is disabled (Automated)  
1.1.1.5 Ensure mounting of hfsplus filesystems is disabled
 
(Automated)
1.1.1.6 Ensure mounting of squashfs filesystems is disabled
 
(Automated)
1.1.1.7 Ensure mounting of udf filesystems is disabled (Automated)  
1.1.1.8 Ensure mounting of FAT filesystems is disabled
 
(Automated)
1.1.2 Ensure separate partition exists for /tmp (Automated)  
 1.1.3 Ensure nodev option set on /tmp partition (Automated)
 1.1.4 Ensure nosuid option set on /tmp partition (Automated)
 1.1.5 Ensure noexec option set on /tmp partition (Automated)
1.1.6 Ensure separate partition exists for /var (Automated)  
1.1.7 Ensure separate partition exists for /var/tmp (Automated)  
1.1.8 Ensure nodev option set on /var/tmp partition (Automated)  
1.1.9 Ensure nosuid option set on /var/tmp partition
 
(Automated)
1.1.10 Ensure noexec option set on /var/tmp partition
 
(Automated)
1.1.11 Ensure separate partition exists for /var/log (Automated)  
1.1.12 Ensure separate partition exists for /var/log/audit
 
(Automated)
1.1.13 Ensure separate partition exists for /home (Automated)  
1.1.14 Ensure nodev option set on /home partition (Automated)  
1.1.15 Ensure nodev option set on /dev/shm partition
 
(Automated)
1.1.16 Ensure nosuid option set on /dev/shm partition
 
(Automated)
1.1.17 Ensure noexec option set on /dev/shm partition
 
(Automated)
1.1.18 Ensure nodev option set on removable media partitions
 
(Manual)
1.1.19 Ensure nosuid option set on removable media partitions
 
(Manual)
1.1.20 Ensure noexec option set on removable media partitions
 
(Manual)
1.1.21 Ensure sticky bit is set on all world-writable directories
 
(Automated)
 1.1.22 Disable Automounting (Automated)
1.2 Configure Software Updates
1.2.1 Ensure package manager repositories are configured
 
(Manual)
1.2.2 Ensure GPG keys are configured (Manual)  
1.3 Filesystem Integrity Checking
1.3.1 Ensure AIDE is installed (Automated)  
1.3.2 Ensure filesystem integrity is regularly checked
 
(Automated)
1.4 Secure Boot Settings
1.4.1 Ensure permissions on bootloader config are configured
 
(Automated)
1.4.2 Ensure bootloader password is set (Automated)  
1.4.3 Ensure authentication required for single user mode
 
(Automated)
1.5 Additional Process Hardening
1.5.1 Ensure core dumps are restricted (Automated)  
1.5.2 Ensure XD/NX support is enabled (Manual)  
1.5.3 Ensure address space layout randomization (ASLR) is
 
enabled (Automated)
1.5.4 Ensure prelink is disabled (Automated)  
1.6 Mandatory Access Control
1.6.1 Configure SELinux
1.6.1.1 Ensure SELinux is not disabled in bootloader configuration
 
(Automated)
1.6.1.2 Ensure the SELinux state is enforcing (Automated)  
1.6.1.3 Ensure SELinux policy is configured (Automated)  
1.6.1.4 Ensure SETroubleshoot is not installed (Automated)  
1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not
 
installed (Automated)
1.6.1.6 Ensure no unconfined daemons exist (Automated)  
1.6.2 Configure AppArmor
1.6.2.1 Ensure AppArmor is not disabled in bootloader
 
configuration (Automated)
1.6.2.2 Ensure all AppArmor Profiles are enforcing (Automated)  
1.6.3 Ensure SELinux or AppArmor are installed (Automated)  
1.7 Warning Banners
1.7.1 Command Line Warning Banners
1.7.1.1 Ensure message of the day is configured properly
 
(Automated)
1.7.1.2 Ensure local login warning banner is configured properly
 
(Manual)
1.7.1.3 Ensure remote login warning banner is configured properly
 
(Manual)
1.7.1.4 Ensure permissions on /etc/motd are configured (Manual)  
1.7.1.5 Ensure permissions on /etc/issue are configured
 
(Automated)
1.7.1.6 Ensure permissions on /etc/issue.net are configured
 
(Manual)
1.7.2 Ensure GDM login banner is configured (Automated)  
1.8 Ensure updates, patches, and additional security software
 
are installed (Manual)
2 Services
2.1 inetd Services
 2.1.1 Ensure chargen services are not enabled (Automated)
 2.1.2 Ensure daytime services are not enabled (Automated)
 2.1.3 Ensure discard services are not enabled (Automated)
2.1.4 Ensure echo services are not enabled (Automated)  
2.1.5 Ensure time services are not enabled (Automated)  
2.1.6 Ensure rsh server is not enabled (Automated)  
2.1.7 Ensure talk server is not enabled (Automated)  
2.1.8 Ensure telnet server is not enabled (Automated)  
2.1.9 Ensure tftp server is not enabled (Automated)  
2.1.10 Ensure rsync service is not enabled (Automated)  
2.1.11 Ensure xinetd is not enabled (Automated)  
2.2 Special Purpose Services
2.2.1 Time Synchronization
2.2.1.1 Ensure time synchronization is in use (Manual)  
2.2.1.2 Ensure ntp is configured (Automated)  
2.2.2 Ensure X Window System is not installed (Automated)  
2.2.3 Ensure Avahi Server is not enabled (Automated)  
2.2.4 Ensure CUPS is not enabled (Automated)  
2.2.5 Ensure DHCP Server is not enabled (Automated)  
2.2.6 Ensure LDAP server is not enabled (Automated)  
2.2.7 Ensure NFS and RPC are not enabled (Automated)  
2.2.8 Ensure DNS Server is not enabled (Automated)  
2.2.9 Ensure FTP Server is not enabled (Automated)  
2.2.10 Ensure HTTP server is not enabled (Automated)  
2.2.11 Ensure IMAP and POP3 server is not enabled (Automated)  
2.2.12 Ensure Samba is not enabled (Automated)  
2.2.13 Ensure HTTP Proxy Server is not enabled (Automated)  
2.2.14 Ensure SNMP Server is not enabled (Automated)  
2.2.15 Ensure mail transfer agent is configured for local-only mode
 
(Automated)
2.2.16 Ensure NIS Server is not enabled (Automated)  
2.2.17 Ensure rsync service is not enabled (Automated)  
2.3 Service Clients
2.3.1 Ensure NIS Client is not installed (Automated)  
2.3.2 Ensure rsh client is not installed (Automated)  
2.3.3 Ensure talk client is not installed (Automated)  
2.3.4 Ensure telnet client is not installed (Automated)  
2.3.5 Ensure LDAP client is not installed (Automated)  
3 Network Configuration
3.1 Network Parameters (Host Only)
3.1.1 Ensure IP forwarding is disabled (Automated)  
3.1.2 Ensure packet redirect sending is disabled (Automated)  
3.2 Network Parameters (Host and Router)
3.2.1 Ensure source routed packets are not accepted (Automated)  
3.2.2 Ensure ICMP redirects are not accepted (Automated)  
3.2.3 Ensure secure ICMP redirects are not accepted (Automated)  
3.2.4 Ensure suspicious packets are logged (Automated)  
3.2.5 Ensure broadcast ICMP requests are ignored (Automated)  
3.2.6 Ensure bogus ICMP responses are ignored (Automated)  
3.2.7 Ensure Reverse Path Filtering is enabled (Automated)  
3.2.8 Ensure TCP SYN Cookies is enabled (Automated)  
3.3 IPv6
3.3.1 Ensure IPv6 router advertisements are not accepted
 
(Manual)
3.3.2 Ensure IPv6 redirects are not accepted (Manual)  
3.3.3 Ensure IPv6 is disabled (Manual)  
3.4 TCP Wrappers
3.4.1 Ensure TCP Wrappers is installed (Automated)  
3.4.2 Ensure /etc/hosts.allow is configured (Automated)  
3.4.3 Ensure /etc/hosts.deny is configured (Automated)  
3.4.4 Ensure permissions on /etc/hosts.allow are configured
 
(Automated)
3.4.5 Ensure permissions on /etc/hosts.deny are configured
 
(Automated)
3.5 Uncommon Network Protocols
3.5.1 Ensure DCCP is disabled (Manual)  
3.5.2 Ensure SCTP is disabled (Manual)  
3.5.3 Ensure RDS is disabled (Manual)  
3.5.4 Ensure TIPC is disabled (Manual)  
3.6 Firewall Configuration
3.6.1 Ensure iptables is installed (Automated)  
3.6.2 Ensure default deny firewall policy (Automated)  
3.6.3 Ensure loopback traffic is configured (Automated)  
3.6.4 Ensure outbound and established connections are
 
configured (Manual)
3.6.5 Ensure firewall rules exist for all open ports (Automated)  
3.7 Ensure wireless interfaces are disabled (Manual)  
4 Logging and Auditing
4.1 Configure System Accounting (auditd)
4.1.1 Configure Data Retention
4.1.1.1 Ensure audit log storage size is configured (Manual)  
4.1.1.2 Ensure system is disabled when audit logs are full
 
(Automated)
4.1.1.3 Ensure audit logs are not automatically deleted
 
(Automated)
4.1.2 Ensure auditd service is enabled (Automated)  
4.1.3 Ensure auditing for processes that start prior to auditd is
 
enabled (Automated)
4.1.4 Ensure events that modify date and time information are
 
collected (Automated)
4.1.5 Ensure events that modify user/group information are
 
collected (Automated)
4.1.6 Ensure events that modify the system's network
 
environment are collected (Automated)
4.1.7 Ensure events that modify the system's Mandatory Access
 
Controls are collected (Automated)
4.1.8 Ensure login and logout events are collected (Automated)  
4.1.9 Ensure session initiation information is collected
 
(Automated)
4.1.10 Ensure discretionary access control permission
 
modification events are collected (Automated)
4.1.11 Ensure unsuccessful unauthorized file access attempts are
 
collected (Automated)
4.1.12 Ensure use of privileged commands is collected
 
(Automated)
4.1.13 Ensure successful file system mounts are collected
 
(Automated)
4.1.14 Ensure file deletion events by users are collected
 
(Automated)
4.1.15 Ensure changes to system administration scope (sudoers) is
 
collected (Automated)
4.1.16 Ensure system administrator actions (sudolog) are collected
 
(Automated)
4.1.17 Ensure kernel module loading and unloading is collected
 
(Automated)
4.1.18 Ensure the audit configuration is immutable (Automated)  
4.2 Configure Logging
4.2.1 Configure rsyslog
4.2.1.1 Ensure rsyslog Service is enabled (Automated)  
4.2.1.2 Ensure logging is configured (Manual)  
4.2.1.3 Ensure rsyslog default file permissions configured
 
(Automated)
4.2.1.4 Ensure rsyslog is configured to send logs to a remote log
 
host (Automated)
4.2.1.5 Ensure remote rsyslog messages are only accepted on
 
designated log hosts. (Manual)
4.2.2 Configure syslog-ng
4.2.2.1 Ensure syslog-ng service is enabled (Automated)  
4.2.2.2 Ensure logging is configured (Manual)  
4.2.2.3 Ensure syslog-ng default file permissions configured
 
(Automated)
4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log
 
host (Manual)
4.2.2.5 Ensure remote syslog-ng messages are only accepted on
 
designated log hosts (Manual)
4.2.3 Ensure rsyslog or syslog-ng is installed (Automated)  
4.2.4 Ensure permissions on all logfiles are configured
 
(Automated)
4.3 Ensure logrotate is configured (Manual)  
5 Access, Authentication and Authorization
5.1 Configure cron
5.1.1 Ensure cron daemon is enabled (Automated)  
5.1.2 Ensure permissions on /etc/crontab are configured
 
(Automated)
5.1.3 Ensure permissions on /etc/cron.hourly are configured
 
(Automated)
5.1.4 Ensure permissions on /etc/cron.daily are configured
 
(Automated)
5.1.5 Ensure permissions on /etc/cron.weekly are configured
 
(Automated)
5.1.6 Ensure permissions on /etc/cron.monthly are configured
 
(Automated)
5.1.7 Ensure permissions on /etc/cron.d are configured
 
(Automated)
5.1.8 Ensure at/cron is restricted to authorized users
 
(Automated)
5.2 SSH Server Configuration
5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured
 
(Automated)
5.2.2 Ensure SSH Protocol is set to 2 (Automated)  
5.2.3 Ensure SSH LogLevel is set to INFO (Automated)  
5.2.4 Ensure SSH X11 forwarding is disabled (Automated)  
5.2.5 Ensure SSH MaxAuthTries is set to 4 or less (Automated)  
5.2.6 Ensure SSH IgnoreRhosts is enabled (Automated)  
5.2.7 Ensure SSH HostbasedAuthentication is disabled
 
(Automated)
5.2.8 Ensure SSH root login is disabled (Automated)  
5.2.9 Ensure SSH PermitEmptyPasswords is disabled
 
(Automated)
5.2.10 Ensure SSH PermitUserEnvironment is disabled
 
(Automated)
5.2.11 Ensure only approved MAC algorithms are used
 
(Automated)
5.2.12 Ensure SSH Idle Timeout Interval is configured (Automated)  
5.2.13 Ensure SSH LoginGraceTime is set to one minute or less
 
(Automated)
5.2.14 Ensure SSH access is limited (Automated)  
5.2.15 Ensure SSH warning banner is configured (Automated)  
5.3 Configure PAM
5.3.1 Ensure password creation requirements are configured
 
(Automated)
5.3.2 Ensure lockout for failed password attempts is configured
 
(Automated)
5.3.3 Ensure password reuse is limited (Automated)  
5.3.4 Ensure password hashing algorithm is SHA-512
 
(Automated)
5.4 User Accounts and Environment
5.4.1 Set Shadow Password Suite Parameters
5.4.1.1 Ensure password expiration is 365 days or less (Automated)  
5.4.1.2 Ensure minimum days between password changes is 7 or
 
more (Automated)
5.4.1.3 Ensure password expiration warning days is 7 or more
 
(Automated)
5.4.1.4 Ensure inactive password lock is 30 days or less
 
(Automated)
5.4.1.5 Ensure all users last password change date is in the past
 
(Automated)
5.4.2 Ensure system accounts are non-login (Automated)  
5.4.3 Ensure default group for the root account is GID 0
 
(Automated)
5.4.4 Ensure default user umask is 027 or more restrictive
 
(Automated)
5.4.5 Ensure default user shell timeout is 900 seconds or less
 
(Automated)
5.5 Ensure root login is restricted to system console (Manual)  
5.6 Ensure access to the su command is restricted (Automated)  
6 System Maintenance
6.1 System File Permissions
6.1.1 Audit system file permissions (Manual)  
6.1.2 Ensure permissions on /etc/passwd are configured
 
(Automated)
6.1.3 Ensure permissions on /etc/shadow are configured
 
(Automated)
6.1.4 Ensure permissions on /etc/group are configured
 
(Automated)
6.1.5 Ensure permissions on /etc/passwd.old are configured
 
(Automated)
6.1.6 Ensure permissions on /etc/shadow.old are configured
 
(Automated)
6.1.7 Ensure permissions on /etc/group.old are configured
 
(Automated)
6.1.8 Ensure no world writable files exist (Automated)  
6.1.9 Ensure no unowned files or directories exist (Automated)  
6.1.10 Ensure no ungrouped files or directories exist (Automated)  
6.1.11 Audit SUID executables (Manual)  
6.1.12 Audit SGID executables (Manual)  
6.2 User and Group Settings
6.2.1 Ensure password fields are not empty (Automated)  
6.2.2 Ensure no legacy "+" entries exist in /etc/passwd
 
(Automated)
6.2.3 Ensure no legacy "+" entries exist in /etc/shadow
 
(Automated)
6.2.4 Ensure no legacy "+" entries exist in /etc/group
 
(Automated)
6.2.5 Ensure root is the only UID 0 account (Automated)  
6.2.6 Ensure root PATH Integrity (Automated)  
6.2.7 Ensure all users' home directories exist (Automated)  
6.2.8 Ensure users' home directories permissions are 750 or
 
more restrictive (Automated)
6.2.9 Ensure users own their home directories (Automated)  
6.2.10 Ensure users' dot files are not group or world writable
 
(Automated)
6.2.11 Ensure no users have .forward files (Automated)  
6.2.12 Ensure no users have .netrc files (Automated)  
6.2.13 Ensure users' .netrc Files are not group or world accessible
 
(Automated)
 6.2.14 Ensure no users have .rhosts files (Automated)
6.2.15 Ensure all groups in /etc/passwd exist in /etc/group
 
(Automated)
6.2.16 Ensure no duplicate UIDs exist (Automated)  
6.2.17 Ensure no duplicate GIDs exist (Automated)  
6.2.18 Ensure no duplicate user names exist (Automated)  
6.2.19 Ensure no duplicate group names exist (Automated)  
6.2.20 Ensure shadow group is empty (Automated)  
Appendix: CIS Controls v7 IG 1 Mapped
Recommendations
Recommendation Set
Correctly
Yes No
1.1.2 Ensure separate partition exists for /tmp  
1.1.5 Ensure noexec option set on /tmp partition  
1.1.10 Ensure noexec option set on /var/tmp partition  
1.1.17 Ensure noexec option set on /dev/shm partition  
1.1.20 Ensure noexec option set on removable media partitions  
1.1.22 Disable Automounting  
1.2.1 Ensure package manager repositories are configured  
1.2.2 Ensure GPG keys are configured  
1.6.1.1 Ensure SELinux is not disabled in bootloader configuration  
1.6.1.2 Ensure the SELinux state is enforcing  
1.6.1.3 Ensure SELinux policy is configured  
1.6.1.4 Ensure SETroubleshoot is not installed  
1.6.2.1 Ensure AppArmor is not disabled in bootloader
 
configuration
1.6.2.2 Ensure all AppArmor Profiles are enforcing  
1.6.3 Ensure SELinux or AppArmor are installed  
1.7.1.4 Ensure permissions on /etc/motd are configured  
1.7.1.5 Ensure permissions on /etc/issue are configured  
1.7.1.6 Ensure permissions on /etc/issue.net are configured  
1.8 Ensure updates, patches, and additional security software
 
are installed
2.1.1 Ensure chargen services are not enabled  
2.1.2 Ensure daytime services are not enabled  
2.1.3 Ensure discard services are not enabled  
2.1.4 Ensure echo services are not enabled  
2.1.5 Ensure time services are not enabled  
2.1.6 Ensure rsh server is not enabled  
2.1.11 Ensure xinetd is not enabled  
2.2.2 Ensure X Window System is not installed  
2.2.14 Ensure SNMP Server is not enabled  
2.2.16 Ensure NIS Server is not enabled  
2.3.1 Ensure NIS Client is not installed  
2.3.2 Ensure rsh client is not installed  
2.3.3 Ensure talk client is not installed  
2.3.4 Ensure telnet client is not installed  
2.3.5 Ensure LDAP client is not installed  
3.2.4 Ensure suspicious packets are logged  
3.3.3 Ensure IPv6 is disabled  
3.4.4 Ensure permissions on /etc/hosts.allow are configured  
3.4.5 Ensure permissions on /etc/hosts.deny are configured  
3.6.1 Ensure iptables is installed  
3.6.2 Ensure default deny firewall policy  
3.6.3 Ensure loopback traffic is configured  
3.6.4 Ensure outbound and established connections are
 
configured
3.6.5 Ensure firewall rules exist for all open ports  
4.1.1.2 Ensure system is disabled when audit logs are full  
4.1.1.3 Ensure audit logs are not automatically deleted  
4.1.2 Ensure auditd service is enabled  
4.1.3 Ensure auditing for processes that start prior to auditd is
 
enabled
4.1.6 Ensure events that modify the system's network
 
environment are collected
4.1.12 Ensure use of privileged commands is collected  
4.1.13 Ensure successful file system mounts are collected  
4.1.14 Ensure file deletion events by users are collected  
 4.1.18 Ensure the audit configuration is immutable
 4.2.1.1 Ensure rsyslog Service is enabled
 4.2.1.2 Ensure logging is configured
4.2.1.3 Ensure rsyslog default file permissions configured  
4.2.2.1 Ensure syslog-ng service is enabled  
4.2.2.2 Ensure logging is configured  
4.2.2.3 Ensure syslog-ng default file permissions configured  
4.2.3 Ensure rsyslog or syslog-ng is installed  
4.2.4 Ensure permissions on all logfiles are configured  
5.1.2 Ensure permissions on /etc/crontab are configured  
5.1.3 Ensure permissions on /etc/cron.hourly are configured  
5.1.4 Ensure permissions on /etc/cron.daily are configured  
5.1.5 Ensure permissions on /etc/cron.weekly are configured  
5.1.6 Ensure permissions on /etc/cron.monthly are configured  
5.1.7 Ensure permissions on /etc/cron.d are configured  
5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured  
5.2.3 Ensure SSH LogLevel is set to INFO  
5.2.8 Ensure SSH root login is disabled  
5.2.12 Ensure SSH Idle Timeout Interval is configured  
5.2.14 Ensure SSH access is limited  
5.4.1.4 Ensure inactive password lock is 30 days or less  
5.4.5 Ensure default user shell timeout is 900 seconds or less  
6.1.1 Audit system file permissions  
6.1.2 Ensure permissions on /etc/passwd are configured  
6.1.3 Ensure permissions on /etc/shadow are configured  
6.1.4 Ensure permissions on /etc/group are configured  
6.1.5 Ensure permissions on /etc/passwd.old are configured  
6.1.6 Ensure permissions on /etc/shadow.old are configured  
6.1.7 Ensure permissions on /etc/group.old are configured  
6.1.9 Ensure no unowned files or directories exist  
6.1.10 Ensure no ungrouped files or directories exist  
6.2.8 Ensure users' home directories permissions are 750 or
 
more restrictive
6.2.9 Ensure users own their home directories  
6.2.10 Ensure users' dot files are not group or world writable  
6.2.13 Ensure users' .netrc Files are not group or world accessible  
Appendix: CIS Controls v7 IG 2 Mapped
Recommendations
Recommendation Set
Correctly
Yes No
1.1.2 Ensure separate partition exists for /tmp  
1.1.5 Ensure noexec option set on /tmp partition  
1.1.10 Ensure noexec option set on /var/tmp partition  
1.1.11 Ensure separate partition exists for /var/log  
1.1.12 Ensure separate partition exists for /var/log/audit  
1.1.17 Ensure noexec option set on /dev/shm partition  
1.1.20 Ensure noexec option set on removable media partitions  
1.1.22 Disable Automounting  
1.2.1 Ensure package manager repositories are configured  
1.2.2 Ensure GPG keys are configured  
1.5.2 Ensure XD/NX support is enabled  
1.5.3 Ensure address space layout randomization (ASLR) is
 
enabled
1.6.1.1 Ensure SELinux is not disabled in bootloader configuration  
1.6.1.2 Ensure the SELinux state is enforcing  
1.6.1.3 Ensure SELinux policy is configured  
1.6.1.4 Ensure SETroubleshoot is not installed  
1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not
 
installed
1.6.1.6 Ensure no unconfined daemons exist  
1.6.2.1 Ensure AppArmor is not disabled in bootloader
 
configuration
1.6.2.2 Ensure all AppArmor Profiles are enforcing  
1.6.3 Ensure SELinux or AppArmor are installed  
1.7.1.4 Ensure permissions on /etc/motd are configured  
1.7.1.5 Ensure permissions on /etc/issue are configured  
1.7.1.6 Ensure permissions on /etc/issue.net are configured  
1.8 Ensure updates, patches, and additional security software
 
are installed
2.1.1 Ensure chargen services are not enabled  
2.1.2 Ensure daytime services are not enabled  
2.1.3 Ensure discard services are not enabled  
 2.1.4 Ensure echo services are not enabled
 2.1.5 Ensure time services are not enabled
 2.1.6 Ensure rsh server is not enabled
 2.1.7 Ensure talk server is not enabled
2.1.8 Ensure telnet server is not enabled  
2.1.9 Ensure tftp server is not enabled  
2.1.10 Ensure rsync service is not enabled  
2.1.11 Ensure xinetd is not enabled  
2.2.1.1 Ensure time synchronization is in use  
2.2.1.2 Ensure ntp is configured  
2.2.2 Ensure X Window System is not installed  
2.2.3 Ensure Avahi Server is not enabled  
2.2.4 Ensure CUPS is not enabled  
2.2.5 Ensure DHCP Server is not enabled  
2.2.6 Ensure LDAP server is not enabled  
2.2.7 Ensure NFS and RPC are not enabled  
2.2.8 Ensure DNS Server is not enabled  
2.2.9 Ensure FTP Server is not enabled  
2.2.10 Ensure HTTP server is not enabled  
2.2.11 Ensure IMAP and POP3 server is not enabled  
2.2.12 Ensure Samba is not enabled  
2.2.13 Ensure HTTP Proxy Server is not enabled  
2.2.14 Ensure SNMP Server is not enabled  
2.2.15 Ensure mail transfer agent is configured for local-only mode  
 2.2.16 Ensure NIS Server is not enabled
 2.2.17 Ensure rsync service is not enabled
 2.3.1 Ensure NIS Client is not installed
2.3.2 Ensure rsh client is not installed  
2.3.3 Ensure talk client is not installed  
2.3.4 Ensure telnet client is not installed  
2.3.5 Ensure LDAP client is not installed  
3.2.4 Ensure suspicious packets are logged  
3.3.3 Ensure IPv6 is disabled  
3.4.4 Ensure permissions on /etc/hosts.allow are configured  
3.4.5 Ensure permissions on /etc/hosts.deny are configured  
3.5.1 Ensure DCCP is disabled  
3.5.2 Ensure SCTP is disabled  
3.5.3 Ensure RDS is disabled  
3.5.4 Ensure TIPC is disabled  
3.6.1 Ensure iptables is installed  
3.6.2 Ensure default deny firewall policy  
3.6.3 Ensure loopback traffic is configured  
3.6.4 Ensure outbound and established connections are
 
configured
3.6.5 Ensure firewall rules exist for all open ports  
4.1.1.1 Ensure audit log storage size is configured  
4.1.1.2 Ensure system is disabled when audit logs are full  
4.1.1.3 Ensure audit logs are not automatically deleted  
4.1.2 Ensure auditd service is enabled  
4.1.3 Ensure auditing for processes that start prior to auditd is
 
enabled
4.1.4 Ensure events that modify date and time information are
 
collected
4.1.5 Ensure events that modify user/group information are
 
collected
4.1.6 Ensure events that modify the system's network
 
environment are collected
4.1.7 Ensure events that modify the system's Mandatory Access
 
Controls are collected
4.1.8 Ensure login and logout events are collected  
4.1.9 Ensure session initiation information is collected  
4.1.10 Ensure discretionary access control permission
 
modification events are collected
4.1.12 Ensure use of privileged commands is collected  
4.1.13 Ensure successful file system mounts are collected  
4.1.14 Ensure file deletion events by users are collected  
4.1.15 Ensure changes to system administration scope (sudoers) is
 
collected
4.1.16 Ensure system administrator actions (sudolog) are collected  
4.1.18 Ensure the audit configuration is immutable  
4.2.1.1 Ensure rsyslog Service is enabled  
4.2.1.2 Ensure logging is configured  
4.2.1.3 Ensure rsyslog default file permissions configured  
4.2.1.4 Ensure rsyslog is configured to send logs to a remote log
 
host
4.2.1.5 Ensure remote rsyslog messages are only accepted on
 
designated log hosts.
4.2.2.1 Ensure syslog-ng service is enabled  
4.2.2.2 Ensure logging is configured  
4.2.2.3 Ensure syslog-ng default file permissions configured  
4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log
 
host
4.2.2.5 Ensure remote syslog-ng messages are only accepted on
 
designated log hosts
4.2.3 Ensure rsyslog or syslog-ng is installed  
4.2.4 Ensure permissions on all logfiles are configured  
4.3 Ensure logrotate is configured  
5.1.2 Ensure permissions on /etc/crontab are configured  
5.1.3 Ensure permissions on /etc/cron.hourly are configured  
5.1.4 Ensure permissions on /etc/cron.daily are configured  
5.1.5 Ensure permissions on /etc/cron.weekly are configured  
5.1.6 Ensure permissions on /etc/cron.monthly are configured  
5.1.7 Ensure permissions on /etc/cron.d are configured  
5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured  
5.2.3 Ensure SSH LogLevel is set to INFO  
5.2.4 Ensure SSH X11 forwarding is disabled  
5.2.6 Ensure SSH IgnoreRhosts is enabled  
5.2.8 Ensure SSH root login is disabled  
5.2.11 Ensure only approved MAC algorithms are used  
5.2.12 Ensure SSH Idle Timeout Interval is configured  
5.2.14 Ensure SSH access is limited  
5.3.1 Ensure password creation requirements are configured  
5.3.2 Ensure lockout for failed password attempts is configured  
5.3.4 Ensure password hashing algorithm is SHA-512  
5.4.1.1 Ensure password expiration is 365 days or less  
5.4.1.2 Ensure minimum days between password changes is 7 or
 
more
5.4.1.3 Ensure password expiration warning days is 7 or more  
5.4.1.4 Ensure inactive password lock is 30 days or less  
5.4.1.5 Ensure all users last password change date is in the past  
5.4.5 Ensure default user shell timeout is 900 seconds or less  
6.1.1 Audit system file permissions  
6.1.2 Ensure permissions on /etc/passwd are configured  
6.1.3 Ensure permissions on /etc/shadow are configured  
6.1.4 Ensure permissions on /etc/group are configured  
6.1.5 Ensure permissions on /etc/passwd.old are configured  
6.1.6 Ensure permissions on /etc/shadow.old are configured  
6.1.7 Ensure permissions on /etc/group.old are configured  
6.1.9 Ensure no unowned files or directories exist  
6.1.10 Ensure no ungrouped files or directories exist  
6.2.1 Ensure password fields are not empty  
6.2.8 Ensure users' home directories permissions are 750 or
 
more restrictive
6.2.9 Ensure users own their home directories  
6.2.10 Ensure users' dot files are not group or world writable  
6.2.12 Ensure no users have .netrc files  
6.2.13 Ensure users' .netrc Files are not group or world accessible  
6.2.14 Ensure no users have .rhosts files  
Appendix: CIS Controls v7 IG 3 Mapped
Recommendations
Recommendation Set
Correctly
Yes No
1.1.2 Ensure separate partition exists for /tmp  
1.1.5 Ensure noexec option set on /tmp partition  
1.1.10 Ensure noexec option set on /var/tmp partition  
1.1.11 Ensure separate partition exists for /var/log  
1.1.12 Ensure separate partition exists for /var/log/audit  
1.1.17 Ensure noexec option set on /dev/shm partition  
1.1.20 Ensure noexec option set on removable media partitions  
1.1.22 Disable Automounting  
1.2.1 Ensure package manager repositories are configured  
1.2.2 Ensure GPG keys are configured  
1.3.1 Ensure AIDE is installed  
1.3.2 Ensure filesystem integrity is regularly checked  
1.5.2 Ensure XD/NX support is enabled  
1.5.3 Ensure address space layout randomization (ASLR) is
 
enabled
1.5.4 Ensure prelink is disabled  
1.6.1.1 Ensure SELinux is not disabled in bootloader configuration  
1.6.1.2 Ensure the SELinux state is enforcing  
1.6.1.3 Ensure SELinux policy is configured  
1.6.1.4 Ensure SETroubleshoot is not installed  
1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not
 
installed
1.6.1.6 Ensure no unconfined daemons exist  
1.6.2.1 Ensure AppArmor is not disabled in bootloader
 
configuration
1.6.2.2 Ensure all AppArmor Profiles are enforcing  
1.6.3 Ensure SELinux or AppArmor are installed  
1.7.1.4 Ensure permissions on /etc/motd are configured  
1.7.1.5 Ensure permissions on /etc/issue are configured  
1.7.1.6 Ensure permissions on /etc/issue.net are configured  
1.8 Ensure updates, patches, and additional security software
 
are installed
 2.1.1 Ensure chargen services are not enabled
 2.1.2 Ensure daytime services are not enabled
 2.1.3 Ensure discard services are not enabled
 2.1.4 Ensure echo services are not enabled
2.1.5 Ensure time services are not enabled  
2.1.6 Ensure rsh server is not enabled  
2.1.7 Ensure talk server is not enabled  
2.1.8 Ensure telnet server is not enabled  
2.1.9 Ensure tftp server is not enabled  
2.1.10 Ensure rsync service is not enabled  
2.1.11 Ensure xinetd is not enabled  
2.2.1.1 Ensure time synchronization is in use  
2.2.1.2 Ensure ntp is configured  
2.2.2 Ensure X Window System is not installed  
2.2.3 Ensure Avahi Server is not enabled  
2.2.4 Ensure CUPS is not enabled  
2.2.5 Ensure DHCP Server is not enabled  
2.2.6 Ensure LDAP server is not enabled  
2.2.7 Ensure NFS and RPC are not enabled  
2.2.8 Ensure DNS Server is not enabled  
2.2.9 Ensure FTP Server is not enabled  
2.2.10 Ensure HTTP server is not enabled  
2.2.11 Ensure IMAP and POP3 server is not enabled  
2.2.12 Ensure Samba is not enabled  
 2.2.13 Ensure HTTP Proxy Server is not enabled
 2.2.14 Ensure SNMP Server is not enabled
 2.2.15 Ensure mail transfer agent is configured for local-only mode
2.2.16 Ensure NIS Server is not enabled  
2.2.17 Ensure rsync service is not enabled  
2.3.1 Ensure NIS Client is not installed  
2.3.2 Ensure rsh client is not installed  
2.3.3 Ensure talk client is not installed  
2.3.4 Ensure telnet client is not installed  
2.3.5 Ensure LDAP client is not installed  
3.2.4 Ensure suspicious packets are logged  
3.3.3 Ensure IPv6 is disabled  
3.4.4 Ensure permissions on /etc/hosts.allow are configured  
3.4.5 Ensure permissions on /etc/hosts.deny are configured  
3.5.1 Ensure DCCP is disabled  
3.5.2 Ensure SCTP is disabled  
3.5.3 Ensure RDS is disabled  
3.5.4 Ensure TIPC is disabled  
3.6.1 Ensure iptables is installed  
3.6.2 Ensure default deny firewall policy  
3.6.3 Ensure loopback traffic is configured  
3.6.4 Ensure outbound and established connections are
 
configured
3.6.5 Ensure firewall rules exist for all open ports  
3.7 Ensure wireless interfaces are disabled  
4.1.1.1 Ensure audit log storage size is configured  
4.1.1.2 Ensure system is disabled when audit logs are full  
4.1.1.3 Ensure audit logs are not automatically deleted  
4.1.2 Ensure auditd service is enabled  
4.1.3 Ensure auditing for processes that start prior to auditd is
 
enabled
4.1.4 Ensure events that modify date and time information are
 
collected
4.1.5 Ensure events that modify user/group information are
 
collected
4.1.6 Ensure events that modify the system's network
 
environment are collected
4.1.7 Ensure events that modify the system's Mandatory Access
 
Controls are collected
4.1.8 Ensure login and logout events are collected  
4.1.9 Ensure session initiation information is collected  
4.1.10 Ensure discretionary access control permission
 
modification events are collected
4.1.11 Ensure unsuccessful unauthorized file access attempts are
 
collected
4.1.12 Ensure use of privileged commands is collected  
4.1.13 Ensure successful file system mounts are collected  
4.1.14 Ensure file deletion events by users are collected  
4.1.15 Ensure changes to system administration scope (sudoers) is
 
collected
4.1.16 Ensure system administrator actions (sudolog) are collected  
4.1.18 Ensure the audit configuration is immutable  
4.2.1.1 Ensure rsyslog Service is enabled  
4.2.1.2 Ensure logging is configured  
4.2.1.3 Ensure rsyslog default file permissions configured  
4.2.1.4 Ensure rsyslog is configured to send logs to a remote log
 
host
4.2.1.5 Ensure remote rsyslog messages are only accepted on
 
designated log hosts.
 4.2.2.1 Ensure syslog-ng service is enabled
 4.2.2.2 Ensure logging is configured
4.2.2.3 Ensure syslog-ng default file permissions configured  
4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log
 
host
4.2.2.5 Ensure remote syslog-ng messages are only accepted on
 
designated log hosts
4.2.3 Ensure rsyslog or syslog-ng is installed  
4.2.4 Ensure permissions on all logfiles are configured  
4.3 Ensure logrotate is configured  
5.1.2 Ensure permissions on /etc/crontab are configured  
5.1.3 Ensure permissions on /etc/cron.hourly are configured  
5.1.4 Ensure permissions on /etc/cron.daily are configured  
5.1.5 Ensure permissions on /etc/cron.weekly are configured  
5.1.6 Ensure permissions on /etc/cron.monthly are configured  
5.1.7 Ensure permissions on /etc/cron.d are configured  
5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured  
5.2.3 Ensure SSH LogLevel is set to INFO  
5.2.4 Ensure SSH X11 forwarding is disabled  
5.2.5 Ensure SSH MaxAuthTries is set to 4 or less  
5.2.6 Ensure SSH IgnoreRhosts is enabled  
5.2.8 Ensure SSH root login is disabled  
5.2.11 Ensure only approved MAC algorithms are used  
5.2.12 Ensure SSH Idle Timeout Interval is configured  
5.2.14 Ensure SSH access is limited  
5.3.1 Ensure password creation requirements are configured  
5.3.2 Ensure lockout for failed password attempts is configured  
5.3.4 Ensure password hashing algorithm is SHA-512  
 5.4.1.1 Ensure password expiration is 365 days or less
5.4.1.2 Ensure minimum days between password changes is 7 or
 
more
5.4.1.3 Ensure password expiration warning days is 7 or more  
5.4.1.4 Ensure inactive password lock is 30 days or less  
5.4.1.5 Ensure all users last password change date is in the past  
5.4.5 Ensure default user shell timeout is 900 seconds or less  
6.1.1 Audit system file permissions  
6.1.2 Ensure permissions on /etc/passwd are configured  
6.1.3 Ensure permissions on /etc/shadow are configured  
6.1.4 Ensure permissions on /etc/group are configured  
6.1.5 Ensure permissions on /etc/passwd.old are configured  
6.1.6 Ensure permissions on /etc/shadow.old are configured  
6.1.7 Ensure permissions on /etc/group.old are configured  
6.1.9 Ensure no unowned files or directories exist  
 6.1.10 Ensure no ungrouped files or directories exist
 6.2.1 Ensure password fields are not empty
6.2.8 Ensure users' home directories permissions are 750 or
 
more restrictive
6.2.9 Ensure users own their home directories  
6.2.10 Ensure users' dot files are not group or world writable  
6.2.12 Ensure no users have .netrc files  
6.2.13 Ensure users' .netrc Files are not group or world accessible  
6.2.14 Ensure no users have .rhosts files  
Appendix: CIS Controls v8 IG 1 Mapped
Recommendations
Recommendation Set
Correctly
Yes No
1.1.4 Ensure nosuid option set on /tmp partition  
1.1.7 Ensure separate partition exists for /var/tmp  
1.1.8 Ensure nodev option set on /var/tmp partition  
1.1.9 Ensure nosuid option set on /var/tmp partition  
1.1.10 Ensure noexec option set on /var/tmp partition  
1.1.14 Ensure nodev option set on /home partition  
1.1.15 Ensure nodev option set on /dev/shm partition  
1.1.16 Ensure nosuid option set on /dev/shm partition  
1.1.17 Ensure noexec option set on /dev/shm partition  
1.1.18 Ensure nodev option set on removable media partitions  
1.1.19 Ensure nosuid option set on removable media partitions  
1.1.20 Ensure noexec option set on removable media partitions  
1.1.21 Ensure sticky bit is set on all world-writable directories  
1.1.22 Disable Automounting  
1.2.1 Ensure package manager repositories are configured  
1.2.2 Ensure GPG keys are configured  
1.6.1.1 Ensure SELinux is not disabled in bootloader configuration  
1.6.1.2 Ensure the SELinux state is enforcing  
 1.6.1.3 Ensure SELinux policy is configured
 1.6.1.6 Ensure no unconfined daemons exist
1.6.2.1 Ensure AppArmor is not disabled in bootloader
 
configuration
1.6.2.2 Ensure all AppArmor Profiles are enforcing  
1.6.3 Ensure SELinux or AppArmor are installed  
1.7.1.4 Ensure permissions on /etc/motd are configured  
1.7.1.5 Ensure permissions on /etc/issue are configured  
1.7.1.6 Ensure permissions on /etc/issue.net are configured  
1.8 Ensure updates, patches, and additional security software
 
are installed
3.4.4 Ensure permissions on /etc/hosts.allow are configured  
3.4.5 Ensure permissions on /etc/hosts.deny are configured  
3.6.1 Ensure iptables is installed  
3.6.2 Ensure default deny firewall policy  
3.6.3 Ensure loopback traffic is configured  
3.6.4 Ensure outbound and established connections are
 
configured
3.6.5 Ensure firewall rules exist for all open ports  
4.1.1.2 Ensure system is disabled when audit logs are full  
4.1.2 Ensure auditd service is enabled  
4.1.3 Ensure auditing for processes that start prior to auditd is
 
enabled
4.1.18 Ensure the audit configuration is immutable  
4.2.1.1 Ensure rsyslog Service is enabled  
4.2.1.2 Ensure logging is configured  
4.2.1.3 Ensure rsyslog default file permissions configured  
4.2.1.5 Ensure remote rsyslog messages are only accepted on
 
designated log hosts.
4.2.2.1 Ensure syslog-ng service is enabled  
4.2.2.2 Ensure logging is configured  
4.2.2.3 Ensure syslog-ng default file permissions configured  
4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log
 
host
4.2.2.5 Ensure remote syslog-ng messages are only accepted on
 
designated log hosts
4.2.3 Ensure rsyslog or syslog-ng is installed  
4.2.4 Ensure permissions on all logfiles are configured  
5.1.2 Ensure permissions on /etc/crontab are configured  
5.1.3 Ensure permissions on /etc/cron.hourly are configured  
5.1.4 Ensure permissions on /etc/cron.daily are configured  
5.1.5 Ensure permissions on /etc/cron.weekly are configured  
5.1.6 Ensure permissions on /etc/cron.monthly are configured  
5.1.7 Ensure permissions on /etc/cron.d are configured  
5.1.8 Ensure at/cron is restricted to authorized users  
5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured  
5.2.3 Ensure SSH LogLevel is set to INFO  
5.2.8 Ensure SSH root login is disabled  
5.2.14 Ensure SSH access is limited  
5.3.1 Ensure password creation requirements are configured  
5.3.3 Ensure password reuse is limited  
5.4.1.5 Ensure all users last password change date is in the past  
5.4.2 Ensure system accounts are non-login  
 5.4.4 Ensure default user umask is 027 or more restrictive
 5.4.5 Ensure default user shell timeout is 900 seconds or less
 5.6 Ensure access to the su command is restricted
6.1.1 Audit system file permissions  
6.1.2 Ensure permissions on /etc/passwd are configured  
6.1.3 Ensure permissions on /etc/shadow are configured  
6.1.4 Ensure permissions on /etc/group are configured  
6.1.5 Ensure permissions on /etc/passwd.old are configured  
6.1.6 Ensure permissions on /etc/shadow.old are configured  
6.1.7 Ensure permissions on /etc/group.old are configured  
6.1.8 Ensure no world writable files exist  
6.2.1 Ensure password fields are not empty  
6.2.8 Ensure users' home directories permissions are 750 or
 
more restrictive
6.2.9 Ensure users own their home directories  
6.2.10 Ensure users' dot files are not group or world writable  
6.2.12 Ensure no users have .netrc files  
6.2.13 Ensure users' .netrc Files are not group or world accessible  
6.2.15 Ensure all groups in /etc/passwd exist in /etc/group  
Appendix: CIS Controls v8 IG 2 Mapped
Recommendations
Recommendation Set
Correctly
Yes No
1.1.4 Ensure nosuid option set on /tmp partition  
1.1.7 Ensure separate partition exists for /var/tmp  
1.1.8 Ensure nodev option set on /var/tmp partition  
1.1.9 Ensure nosuid option set on /var/tmp partition  
1.1.10 Ensure noexec option set on /var/tmp partition  
1.1.11 Ensure separate partition exists for /var/log  
1.1.12 Ensure separate partition exists for /var/log/audit  
1.1.14 Ensure nodev option set on /home partition  
1.1.15 Ensure nodev option set on /dev/shm partition  
1.1.16 Ensure nosuid option set on /dev/shm partition  
1.1.17 Ensure noexec option set on /dev/shm partition  
1.1.18 Ensure nodev option set on removable media partitions  
1.1.19 Ensure nosuid option set on removable media partitions  
1.1.20 Ensure noexec option set on removable media partitions  
1.1.21 Ensure sticky bit is set on all world-writable directories  
1.1.22 Disable Automounting  
1.2.1 Ensure package manager repositories are configured  
1.2.2 Ensure GPG keys are configured  
 1.5.2 Ensure XD/NX support is enabled
1.5.3 Ensure address space layout randomization (ASLR) is
 
enabled
1.6.1.1 Ensure SELinux is not disabled in bootloader configuration  
1.6.1.2 Ensure the SELinux state is enforcing  
1.6.1.3 Ensure SELinux policy is configured  
1.6.1.4 Ensure SETroubleshoot is not installed  
1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not
 
installed
1.6.1.6 Ensure no unconfined daemons exist  
1.6.2.1 Ensure AppArmor is not disabled in bootloader
 
configuration
1.6.2.2 Ensure all AppArmor Profiles are enforcing  
1.6.3 Ensure SELinux or AppArmor are installed  
1.7.1.4 Ensure permissions on /etc/motd are configured  
1.7.1.5 Ensure permissions on /etc/issue are configured  
1.7.1.6 Ensure permissions on /etc/issue.net are configured  
1.8 Ensure updates, patches, and additional security software
 
are installed
2.1.1 Ensure chargen services are not enabled  
2.1.2 Ensure daytime services are not enabled  
2.1.3 Ensure discard services are not enabled  
2.1.4 Ensure echo services are not enabled  
2.1.5 Ensure time services are not enabled  
2.1.6 Ensure rsh server is not enabled  
2.1.7 Ensure talk server is not enabled  
2.1.8 Ensure telnet server is not enabled  
2.1.9 Ensure tftp server is not enabled  
2.1.10 Ensure rsync service is not enabled  
2.1.11 Ensure xinetd is not enabled  
2.2.1.1 Ensure time synchronization is in use  
2.2.1.2 Ensure ntp is configured  
2.2.2 Ensure X Window System is not installed  
2.2.3 Ensure Avahi Server is not enabled  
2.2.4 Ensure CUPS is not enabled  
2.2.5 Ensure DHCP Server is not enabled  
2.2.6 Ensure LDAP server is not enabled  
2.2.7 Ensure NFS and RPC are not enabled  
2.2.8 Ensure DNS Server is not enabled  
2.2.9 Ensure FTP Server is not enabled  
2.2.10 Ensure HTTP server is not enabled  
2.2.11 Ensure IMAP and POP3 server is not enabled  
2.2.12 Ensure Samba is not enabled  
2.2.13 Ensure HTTP Proxy Server is not enabled  
2.2.14 Ensure SNMP Server is not enabled  
2.2.15 Ensure mail transfer agent is configured for local-only mode  
2.2.16 Ensure NIS Server is not enabled  
2.2.17 Ensure rsync service is not enabled  
2.3.1 Ensure NIS Client is not installed  
2.3.2 Ensure rsh client is not installed  
2.3.3 Ensure talk client is not installed  
2.3.4 Ensure telnet client is not installed  
 2.3.5 Ensure LDAP client is not installed
 3.2.4 Ensure suspicious packets are logged
 3.3.3 Ensure IPv6 is disabled
3.4.4 Ensure permissions on /etc/hosts.allow are configured  
3.4.5 Ensure permissions on /etc/hosts.deny are configured  
3.5.1 Ensure DCCP is disabled  
3.5.2 Ensure SCTP is disabled  
3.5.3 Ensure RDS is disabled  
3.5.4 Ensure TIPC is disabled  
3.6.1 Ensure iptables is installed  
3.6.2 Ensure default deny firewall policy  
3.6.3 Ensure loopback traffic is configured  
3.6.4 Ensure outbound and established connections are
 
configured
3.6.5 Ensure firewall rules exist for all open ports  
3.7 Ensure wireless interfaces are disabled  
4.1.1.1 Ensure audit log storage size is configured  
4.1.1.2 Ensure system is disabled when audit logs are full  
4.1.1.3 Ensure audit logs are not automatically deleted  
4.1.2 Ensure auditd service is enabled  
4.1.3 Ensure auditing for processes that start prior to auditd is
 
enabled
4.1.4 Ensure events that modify date and time information are
 
collected
4.1.5 Ensure events that modify user/group information are
 
collected
4.1.6 Ensure events that modify the system's network
 
environment are collected
4.1.7 Ensure events that modify the system's Mandatory Access
 
Controls are collected
 4.1.8 Ensure login and logout events are collected
4.1.9 Ensure session initiation information is collected  
4.1.10 Ensure discretionary access control permission
 
modification events are collected
4.1.11 Ensure unsuccessful unauthorized file access attempts are
 
collected
4.1.12 Ensure use of privileged commands is collected  
4.1.13 Ensure successful file system mounts are collected  
4.1.14 Ensure file deletion events by users are collected  
4.1.15 Ensure changes to system administration scope (sudoers) is
 
collected
4.1.16 Ensure system administrator actions (sudolog) are collected  
4.1.17 Ensure kernel module loading and unloading is collected  
4.1.18 Ensure the audit configuration is immutable  
4.2.1.1 Ensure rsyslog Service is enabled  
4.2.1.2 Ensure logging is configured  
4.2.1.3 Ensure rsyslog default file permissions configured  
4.2.1.4 Ensure rsyslog is configured to send logs to a remote log
 
host
4.2.1.5 Ensure remote rsyslog messages are only accepted on
 
designated log hosts.
4.2.2.1 Ensure syslog-ng service is enabled  
4.2.2.2 Ensure logging is configured  
4.2.2.3 Ensure syslog-ng default file permissions configured  
4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log
 
host
4.2.2.5 Ensure remote syslog-ng messages are only accepted on
 
designated log hosts
4.2.3 Ensure rsyslog or syslog-ng is installed  
 4.2.4 Ensure permissions on all logfiles are configured
 4.3 Ensure logrotate is configured
 5.1.2 Ensure permissions on /etc/crontab are configured
 5.1.3 Ensure permissions on /etc/cron.hourly are configured
5.1.4 Ensure permissions on /etc/cron.daily are configured  
5.1.5 Ensure permissions on /etc/cron.weekly are configured  
5.1.6 Ensure permissions on /etc/cron.monthly are configured  
5.1.7 Ensure permissions on /etc/cron.d are configured  
5.1.8 Ensure at/cron is restricted to authorized users  
5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured  
5.2.3 Ensure SSH LogLevel is set to INFO  
5.2.4 Ensure SSH X11 forwarding is disabled  
5.2.5 Ensure SSH MaxAuthTries is set to 4 or less  
5.2.8 Ensure SSH root login is disabled  
5.2.14 Ensure SSH access is limited  
5.3.1 Ensure password creation requirements are configured  
5.3.3 Ensure password reuse is limited  
5.3.4 Ensure password hashing algorithm is SHA-512  
5.4.1.5 Ensure all users last password change date is in the past  
5.4.2 Ensure system accounts are non-login  
5.4.4 Ensure default user umask is 027 or more restrictive  
5.4.5 Ensure default user shell timeout is 900 seconds or less  
5.6 Ensure access to the su command is restricted  
6.1.1 Audit system file permissions  
6.1.2 Ensure permissions on /etc/passwd are configured  
6.1.3 Ensure permissions on /etc/shadow are configured  
6.1.4 Ensure permissions on /etc/group are configured  
6.1.5 Ensure permissions on /etc/passwd.old are configured  
6.1.6 Ensure permissions on /etc/shadow.old are configured  
6.1.7 Ensure permissions on /etc/group.old are configured  
6.1.8 Ensure no world writable files exist  
6.2.1 Ensure password fields are not empty  
6.2.8 Ensure users' home directories permissions are 750 or
 
more restrictive
6.2.9 Ensure users own their home directories  
6.2.10 Ensure users' dot files are not group or world writable  
6.2.12 Ensure no users have .netrc files  
6.2.13 Ensure users' .netrc Files are not group or world accessible  
6.2.15 Ensure all groups in /etc/passwd exist in /etc/group  
Appendix: CIS Controls v8 IG 3 Mapped
Recommendations
Recommendation Set
Correctly
Yes No
1.1.4 Ensure nosuid option set on /tmp partition  
1.1.7 Ensure separate partition exists for /var/tmp  
1.1.8 Ensure nodev option set on /var/tmp partition  
1.1.9 Ensure nosuid option set on /var/tmp partition  
1.1.10 Ensure noexec option set on /var/tmp partition  
1.1.11 Ensure separate partition exists for /var/log  
1.1.12 Ensure separate partition exists for /var/log/audit  
1.1.14 Ensure nodev option set on /home partition  
1.1.15 Ensure nodev option set on /dev/shm partition  
1.1.16 Ensure nosuid option set on /dev/shm partition  
1.1.17 Ensure noexec option set on /dev/shm partition  
1.1.18 Ensure nodev option set on removable media partitions  
1.1.19 Ensure nosuid option set on removable media partitions  
1.1.20 Ensure noexec option set on removable media partitions  
1.1.21 Ensure sticky bit is set on all world-writable directories  
1.1.22 Disable Automounting  
1.2.1 Ensure package manager repositories are configured  
1.2.2 Ensure GPG keys are configured  
 1.3.1 Ensure AIDE is installed
 1.3.2 Ensure filesystem integrity is regularly checked
 1.5.2 Ensure XD/NX support is enabled
1.5.3 Ensure address space layout randomization (ASLR) is
 
enabled
1.6.1.1 Ensure SELinux is not disabled in bootloader configuration  
1.6.1.2 Ensure the SELinux state is enforcing  
1.6.1.3 Ensure SELinux policy is configured  
1.6.1.4 Ensure SETroubleshoot is not installed  
1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not
 
installed
1.6.1.6 Ensure no unconfined daemons exist  
1.6.2.1 Ensure AppArmor is not disabled in bootloader
 
configuration
1.6.2.2 Ensure all AppArmor Profiles are enforcing  
1.6.3 Ensure SELinux or AppArmor are installed  
1.7.1.4 Ensure permissions on /etc/motd are configured  
1.7.1.5 Ensure permissions on /etc/issue are configured  
1.7.1.6 Ensure permissions on /etc/issue.net are configured  
1.8 Ensure updates, patches, and additional security software
 
are installed
2.1.1 Ensure chargen services are not enabled  
2.1.2 Ensure daytime services are not enabled  
2.1.3 Ensure discard services are not enabled  
2.1.4 Ensure echo services are not enabled  
2.1.5 Ensure time services are not enabled  
2.1.6 Ensure rsh server is not enabled  
2.1.7 Ensure talk server is not enabled  
2.1.8 Ensure telnet server is not enabled  
2.1.9 Ensure tftp server is not enabled  
2.1.10 Ensure rsync service is not enabled  
2.1.11 Ensure xinetd is not enabled  
2.2.1.1 Ensure time synchronization is in use  
2.2.1.2 Ensure ntp is configured  
2.2.2 Ensure X Window System is not installed  
2.2.3 Ensure Avahi Server is not enabled  
2.2.4 Ensure CUPS is not enabled  
2.2.5 Ensure DHCP Server is not enabled  
2.2.6 Ensure LDAP server is not enabled  
2.2.7 Ensure NFS and RPC are not enabled  
2.2.8 Ensure DNS Server is not enabled  
2.2.9 Ensure FTP Server is not enabled  
2.2.10 Ensure HTTP server is not enabled  
2.2.11 Ensure IMAP and POP3 server is not enabled  
2.2.12 Ensure Samba is not enabled  
2.2.13 Ensure HTTP Proxy Server is not enabled  
2.2.14 Ensure SNMP Server is not enabled  
2.2.15 Ensure mail transfer agent is configured for local-only mode  
2.2.16 Ensure NIS Server is not enabled  
2.2.17 Ensure rsync service is not enabled  
2.3.1 Ensure NIS Client is not installed  
2.3.2 Ensure rsh client is not installed  
2.3.3 Ensure talk client is not installed  
 2.3.4 Ensure telnet client is not installed
 2.3.5 Ensure LDAP client is not installed
 3.2.4 Ensure suspicious packets are logged
3.3.3 Ensure IPv6 is disabled  
3.4.4 Ensure permissions on /etc/hosts.allow are configured  
3.4.5 Ensure permissions on /etc/hosts.deny are configured  
3.5.1 Ensure DCCP is disabled  
3.5.2 Ensure SCTP is disabled  
3.5.3 Ensure RDS is disabled  
3.5.4 Ensure TIPC is disabled  
3.6.1 Ensure iptables is installed  
3.6.2 Ensure default deny firewall policy  
3.6.3 Ensure loopback traffic is configured  
3.6.4 Ensure outbound and established connections are
 
configured
3.6.5 Ensure firewall rules exist for all open ports  
3.7 Ensure wireless interfaces are disabled  
4.1.1.1 Ensure audit log storage size is configured  
4.1.1.2 Ensure system is disabled when audit logs are full  
4.1.1.3 Ensure audit logs are not automatically deleted  
4.1.2 Ensure auditd service is enabled  
4.1.3 Ensure auditing for processes that start prior to auditd is
 
enabled
4.1.4 Ensure events that modify date and time information are
 
collected
4.1.5 Ensure events that modify user/group information are
 
collected
4.1.6 Ensure events that modify the system's network
 
environment are collected
4.1.7 Ensure events that modify the system's Mandatory Access
 
Controls are collected
4.1.8 Ensure login and logout events are collected  
4.1.9 Ensure session initiation information is collected  
4.1.10 Ensure discretionary access control permission
 
modification events are collected
4.1.11 Ensure unsuccessful unauthorized file access attempts are
 
collected
4.1.12 Ensure use of privileged commands is collected  
4.1.13 Ensure successful file system mounts are collected  
4.1.14 Ensure file deletion events by users are collected  
4.1.15 Ensure changes to system administration scope (sudoers) is
 
collected
4.1.16 Ensure system administrator actions (sudolog) are collected  
4.1.17 Ensure kernel module loading and unloading is collected  
4.1.18 Ensure the audit configuration is immutable  
4.2.1.1 Ensure rsyslog Service is enabled  
4.2.1.2 Ensure logging is configured  
4.2.1.3 Ensure rsyslog default file permissions configured  
4.2.1.4 Ensure rsyslog is configured to send logs to a remote log
 
host
4.2.1.5 Ensure remote rsyslog messages are only accepted on
 
designated log hosts.
4.2.2.1 Ensure syslog-ng service is enabled  
4.2.2.2 Ensure logging is configured  
4.2.2.3 Ensure syslog-ng default file permissions configured  
4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log
 
host
4.2.2.5 Ensure remote syslog-ng messages are only accepted on
 
designated log hosts
 4.2.3 Ensure rsyslog or syslog-ng is installed
 4.2.4 Ensure permissions on all logfiles are configured
 4.3 Ensure logrotate is configured
 5.1.2 Ensure permissions on /etc/crontab are configured
5.1.3 Ensure permissions on /etc/cron.hourly are configured  
5.1.4 Ensure permissions on /etc/cron.daily are configured  
5.1.5 Ensure permissions on /etc/cron.weekly are configured  
5.1.6 Ensure permissions on /etc/cron.monthly are configured  
5.1.7 Ensure permissions on /etc/cron.d are configured  
5.1.8 Ensure at/cron is restricted to authorized users  
5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured  
5.2.3 Ensure SSH LogLevel is set to INFO  
5.2.4 Ensure SSH X11 forwarding is disabled  
5.2.5 Ensure SSH MaxAuthTries is set to 4 or less  
5.2.8 Ensure SSH root login is disabled  
5.2.14 Ensure SSH access is limited  
5.3.1 Ensure password creation requirements are configured  
5.3.3 Ensure password reuse is limited  
5.3.4 Ensure password hashing algorithm is SHA-512  
5.4.1.5 Ensure all users last password change date is in the past  
5.4.2 Ensure system accounts are non-login  
5.4.4 Ensure default user umask is 027 or more restrictive  
5.4.5 Ensure default user shell timeout is 900 seconds or less  
5.6 Ensure access to the su command is restricted  
6.1.1 Audit system file permissions  
6.1.2 Ensure permissions on /etc/passwd are configured  
6.1.3 Ensure permissions on /etc/shadow are configured  
6.1.4 Ensure permissions on /etc/group are configured  
6.1.5 Ensure permissions on /etc/passwd.old are configured  
6.1.6 Ensure permissions on /etc/shadow.old are configured  
6.1.7 Ensure permissions on /etc/group.old are configured  
6.1.8 Ensure no world writable files exist  
6.2.1 Ensure password fields are not empty  
6.2.8 Ensure users' home directories permissions are 750 or
 
more restrictive
6.2.9 Ensure users own their home directories  
6.2.10 Ensure users' dot files are not group or world writable  
6.2.12 Ensure no users have .netrc files  
6.2.13 Ensure users' .netrc Files are not group or world accessible  
6.2.15 Ensure all groups in /etc/passwd exist in /etc/group  
Appendix: Change History
Date Version Changes for this version
2/23/2022 2.1.1 1.3.2 - UPDATE - Ensure filesystem
integrity is regularly checked - Modify
AAC (14701)
2/23/2022 2.1.1 2.2.1.2 - UPDATE - Ensure ntp is
configured - Modify AAC (14702)
2/23/2022 2.1.1 2.2.1.3 - REMOVE - Ensure chrony is
configured (7666)
2/23/2022 2.1.1 4.2.2.3 - UPDATE - Ensure syslog-ng
default file permissions configured -
Modify AAC (14675)
2/23/2022 2.1.1 5.1.1 - UPDATE - Ensure cron daemon
is enabled - Modify AAC (14703)
2/23/2022 2.1.1 5.3.1 - UPDATE - Ensure password
creation requirements are configured
- Modify AAC (14704)
