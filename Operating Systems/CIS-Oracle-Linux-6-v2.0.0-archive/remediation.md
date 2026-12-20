# Remediation steps - CIS Oracle Linux 6 Benchmark v2.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of cramfs filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/cramfs.conf
Add the following line:

```text
install cramfs /bin/true
```

Run the following command to unload the cramfs module:

```text
# rmmod cramfs
```

## 1.1.1.2 Ensure mounting of freevxfs filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/freevxfs.conf
Add the following line:

```text
install freevxfs /bin/true
```

Run the following command to unload the freevxfs module:

```text
# rmmod freevxfs
```

## 1.1.1.3 Ensure mounting of jffs2 filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/jffs2.conf
Add the following line:

```text
install jffs2 /bin/true
```

Run the following command to unload the jffs2 module:

```text
# rmmod jffs2
```

## 1.1.1.4 Ensure mounting of hfs filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/hfs.conf
Add the following line:

```text
install hfs /bin/true
```

Run the following command to unload the hfs module:

```text
# rmmod hfs
```

## 1.1.1.5 Ensure mounting of hfsplus filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/hfsplus.conf
Add the following line:

```text
install hfsplus /bin/true
```

Run the following command to unload the hfsplus module:

```text
# rmmod hfsplus
```

## 1.1.1.6 Ensure mounting of squashfs filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/squashfs.conf
Add the following line:

```text
install squashfs /bin/true
```

Run the following command to unload the squashfs module:

```text
# rmmod squashfs
```

## 1.1.1.7 Ensure mounting of udf filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/udf.conf
Add the following line:

```text
install udf /bin/true
```

Run the following command to unload the udf module:

```text
# rmmod udf
```

## 1.1.2 Ensure /tmp is configured (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /tmp.
For systems that were previously installed, configure /etc/fstab as appropriate.
Example:

```text
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Note: This change will no be effected until the system has been re-booted or a re-mount /tmp
command is executed. If re-mount is performed, the contents of /tmp at the time of the re-
mount will become inaccessible.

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
Run the following command to remount /var/tmp:

```text
# mount -o remount,nodev /var/tmp
```

## 1.1.9 Ensure nosuid option set on /var/tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp:

```text
# mount -o remount,nosuid /var/tmp
```

## 1.1.10 Ensure noexec option set on /var/tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp:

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
separate partition for /var/log/audit.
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
Run the following command to remount /dev/shm:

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

## 1.1.23 Disable USB Storage (Automated)

Level: L1 Server , L2 Workstation

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/usb_storage.conf
Add the following line:

```text
install usb-storage /bin/true
```

Run the following command to unload the usb-storage module:

```text
rmmod usb-storage
```

## 1.2.1 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.2 Ensure gpgcheck is globally activated (Automated)

Level: L1

Edit /etc/yum.conf and set ' gpgcheck=1 in the [main] section.
Edit any failing files in /etc/yum.repos.d/*.repo and set all instances of gpgcheck to ' 1.

## 1.2.3 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.3.1 Ensure AIDE is installed (Automated)

Level: L1

Run the following command to install AIDE:

```text
# yum install aide
```

Configure AIDE as appropriate for your environment. Consult the AIDE documentation for
options.
Initialize AIDE:
Run the following commands:

```text
# aide --init
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 1.3.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/sbin/aide --check
```

## 1.4.1 Ensure permissions on bootloader config are configured (Automated)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# [ -f /boot/efi/EFI/*/grub.conf ] && chown root:root /boot/efi/EFI/*/grub.conf || chown root:root /boot/grub/grub.conf
# [ -f /boot/efi/EFI/*/grub.conf ] && chmod og-rwx /boot/efi/EFI/*/grub.conf || chmod og-rwx /boot/grub/grub.conf
```

## 1.4.2 Ensure bootloader password is set (Automated)

Level: L1

Create an encrypted password with grub-md5-crypt:

```text
# grub-md5-crypt
Password: <password>
Retype Password: <password>
<encrypted-password>
```

Copy and paste the \<encrypted-password\> into the global section of
/boot/grub/grub.conf OR on systems using UEFI, into the global section of
/boot/efi/EFI/*/grub.conf:

```text
password --md5 <encrypted-password>
```

## 1.4.3 Ensure authentication required for single user mode (Automated)

Level: L1

Edit /etc/sysconfig/init and set SINGLE to '/sbin/sulogin':

```text
SINGLE=/sbin/sulogin
```

## 1.4.4 Ensure interactive boot is not enabled (Automated)

Level: L1

Edit the /etc/sysconfig/init file and set PROMPT to ' no ':

```text
PROMPT=no
```

## 1.5.1 Ensure core dumps are restricted (Automated)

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

Run the following commands to comment out entries that override the default setting of
kernel.randomize_va_space:

```text
# sed -ri 's/^\s*kernel\.randomize_va_space\s*=\s*([0-1]|[3-9]|[1-9][0-9]+)/# &/gi' /etc/sysctl.conf
# [ -e /etc/sysctl.d/* ] && sed -ri 's/^\s*kernel\.randomize_va_space\s*=\s*([0-1]|[3-9]|[1-9][0-9]+)/# &/gi' /etc/sysctl.d/*
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.5.4 Ensure prelink is disabled (Automated)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Run the following command to uninstall prelink:

```text
# yum remove prelink
```

## 1.6.1.1 Ensure SELinux is installed (Automated)

Level: L1

Run the following command to install SELinux:

```text
# yum install libselinux
```

## 1.6.1.2 Ensure SELinux is not disabled in bootloader configuration (Automated)

Level: L1

Edit /boot/grub/grub.conf, or on UEFI systems edit /boot/efi/EFI/*/grub.conf, and
remove all instances of selinux=0 and enforcing=0 on all kernel lines.

## 1.6.1.3 Ensure SELinux policy is configured (Automated)

Level: L1

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

## 1.6.1.4 Ensure the SELinux mode is enforcing or permissive (Automated)

Level: L1

Run one of the following commands to set SELinux's running mode:
To set SELinux mode to Enforcing:

```text
# setenforce 1
```

OR
To set SELinux mode to Permissive:

```text
# setenforce 0
```

Edit the /etc/selinux/config file to set the SELINUX parameter:
For Enforcing mode:

```text
SELINUX=enforcing
```

OR
For Permissive mode:

```text
SELINUX=permissive
```

## 1.6.1.5 Ensure the SELinux mode is enforcing (Automated)

Level: L2

Run the following command to set SELinux's running mode:

```text
# setenforce 1
```

Edit the /etc/selinux/config file to set the SELINUX parameter:
For Enforcing mode:

```text
SELINUX=enforcing
```

## 1.6.1.6 Ensure no unconfined daemons exist (Automated)

Level: L1

Investigate any unconfined processes found during the audit action. They may need to have
an existing security context assigned to them or a policy built for them.

## 1.6.1.7 Ensure SETroubleshoot is not installed (Automated)

Level: L1

Run the following command to Uninstall setroubleshoot:

```text
# yum remove setroubleshoot
```

## 1.6.1.8 Ensure the MCS Translation Service (mcstrans) is not installed (Automated)

Level: L1

Run the following command to uninstall mcstrans:

```text
# yum remove mcstrans
```

## 1.7.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy, remove
any instances of \m , \r , \s , \v or references to the OS platform
OR
If the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

## 1.7.2 Ensure local login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
```

## 1.7.3 Ensure remote login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.7.4 Ensure permissions on /etc/motd are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/motd :

```text
# chown root:root /etc/motd
# chmod u-x,go-wx /etc/motd
```

## 1.7.5 Ensure permissions on /etc/issue are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue :

```text
# chown root:root /etc/issue
# chmod u-x,go-wx /etc/issue
```

## 1.7.6 Ensure permissions on /etc/issue.net are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue.net :

```text
# chown root:root /etc/issue.net
# chmod u-x,go-wx /etc/issue.net
```

## 1.8.1 Ensure GNOME Display Manager is removed (Manual)

Level: L2

Run the following command to remove the gdm package

```text
# yum remove gdm
```

## 1.8.2 Ensure GDM login banner is configured (Automated)

Level: L1

Edit or create the file /etc/dconf/profile/gdm and add the following:

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Edit or create the file /etc/dconf/db/gdm.d/ and add the following: (This is typically
/etc/dconf/db/gdm.d/01-banner-message)

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='<banner message>'
```

Example Banner Text: 'Authorized users only. All activity may be monitored and reported.'
Run the following command to update the system databases:

```text
# dconf update
```

## 1.8.3 Ensure last logged in user display is disabled (Automated)

Level: L1

Edit or create the file /etc/dconf/profile/gdm and add the following:

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Edit or create the file /etc/dconf/db/gdm.d/ and add the following: (This is typically
/etc/dconf/db/gdm.d/00-login-screen)

```text
[org/gnome/login-screen]
# Do not show the user list
disable-user-list=true
```

Run the following command to update the system databases:

```text
# dconf update
```

## 1.8.4 Ensure XDCMP is not enabled (Automated)

Level: L1

Edit the file /etc/gdm/custom.conf and remove the line

```text
Enable=true
```

## 1.9 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Use your package manager to update all packages on the system according to site policy.
The following command will install all available updates:

```text
# yum update
```

## 2.1.1 Ensure chargen services are not enabled (Automated)

Level: L1

Run the following commands to disable chargen-dgram and chargen-stream :

```text
# chkconfig chargen-dgram off
# chkconfig chargen-stream off
```

## 2.1.2 Ensure daytime services are not enabled (Automated)

Level: L1

Run the following commands to disable daytime -dgram and daytime -stream:

```text
# chkconfig daytime-dgram off
# chkconfig daytime-stream off
```

## 2.1.3 Ensure discard services are not enabled (Automated)

Level: L1

Run the following commands to disable discard -dgram and discard -stream:

```text
# chkconfig discard-dgram off
# chkconfig discard-stream off
```

## 2.1.4 Ensure echo services are not enabled (Automated)

Level: L1

Run the following commands to disable echo -dgram and echo -stream:

```text
# chkconfig echo-dgram off
# chkconfig echo-stream off
```

## 2.1.5 Ensure time services are not enabled (Automated)

Level: L1

Run the following commands to disable time -dgram and time -stream:

```text
# chkconfig time-dgram off
# chkconfig time-stream off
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

## 2.1.8 Ensure tftp server is not enabled (Automated)

Level: L1

Run the following command to disable tftp:

```text
# chkconfig tftp off
```

## 2.1.9 Ensure rsync service is not enabled (Automated)

Level: L1

Run the following command to disable rsync :

```text
# chkconfig rsync off
```

## 2.1.10 Ensure xinetd is not enabled (Automated)

Level: L1

Run one of the following command to disable xinetd :

```text
# chkconfig xinetd off
```

## 2.2.1.1 Ensure time synchronization is in use (Manual)

Level: L1

Run One of the following commands to install chrony or NTP:
To install chrony:
Run the following command:

```text
# yum install chrony
```

OR
To install ntp:
Run the following command:

```text
# yum install ntp
```

Note: On systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.

## 2.2.1.2 Ensure chrony is configured (Automated)

Level: L1

Add or edit server or pool lines to /etc/chrony.conf as appropriate:

```text
server <remote-server>
```

Add or edit the OPTIONS in /etc/sysconfig/chronyd to include '-u chrony':

```text
OPTIONS="-u chrony"
```

## 2.2.1.3 Ensure ntp is configured (Automated)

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

Add or edit the OPTIONS in /etc/sysconfig/ntpd to include '-u ntp:ntp':

```text
OPTIONS="-u ntp:ntp"
```

## 2.2.2 Ensure X11 Server components are not installed (Automated)

Level: L1

Run the following command to remove the X Windows Server packages:

```text
# yum remove xorg-x11-server*
```

## 2.2.3 Ensure Avahi Server is not installed (Automated)

Level: L1 Server , L2 Workstation

Run the following command to remove avahi:

```text
# yum remove avahi
```

## 2.2.4 Ensure CUPS is not installed (Automated)

Level: L1

Run the following command to remove cups:

```text
# yum remove cups
```

## 2.2.5 Ensure DHCP Server is not installed (Automated)

Level: L1

Run the following command to remove dhcp:

```text
# yum remove dhcp
```

## 2.2.6 Ensure LDAP server is not installed (Automated)

Level: L1

Run the following command to remove openldap-servers:

```text
# yum remove openldap-servers
```

## 2.2.7 Ensure DNS Server is not installed (Automated)

Level: L1

Run the following command to remove bind:

```text
# yum remove bind
```

## 2.2.8 Ensure FTP Server is not installed (Automated)

Level: L1

Run the following command to remove vsftpd:

```text
# yum remove vsftpd
```

## 2.2.9 Ensure HTTP server is not installed (Automated)

Level: L1

Run the following command to remove httpd:

```text
# yum remove httpd
```

## 2.2.10 Ensure IMAP and POP3 server is not installed (Automated)

Level: L1

Run the following command to remove dovecot:

```text
# yum remove dovecot
```

## 2.2.11 Ensure Samba is not installed (Automated)

Level: L1

Run the following command to remove samba:

```text
# yum remove samba
```

## 2.2.12 Ensure HTTP Proxy Server is not installed (Automated)

Level: L1

Run the following command to remove the squid package:

```text
# yum remove squid
```

## 2.2.13 Ensure net-snmp is not installed (Automated)

Level: L1

Run the following command to remove net-snmpd:

```text
# yum remove net-snmp
```

## 2.2.14 Ensure NIS server is not installed (Automated)

Level: L1

Run the following command to remove ypserv:

```text
# yum remove ypserv
```

## 2.2.15 Ensure telnet-server is not installed (Automated)

Level: L1

Run the following command to remove the telnet-server package:

```text
# yum remove telnet-server
```

## 2.2.16 Ensure nfs-utils is not installed or the nfs-server service is disabled (Automated)

Level: L1

Run the following command to remove nfs-utils:

```text
# yum remove nfs-utils
```

OR if the nfs-package is required as a dependency:
Run the following commands to disable nfs-server service:

```text
# chkconfig nfs off
```

## 2.2.17 Ensure rpcbind is not installed or the rpcbind service is disabled (Automated)

Level: L1

Run the following command to remove rpcbind

```text
# yum remove rpcbind
```

OR if the rpcbind package is required as a dependency:
Run the following commands to disable rpcbind:

```text
# chkconfig rpcbind off
```

## 2.2.18 Ensure mail transfer agent is configured for local-only mode (Automated)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section. If
the line already exists, change it to look like the line below:

```text
inet_interfaces = loopback-only
```

Run the following command to restart postfix:

```text
# systemctl restart postfix
```

## 2.3.1 Ensure NIS Client is not installed (Automated)

Level: L1

Run the following command to remove the ypbind package:

```text
# yum remove ypbind
```

## 2.3.2 Ensure rsh client is not installed (Automated)

Level: L1

Run the following command to remove the rsh package:

```text
# yum remove rsh
```

## 2.3.3 Ensure talk client is not installed (Automated)

Level: L1

Run the following command to remove the talk package:

```text
# yum remove talk
```

## 2.3.4 Ensure telnet client is not installed (Automated)

Level: L1

Run the following command to remove the telnet package:

```text
# yum remove telnet
```

## 2.3.5 Ensure LDAP client is not installed (Automated)

Level: L1

Run the following command to remove the openldap-clients package:

```text
# yum remove openldap-clients
```

## 3.1.1 Disable IPv6 (Manual)

Level: L2

Use one of the two following methods to disable IPv6 on the system:
To disable IPv6 through the GRUB config:
Edit /boot/grub/grub.conf to include ipv6.disable=1 on all kernel lines:
Example:

```text
        kernel /vmlinuz-2.6.32-754.el6.x86_64 ro root=UUID=ed90a503-bea9-4f2c-b24a-e9191f6e154b rd_NO_LUKS rd_NO_LVM LANG=en_US.UTF-8 rd_NO_MD SYSFONT=latarcyrheb-sun16 crashkernel=auto  KEYBOARDTYPE=pc KEYTABLE=us rd_NO_DM rhgb quiet audit=1 ipv6.disable=1
```

OR
To disable IPv6 through sysctl settings:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/*.conf file:

```text
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.disable_ipv6=1
# sysctl -w net.ipv6.conf.default.disable_ipv6=1
# sysctl -w net.ipv6.route.flush=1
```

## 3.1.2 Ensure wireless interfaces are disabled (Manual)

Level: L1 Server , L2 Workstation

Run the following command to disable any wireless interfaces:

```text
# ip link set <interface> down
```

Disable any wireless interfaces in your network configuration.

## 3.2.1 Ensure IP forwarding is disabled (Automated)

Level: L1

Run the following commands to restore the default parameters and set the active kernel
parameters:

```text
# grep -Els "^\s*net\.ipv4\.ip_forward\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.ip_forward\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.ip_forward=0; sysctl -w net.ipv4.route.flush=1
# grep -Els "^\s*net\.ipv6\.conf\.all\.forwarding\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv6\.conf\.all\.forwarding\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv6.conf.all.forwarding=0; sysctl -w net.ipv6.route.flush=1
```

## 3.2.2 Ensure packet redirect sending is disabled (Automated)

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

## 3.3.1 Ensure source routed packets are not accepted (Automated)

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

IF IPv6 is not disabled:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.accept_source_route = 0 net.ipv6.conf.default.accept_source_route = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_source_route=0
# sysctl -w net.ipv6.conf.default.accept_source_route=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.2 Ensure ICMP redirects are not accepted (Automated)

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

IF IPv6 is not disabled:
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

## 3.3.3 Ensure secure ICMP redirects are not accepted (Automated)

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

## 3.3.4 Ensure suspicious packets are logged (Automated)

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

## 3.3.5 Ensure broadcast ICMP requests are ignored (Automated)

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

## 3.3.6 Ensure bogus ICMP responses are ignored (Automated)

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

## 3.3.7 Ensure Reverse Path Filtering is enabled (Automated)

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

## 3.3.8 Ensure TCP SYN Cookies is enabled (Automated)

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

## 3.3.9 Ensure IPv6 router advertisements are not accepted (Automated)

Level: L1

IF IPv6 is enabled:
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

## 3.4.1 Ensure TCP Wrappers is installed (Automated)

Level: L1

Run the following command to install tcp_wrappers:

```text
# yum install tcp_wrappers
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

Run the following command to create /etc/hosts.deny:

```text
# echo "ALL: ALL" >> /etc/hosts.deny
```

## 3.4.4 Ensure permissions on /etc/hosts.allow are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/hosts.allow :

```text
# chown root:root /etc/hosts.allow
# chmod u-x,go-wx /etc/hosts.allow
```

## 3.4.5 Ensure permissions on /etc/hosts.deny are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/hosts.deny :

```text
# chown root:root /etc/hosts.deny
# chmod u-x,go-wx /etc/hosts.deny
```

## 3.5.1 Ensure DCCP is disabled (Manual)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/dccp.conf
Add the following line:

```text
install dccp /bin/true
```

## 3.5.2 Ensure SCTP is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/sctp.conf
Add the following line:

```text
install sctp /bin/true
```

## 3.5.3 Ensure RDS is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/rds.conf
Add the following line:

```text
install rds /bin/true
```

## 3.5.4 Ensure TIPC is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: /etc/modprobe.d/tipc.conf
Add the following line:

```text
install tipc /bin/true
```

## 3.6.1.1 Ensure iptables is installed (Automated)

Level: L1

Run the following command to install iptables:

```text
# yum install iptables
```

## 3.6.2.1 Ensure IPv4 default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.6.2.2 Ensure IPv4 loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.6.2.3 Ensure IPv4 outbound and established connections are configured (Manual)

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

## 3.6.2.4 Ensure IPv4 firewall rules exist for all open ports (Manual)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.6.3.1 Ensure IPv6 default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.6.3.2 Ensure IPv6 loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.6.3.3 Ensure IPv6 outbound and established connections are configured (Manual)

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
```

## 3.6.3.4 Ensure IPv6 firewall rules exist for all open ports (Manual)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 4.1.1.1 Ensure auditd is installed (Automated)

Level: L2

Run the following command to Install auditd

```text
# yum install audit audit-libs
```

## 4.1.1.2 Ensure augenrules is enabled (Automated)

Level: L2

Edit the /etc/sysconfig/auditd file and edit or add the line:

```text
USE_AUGENRULES="yes"
```

## 4.1.1.3 Ensure auditd service is enabled (Automated)

Level: L2

Run the following command to enable auditd:

```text
# chkconfig auditd on
```

## 4.1.1.4 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Run the following command to add audit=1 to each line starting with kernel in grub.conf

```text
[ -f /boot/efi/EFI/*/grub.conf ] && sed -ri 's/(^\s*kernel\s+.*)$/\1 audit=1/g' /boot/efi/EFI/*/grub.conf || sed -ri 's/(^\s*kernel\s+.*)$/\1 audit=1/g' /boot/grub/grub.conf
```

## 4.1.2.1 Ensure audit log storage size is configured (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site policy:

```text
max_log_file = <MB>
```

## 4.1.2.2 Ensure audit logs are not automatically deleted (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 4.1.2.3 Ensure system is disabled when audit logs are full (Automated)

Level: L2

Set the following parameters in /etc/audit/auditd.conf:

```text
space_left_action = email
action_mail_acct = root
admin_space_left_action = halt
```

## 4.1.2.4 Ensure audit_backlog_limit is sufficient (Automated)

Level: L2

Edit /boot/grub/grub.conf or /boot/efi/EFI/*/grub.conf on UEFI systems and add
audit_backlog_limit=\<BACKLOG SIZE\> to each line beginning with kernel:
Example:

```text
[ -f /boot/efi/EFI/*/grub.conf ] && sed -ri 's/(^\s*kernel\s+.*)$/\1 audit_backlog_limit=8192/g' /boot/efi/EFI/*/grub.conf || sed -ri 's/(^\s*kernel\s+.*)$/\1 audit_backlog_limit=8192/g' /boot/grub/grub.conf
```

## 4.1.3 Ensure events that modify date and time information are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-time_change.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-time_change.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S adjtimex -S settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b64 -S clock_settime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

## 4.1.4 Ensure events that modify user/group information are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/10-identity.rules
Add the following lines:

```text
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
```

## 4.1.5 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-system_local.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-system_local.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

## 4.1.6 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/10-MAC_policy.rules
Add the following lines:

```text
-w /etc/selinux/ -p wa -k MAC-policy
-w /usr/share/selinux/ -p wa -k MAC-policy
```

## 4.1.7 Ensure login and logout events are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/10-logins.rules
Add the following lines:

```text
-w /var/log/lastlog -p wa -k logins
-w /var/run/faillock/ -p wa -k logins
```

## 4.1.8 Ensure session initiation information is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/10-rules.d/session.rules
Add the following lines:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k logins
-w /var/log/btmp -p wa -k logins
```

## 4.1.9 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2

For 32 bit systems edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-perm_mod.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=500 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=500 -F auid!=4294967295 -k perm_mod
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-perm_mod.rules
Add the following lines:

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

## 4.1.10 Ensure unsuccessful unauthorized file access attempts are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-access.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-access.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=500 -F auid!=4294967295 -k access
```

## 4.1.11 Ensure use of privileged commands is collected (Automated)

Level: L2

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them.
The audit parameters associated with this are as follows:
• -F path=" $1 " - will populate each file name found through the find command and
processed by awk.
• -F perm=x - will write an audit record if the file is executed.
• -F audit\>=500 - will write a record if the user executing the command is not a
privileged user.
• -F auid!= 4294967295 - will ignore Daemon events
All audit records should be tagged with the identifier "privileged".
Run the following command replacing with a list of partitions where programs can be
executed from on your system:

```text
# find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }'
```

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules and add all
resulting lines to the file.
Example:

```text
# find / -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }' >> /etc/audit/rules.d/10-privileged.rules
```

## 4.1.12 Ensure successful file system mounts are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-mounts.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-mounts.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=500 -F auid!=4294967295 -k mounts
```

## 4.1.13 Ensure file deletion events by users are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-deletion.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=500 -F auid!=4294967295 -k delete
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-deletion.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F
auid>=500 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=500 -F auid!=4294967295 -k delete
```

## 4.1.14 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/10-scope.rules
Add the following lines:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d/ -p wa -k scope
```

## 4.1.15 Ensure system administrator command executions (sudo) are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in
.rules:
Example: vi /etc/audit/rules.d/10-actions.rules
Add the following line:

```text
-a exit,always -F arch=b32 -C euid!=uid -F euid=0 -F auid>=500 -F auid!=4294967295 -S execve -k actions
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in
.rules:
Example: vi /etc/audit/rules.d/10-actions.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -C euid!=uid -F euid=0 -F auid>=500 -F auid!=4294967295 -S execve -k actions
-a always,exit -F arch=b32 -C euid!=uid -F euid=0 -F auid>=500 -F auid!=4294967295 -S execve -k actions
```

## 4.1.16 Ensure kernel module loading and unloading is collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-modules.rules
Add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules
```

For 64 bit systems edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/10-modules.rules
Add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

## 4.1.17 Ensure the audit configuration is immutable (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the following line
at the end of the file:

```text
-e 2
```

## 4.2.1.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

```text
# yum install rsyslog
```

## 4.2.1.2 Ensure rsyslog Service is enabled (Automated)

Level: L1

Run the following command to enable rsyslog :

```text
# chkconfig rsyslog on
```

## 4.2.1.3 Ensure logging is configured (Manual)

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

## 4.2.1.4 Ensure rsyslog default file permissions configured (Automated)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and set $FileCreateMode to
0640 or more restrictive:

```text
$FileCreateMode 0640
```

## 4.2.1.5 Ensure rsyslog is configured to send logs to a remote log host (Automated)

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

## 4.2.1.6 Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual)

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

## 4.2.2 Ensure permissions on all logfiles are configured (Automated)

Level: L1

Run the following command to set permissions on all existing log files:

```text
# find /var/log -type f -exec chmod g-wx,o-rwx {} +
```

## 4.2.3 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated according
to site policy.

## 5.1.1 Ensure cron daemon is enabled (Automated)

Level: L1

Run the following command to enable cron :

```text
# chkconfig crond on
```

## 5.1.2 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod u-x,og-rwx /etc/crontab
```

## 5.1.3 Ensure permissions on /etc/cron.hourly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.hourly/
directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.daily
directory:

```text
# chown root:root /etc/cron.daily
# chmod og-rwx /etc/cron.daily
```

## 5.1.5 Ensure permissions on /etc/cron.weekly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.weekly/
directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

## 5.1.6 Ensure permissions on /etc/cron.monthly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.monthly
directory:

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.d directory:

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

## 5.1.8 Ensure cron is restricted to authorized users (Automated)

Level: L1

Run the following command to remove /etc/cron.deny:

```text
# rm /etc/cron.deny
```

Run the following command to create /etc/cron.allow

```text
# touch /etc/cron.allow
```

Run the following commands to set the owner and permissions on /etc/cron.allow:

```text
# chown root:root /etc/cron.allow
# chmod u-x,og-rwx /etc/cron.allow
```

## 5.1.9 Ensure at is restricted to authorized users (Automated)

Level: L1

Run the following command to remove /etc/at.deny:

```text
# rm /etc/at.deny
```

Run the following command to create /etc/at.allow

```text
# touch /etc/at.allow
```

Run the following commands to set the owner and permissions on /etc/at.allow:

```text
# chown root:root /etc/at.allow
# chmod u-x,og-rwx /etc/at.allow
```

## 5.2.1 Ensure sudo is installed (Automated)

Level: L1

Run the following command to install sudo.

```text
# yum install sudo
```

## 5.2.2 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo or visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults use_pty
```

## 5.2.3 Ensure sudo log file exists (Automated)

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo or visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

Example:

```text
Defaults  logfile="/var/log/sudo.log"
```

## 5.3.1 Ensure permissions on /etc/ssh/sshd_config are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod og-rwx /etc/ssh/sshd_config
```

## 5.3.2 Ensure permissions on SSH private host key files are configured (Automated)

Level: L1

Run the following commands to set permissions, ownership, and group on the private SSH
host key files:

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod u-x,g-wx,o-rwx {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:ssh_keys {} \;
```

## 5.3.3 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1

Run the following commands to set permissions and ownership on the SSH host public key
files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod u-x,go-wx {} \;
#find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
```

## 5.3.4 Ensure SSH Protocol is set to 2 (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

## 5.3.5 Ensure SSH access is limited (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
```

OR

```text
AllowGroups <grouplist>
```

OR

```text
DenyUsers <userlist>
```

OR

```text
DenyGroups <grouplist>
```

## 5.3.6 Ensure SSH LogLevel is appropriate (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel VERBOSE
```

OR

```text
LogLevel INFO
```

## 5.3.7 Ensure SSH X11 forwarding is disabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 5.3.8 Ensure SSH MaxAuthTries is set to 4 or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 5.3.9 Ensure SSH IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 5.3.10 Ensure SSH HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 5.3.11 Ensure SSH root login is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 5.3.12 Ensure SSH PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 5.3.13 Ensure SSH PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 5.3.14 Ensure only strong Ciphers are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the Ciphers line to contain a comma
separated list of the site approved ciphers
Example:

```text
Ciphers aes256-ctr,aes192-ctr,aes128-ctr
```

## 5.3.15 Ensure only strong MAC algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved MACs
Example:

```text
MACs hmac-sha2-512,hmac-sha2-256
```

## 5.3.16 Ensure only strong Key Exchange algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of the site approved key exchange algorithms
Example:

```text
KexAlgorithms diffie-hellman-group-exchange-sha256
```

## 5.3.17 Ensure SSH Idle Timeout Interval is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy. This
should include ClientAliveInterval between 1 and 300 and ClientAliveCountMax
between 1 and 3:

```text
ClientAliveInterval 300
ClientAliveCountMax 3
```

## 5.3.18 Ensure SSH LoginGraceTime is set to one minute or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

## 5.3.19 Ensure SSH warning banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

## 5.3.20 Ensure SSH PAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
UsePAM yes
```

## 5.3.21 Ensure SSH AllowTcpForwarding is disabled (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
AllowTcpForwarding no
```

## 5.3.22 Ensure SSH MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
maxstartups 10:30:60
```

## 5.3.23 Ensure SSH MaxSessions is limited (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxSessions 10
```

## 5.4.1 Ensure password creation requirements are configured (Automated)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include the
appropriate options for pam_cracklib.so and to conform to site policy:

```text
password requisite pam_cracklib.so try_first_pass retry=3 minlen=14 dcredit=-1 ucredit=-1 ocredit=-1 lcredit=-1
```

## 5.4.2 Ensure lockout for failed password attempts is configured (Automated)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files and add the
following pam_faillock.so lines surrounding a pam_unix.so line modify the pam_unix.so
is [success=1 default=bad] as listed in both:

```text
auth required pam_faillock.so preauth audit silent deny=5 unlock_time=900 auth [success=1 default=bad] pam_unix.so
auth [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 auth sufficient pam_faillock.so authsucc audit deny=5 unlock_time=900
```

## 5.4.3 Ensure password reuse is limited (Automated)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include the
remember option and conform to site policy as shown:

```text
password sufficient pam_unix.so remember=5
```

OR

```text
password required pam_pwhistory.so remember=5
```

## 5.4.4 Ensure password hashing algorithm is SHA-512 (Automated)

Level: L1

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include the
sha512 option for pam_unix.so as shown:

```text
password sufficient pam_unix.so sha512
```

## 5.5.1.1 Ensure password expiration is 365 days or less (Automated)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 365
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 365 <user>
```

## 5.5.1.2 Ensure minimum days between password changes is configured (Automated)

Level: L1

Set the PASS_MIN_DAYS parameter to 1 in /etc/login.defs :

```text
PASS_MIN_DAYS 1
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 1 <user>
```

## 5.5.1.3 Ensure password expiration warning days is 7 or more (Automated)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs :

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

## 5.5.1.4 Ensure inactive password lock is 30 days or less (Automated)

Level: L1

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

## 5.5.1.5 Ensure all users last password change date is in the past (Automated)

Level: L1

Investigate any users with a password change date in the future and correct them. Locking
the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.5.2 Ensure system accounts are secured (Automated)

Level: L1

Set the shell for any accounts returned by the audit to nologin:

```text
# usermod -s $(which nologin) <user>
```

Lock any non root accounts returned by the audit:

```text
# usermod -L <user>
```

The following command will set all system accounts to a non login shell:

```text
awk -F: '($1!="root" && $1!="sync" && $1!="shutdown" && $1!="halt" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $7!="'"$(which nologin)"'" && $7!="/bin/false" && $7!="/usr/bin/false") {print $1}' /etc/passwd | while read -r user; do usermod -s "$(which nologin)" "$user"; done
```

The following command will automatically lock not root system accounts:

```text
awk -F: '($1!="root" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"') {print $1}' /etc/passwd | xargs -I '{}' passwd -S '{}' | awk '($2!="L" && $2!="LK") {print $1}' | while read -r user; do usermod -L "$user"; done
```

## 5.5.3 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 5.5.4 Ensure default user shell timeout is configured (Automated)

Level: L1

Review /etc/bashrc, /etc/profile, and all files ending in *.sh in the /etc/profile.d/
directory and remove or edit all TMOUT=_n_ entries to follow local site policy. TMOUT should
not exceed 900 or be equal to 0.
Configure TMOUT in one of the following files:
• A file in the /etc/profile.d/ directory ending in .sh
• /etc/profile
• /etc/bashrc
TMOUT configuration examples:
• As multiple lines:

```text
TMOUT=900
readonly TMOUT
export TMOUT
```

• As a single line:

```text
readonly TMOUT=900 ; export TMOUT
```

## 5.5.5 Ensure default user umask is configured (Automated)

Level: L1

Review /etc/bashrc, /etc/profile, and all files ending in *.sh in the /etc/profile.d/ directory
and remove or edit all umask entries to follow local site policy. Any remaining entries
should be: umask 027, umask u=rwx,g=rx,o= or more restrictive.
Configure umask in one of the following files:
• A file in the /etc/profile.d/ directory ending in .sh
• /etc/profile
• /etc/bashrc
Example:

```text
# vi /etc/profile.d/set_umask.sh
umask 027
```

## 5.6 Ensure root login is restricted to system console (Manual)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.7 Ensure access to the su command is restricted (Automated)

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

Run the following command to set permissions on /etc/passwd :

```text
# chown root:root /etc/passwd
# chmod u-x,go-wx /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/passwd- are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/passwd-:

```text
# chown root:root /etc/passwd-
# chmod u-x,go-wx /etc/passwd-
```

## 6.1.4 Ensure permissions on /etc/group are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/group :

```text
# chown root:root /etc/group
# chmod u-x,go-wx /etc/group
```

## 6.1.5 Ensure permissions on /etc/group- are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/group- :

```text
# chown root:root /etc/group-
# chmod u-x,go-wx /etc/group-
```

## 6.1.6 Ensure permissions on /etc/shadow are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/shadow :

```text
# chown root:root /etc/shadow
# chmod 000 /etc/shadow
```

## 6.1.7 Ensure permissions on /etc/shadow- are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/shadow-:

```text
# chown root:root /etc/shadow-
# chmod 000 /etc/shadow-
```

## 6.1.8 Ensure permissions on /etc/gshadow are configured (Automated)

Level: L1

Run the following chown to set permissions on /etc/gshadow:

```text
# chown root:root /etc/gshadow
# chmod 000 /etc/gshadow
```

## 6.1.9 Ensure permissions on /etc/gshadow- are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/gshadow- :

```text
# chown root:root /etc/gshadow-
# chmod 000 /etc/gshadow-
```

## 6.1.10 Ensure no world writable files exist (Automated)

Level: L1

Removing write access for the "other" category ( chmod o-w \<filename\> ) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 6.1.11 Ensure no unowned files or directories exist (Automated)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.12 Ensure no ungrouped files or directories exist (Automated)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.13 Audit SUID executables (Manual)

Level: L1

Ensure that no rogue SUID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.1.14 Audit SGID executables (Manual)

Level: L1

Ensure that no rogue SGID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.2.1 Ensure accounts in /etc/passwd use shadowed passwords (Automated)

Level: L1

If any accounts in the /etc/passwd file do not have a single x in the password field, run the
following command to set these accounts to use shadowed passwords:

```text
# sed -e 's/^\([a-zA-Z0-9_]*\):[^:]*:/\1:x:/' -i /etc/passwd
```

Investigate to determine if the account is logged in and what it is being used for, to
determine if it needs to be forced off.

## 6.2.2 Ensure /etc/shadow password fields are not empty (Automated)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following command
to lock the account until it can be determined why it does not have a password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.3 Ensure no legacy "+" entries exist in /etc/passwd (Automated)

Level: L1

Remove any legacy '+' entries from /etc/passwd if they exist.

## 6.2.4 Ensure no legacy "+" entries exist in /etc/shadow (Automated)

Level: L1

Remove any legacy '+' entries from /etc/shadow if they exist.

## 6.2.5 Ensure no legacy "+" entries exist in /etc/group (Automated)

Level: L1

Remove any legacy '+' entries from /etc/group if they exist.

## 6.2.6 Ensure root is the only UID 0 account (Automated)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.7 Ensure root PATH Integrity (Automated)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.8 Ensure all users' home directories exist (Automated)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory. Users without an assigned home directory should be removed or
assigned a home directory as appropriate.
The following script will create a home directory for users with an interactive shell who's
home directory doesn't exist:

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' /etc/passwd | while read -r user dir; do
  if [ ! -d "$dir" ]; then
    mkdir "$dir"
    chmod g-w,o-wrx "$dir"
    chown "$user" "$dir"
  fi
done
```

## 6.2.9 Ensure users own their home directories (Automated)

Level: L1

Change the ownership of any home directories that are not owned by the defined user to
the correct user.
The following script will create missing home directories, set the owner, and set the
permissions for interactive users' home directories:

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' /etc/passwd | while read -r user dir; do
  if [ ! -d "$dir" ]; then
    echo "User: \"$user\" home directory: \"$dir\" does not exist, creating home directory"
    mkdir "$dir"
    chmod g-w,o-rwx "$dir"
    chown "$user" "$dir"
  else
    owner=$(stat -L -c "%U" "$dir")
    if [ "$owner" != "$user" ]; then
      chmod g-w,o-rwx "$dir"
      chown "$user" "$dir"
    fi
  fi
done
```

## 6.2.10 Ensure users' home directories permissions are 750 or more restrictive (Automated)

Level: L1

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.
The following script can be used to remove permissions is excess of 750 from users' home
directories:

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) {print $6}' /etc/passwd | while read -r dir; do
  if [ -d "$dir" ]; then
    dirperm=$(stat -L -c "%A" "$dir")
    if [ "$(echo "$dirperm" | cut -c6)" != "-" ] || [ "$(echo "$dirperm" | cut -c8)" != "-" ] || [ "$(echo "$dirperm" | cut -c9)" != "-" ] || [ "$(echo "$dirperm" | cut -c10)" != "-" ]; then
      chmod o-w,g-rwx
    fi
  fi
done
```

## 6.2.11 Ensure users' dot files are not group or world writable (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.
The following script will remove excessive permissions on dot files within interactive
users' home directories.

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' /etc/passwd | while read -r user dir; do
  if [ -d "$dir" ]; then
    for file in "$dir"/.*; do
      if [ ! -h "$file" ] && [ -f "$file" ]; then
        fileperm=$(stat -L -c "%A" "$file")
        if [ "$(echo "$fileperm" | cut -c6)" != "-" ] || [ "$(echo "$fileperm" | cut -c9)" != "-" ]; then
          chmod go-w "$file"
        fi
      fi
    done
  fi
done
```

## 6.2.12 Ensure no users have .forward files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.
The following script will remove .forward files from interactive users' home directories

```text
#!/bin/bash
awk -F: '($1!~/(root|halt|sync|shutdown)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }' /etc/passwd | while read -r dir; do
  if [ -d "$dir" ]; then
    file="$dir/.forward"
    [ ! -h "$file" ] && [ -f "$file" ] && rm -r "$file"
  fi
done
```

## 6.2.13 Ensure no users have .netrc files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc file permissions and determine the action to be
taken in accordance with local site policy.
The following script will remove .netrc files from interactive users' home directories

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }'  /etc/passwd | while read -r dir; do
  if [ -d "$dir" ]; then
    file="$dir/.netrc"
    [ ! -h "$file" ] && [ -f "$file" ] && rm -f "$file"
  fi
done
```

## 6.2.14 Ensure no users have .rhosts files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .rhosts files and determine the action to be taken in
accordance with site policy.
The following script will remove .rhosts files from interactive users' home directories

```text
#!/bin/bash
awk -F: '($1!~/(root|halt|sync|shutdown)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }' /etc/passwd | while read -r dir; do
  if [ -d "$dir" ]; then
    file="$dir/.rhosts"
    [ ! -h "$file" ] && [ -f "$file" ] && rm -r "$file"
  fi
done
```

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
