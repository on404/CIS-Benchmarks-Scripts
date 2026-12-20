# Remediation steps - CIS RHEL8 on IBM Z Linux Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of cramfs filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/cramfs.conf
and add the following line:

```text
install cramfs /bin/true
```

Run the following command to unload the cramfs module:

```text
# rmmod cramfs
```

## 1.1.1.2 Ensure mounting of vFAT filesystems is limited (Manual)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/vfat.conf

```text
install vfat /bin/true
```

Run the following command to unload the vfat module:

```text
# rmmod vfat
```

## 1.1.1.3 Ensure mounting of squashfs filesystems is disabled (Automated)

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

## 1.1.1.4 Ensure mounting of udf filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/udf.conf
and add the following line:

```text
install udf /bin/true
```

Run the following command to unload the udf module:

```text
# rmmod udf
```

## 1.1.2 Ensure /tmp is configured (Automated)

Level: L1

Configure /etc/fstab as appropriate.

```text
example:
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

OR
Run the following commands to enable systemd /tmp mounting:

```text
# systemctl unmask tmp.mount
# systemctl enable tmp.mount
```

Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to configure the /tmp
mount:

```text
[Mount]
What=tmpfs
Where=/tmp
Type=tmpfs
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

## 1.1.3 Ensure nodev option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nodev /tmp
```

OR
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

## 1.1.4 Ensure nosuid option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

or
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

## 1.1.5 Ensure noexec option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

or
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
Run the following command to remount /var/tmp:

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

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/home partition. See the fstab(5) manual page for more information.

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
# df --local -P | awk '{if (NR!=1) print $6}' | xargs -I '{}' find '{}' -xdev -type d \( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs -I '{}' chmod a+t '{}'
```

## 1.1.22 Disable Automounting (Automated)

Level: L1 Server , L2 Workstation

Run the following command to disable autofs:

```text
# systemctl --now disable autofs
```

## 1.1.23 Disable USB Storage (Automated)

Level: L1 Server , L2 Workstation

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/usb-storage.conf
and add the following line:

```text
install usb-storage /bin/true
```

Run the following command to unload the usb-storage module:

```text
rmmod usb-storage
```

## 1.1.24 Mount devices read-only that do not require write access (Optional) (Manual)

Level: L2

Add the ro option in file

```text
/etc/fstab
```

to all devices that do not require write-access.

## 1.2.1 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.2 Ensure gpgcheck is globally activated (Automated)

Level: L1

Edit /etc/yum.conf and set 'gpgcheck=1' in the [main] section.
Edit any failing files in /etc/yum.repos.d/* and set all instances of gpgcheck to '1'.

## 1.2.3 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.3.1 Ensure sudo is installed (Automated)

Level: L1

Run the following command to install sudo

```text
# dnf install sudo
```

## 1.3.2 Ensure sudo commands use pty (Automated)

Level: L1

edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f \<PATH TO FILE\>
and add the following line:

```text
Defaults use_pty
```

## 1.3.3 Ensure sudo log file exists (Automated)

Level: L1

edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f \<PATH TO FILE\>
and add the following line:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

**Example

```text
Defaults  logfile="/var/log/sudo.log"
```

## 1.3.4 Ensure sudo-specific activity logging (Manual)

Level: L1 Server , L2 Server

For all Unix distributions you must use the IBM ESD-compiled sudo binary. For Linux,
you must use the standard sudo binary which is included in your Linux distribution.

## 1.4.1 Ensure AIDE is installed (Automated)

Level: L1

Run the following command to install AIDE:

```text
# dnf install aide
```

Configure AIDE as appropriate for your environment. Consult the AIDE documentation
for options.
Initialize AIDE:
Run the following commands:

```text
# aide --init
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 1.4.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

Run the following commands:

```text
# cp ./config/aidecheck.service /etc/systemd/system/aidecheck.service
# cp ./config/aidecheck.timer /etc/systemd/system/aidecheck.timer
# chmod 0644 /etc/systemd/system/aidecheck.*
# systemctl reenable aidecheck.timer
# systemctl restart aidecheck.timer
# systemctl daemon-reload
```

OR
Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/sbin/aide --check
```

## 1.5.1 Ensure a secure IPL configuration (Manual)

Level: L1

Set the value for secure in /etc/zipl.conf to auto.

## 1.5.2 Ensure permissions on the boot loader configuration are configured (Automated)

Level: L1

To ensure the correct write permissions, enter the following commands:

```text
# chown root:root /etc/zipl.conf
# chown root:root /boot/loader/entries/*
# chmod 600 /etc/zipl.conf
# chmod 600 /boot/loader/entries/*
```

## 1.5.3 Ensure boot loader password is set (Automated)

Level: L1

Create an encrypted password with grub2-setpassword :

```text
# grub2-setpassword
Enter password: <password>
Confirm password: <password>
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.5.4 Ensure authentication required for single user mode (Automated)

Level: L1

Edit /usr/lib/systemd/system/rescue.service and add/modify the following line:

```text
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell rescue
```

Edit /usr/lib/systemd/system/emergency.service and add/modify the following line:

```text
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell emergency
```

## 1.5.5 Enable secure boot as IPL parameter (Manual)

Level: L1

Run the zipl command with following options:

```text
-S or --secure
```

SCSI IPL disk device for LPAR only: This command controls
the format of the boot data that the zipl command writes
to the IPL device. Takes the following values:
1. auto ==\> Uses the secure-boot enabled format if
the zipl command is issued on a mainframe with secure-boot support.
This is the default.-
2. 1 ==\> Enforces the secure-boot enabled format regardless of
mainframe support. Use this option to prepare boot devices for systems
other than the one you are working on. Disks with this format can only
be booted on z15 machines or later.
3. 0 ==\> Enforces the traditional format that does not support
secure boot, regardless of mainframe support. Disks with this format
can be booted on all machines but cannot be used for secure boot.

## 1.6.1 Ensure core dumps are restricted (Automated)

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

If systemd-coredump is installed:
edit /etc/systemd/coredump.conf and add/modify the following lines:

```text
Storage=none
ProcessSizeMax=0
```

Run the command:

```text
systemctl daemon-reload
```

## 1.6.2 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
kernel.randomize_va_space = 2
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.7.1.1 Ensure SELinux is installed (Automated)

Level: L2

Run the following command to install SELinux:

```text
# dnf install libselinux
```

## 1.7.1.2 Ensure SELinux is not disabled in boot loader configuration (Automated)

Level: L2

Edit /etc/default/grub and remove all instances of selinux=0 and enforcing=0 from
all CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX_DEFAULT="quiet"
GRUB_CMDLINE_LINUX=""
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.7.1.3 Ensure SELinux policy is configured (Automated)

Level: L2

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

## 1.7.1.4 Ensure the SELinux state is set to 'enforcing' (Automated)

Level: L2

In the file

```text
/etc/selinux/config
```

add or correct the SELINUX parameter to configure the system
to boot into enforcing mode:

```text
SELINUX=enforcing
```

## 1.7.1.5 Ensure no unconfined services exist (Automated)

Level: L2

Investigate any unconfined processes found during the audit action. They may need to
have an existing security context assigned to them or a policy built for them.

## 1.7.1.6 Ensure SETroubleshoot is not installed (Automated)

Level: L2

Run the following command to uninstall setroubleshoot:

```text
# dnf remove setroubleshoot
```

## 1.7.1.7 Ensure the MCS Translation Service (mcstrans) is not installed (Automated)

Level: L2

Run the following command to uninstall mcstrans:

```text
# dnf remove mcstrans
```

## 1.7.1.8 Ensure SELinux is not disabled in zIPL boot loader (Manual)

Level: L2

Run the zipl command to update

```text
/boot/bootmap
```

## 1.8.1.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
OR
If the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

## 1.8.1.2 Ensure local login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
```

## 1.8.1.3 Ensure remote login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.8.1.4 Ensure permissions on /etc/motd are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/motd :

```text
# chown root:root /etc/motd
# chmod u-x,go-wx /etc/motd
```

## 1.8.1.5 Ensure permissions on /etc/issue are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue :

```text
# chown root:root /etc/issue
# chmod u-x,go-wx /etc/issue
```

## 1.8.1.6 Ensure permissions on /etc/issue.net are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue.net :

```text
# chown root:root /etc/issue.net
# chmod u-x,go-wx /etc/issue.net
```

## 1.8.2 Ensure GDM login banner is configured (Automated)

Level: L1

Edit or create the file /etc/gdm3/greeter.dconf-defaults and add the following:

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='Authorized uses only. All activity may be monitored and reported.'
```

## 1.9 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Use your package manager to update all packages on the system according to site
policy.
The following command will install all available updates:

```text
# dnf update
```

## 1.10 Ensure system-wide crypto policy is not legacy (Automated)

Level: L1

Run the following command to change the system-wide crypto policy

```text
# update-crypto-policies --set <CRYPTO POLICY>
```

Example:

```text
# update-crypto-policies --set DEFAULT
```

Run the following to make the updated system-wide crypto policy active

```text
# update-crypto-policies
```

## 1.11 Ensure system-wide crypto policy is FUTURE or FIPS (Automated)

Level: L2

Run the following command to change the system-wide crypto policy

```text
# update-crypto-policies --set FUTURE
```

OR
To switch the system to FIPS mode, run the following command:

```text
# fips-mode-setup --enable
```

## 1.12 Ensure that the kernel has loaded all s390-specific crypto modules (Manual)

Level: L2

Install and IPL a kernel which has all required modules enabled.

## 2.1.1 Ensure xinetd is not installed (Automated)

Level: L1

Run the following command to remove xinetd:

```text
# dnf remove xinetd
```

## 2.2.1.1 Ensure time synchronization is in use (Manual)

Level: L1

On physical systems or virtual systems where host based time synchronization is not
available install chrony:
Run the folloing command to install chrony:

```text
# dnf install chrony
```

On virtual systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.

## 2.2.1.2 Ensure chrony is configured (Automated)

Level: L1

Add or edit server or pool lines to /etc/chrony.conf as appropriate:

```text
server <remote-server>
```

Configure chrony to run as the chrony user

## 2.2.2 Ensure X Window System is not installed (Automated)

Level: L1

Run the following command to remove the X Windows System packages.

```text
# dnf remove xorg-x11*
```

## 2.2.3 Ensure rsync service is not enabled (Automated)

Level: L1

Run the following command to disable rsyncd:

```text
# systemctl --now disable rsyncd
```

## 2.2.4 Ensure Avahi Server is not enabled (Automated)

Level: L1

Run the following command to disable avahi-daemon:

```text
# systemctl --now disable avahi-daemon
```

## 2.2.5 Ensure SNMP Server is not enabled (Automated)

Level: L1

Run the following command to disable snmpd:

```text
# systemctl --now disable snmpd
```

## 2.2.6 Disable the pcnfsd service (Automated)

Level: L2

Run the following command to remove the pcnfsd daemon from the system:

```text
rpm -e pcnfsd
```

## 2.2.7 Disable the tcpspray service (Automated)

Level: L2

Run the following command to remove the tcpspray service from the system:

```text
rpm -e tcpspray
```

## 2.2.8 Ensure HTTP Proxy Server is not enabled (Automated)

Level: L1

Run the following command to disable squid:

```text
# systemctl --now disable squid
```

## 2.2.9 Ensure Samba is not enabled (Automated)

Level: L1

Run the following command to disable the Samba daemon:

```text
# systemctl --now disable smb
```

## 2.2.10 Ensure IMAP and POP3 server is not enabled (Automated)

Level: L1

Run the following command to disable dovecot IMAP and POP3 servers:

```text
# systemctl disable dovecot
```

## 2.2.11 Ensure HTTP server is not enabled (Automated)

Level: L1

Run the following command to disable httpd :

```text
# systemctl --now disable httpd
```

## 2.2.12 Ensure FTP Server is not enabled (Automated)

Level: L1

Run the following command to disable vsftpd :

```text
# systemctl --now disable vsftpd
```

## 2.2.13 Ensure DNS Server is not enabled (Automated)

Level: L1

Run the following command to disable named :

```text
# systemctl --now disable named
```

## 2.2.14 Ensure NFS is not enabled (Automated)

Level: L1

Run the following commands to disable NFS:

```text
# systemctl --now disable nfs
```

## 2.2.15 Ensure RPC is not enabled (Automated)

Level: L1

Run the following commands to disable rpcbind :

```text
# systemctl --now disable rpcbind
```

## 2.2.16 Ensure LDAP server is not enabled (Automated)

Level: L1

Run the following command to disable slapd :

```text
# systemctl --now disable slapd
```

## 2.2.17 Ensure DHCP Server is not enabled (Automated)

Level: L1

Run the following command to disable dhcpd:

```text
# systemctl --now disable dhcpd
```

## 2.2.18 Ensure CUPS is not enabled (Automated)

Level: L1 Server , L2 Workstation

Run the following command to disable cups:

```text
# systemctl --now disable cups
```

## 2.2.19 Ensure NIS Server is not enabled (Automated)

Level: L1

Run the following command to disable ypserv:

```text
# systemctl --now disable ypserv
```

## 2.2.20 Ensure mail transfer agent is configured for local-only mode (Automated)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section.
If the line already exists, change it to look like the line below:

```text
inet_interfaces = loopback-only
```

Run the following command to restart postfix

```text
# systemctl restart postfix
```

## 2.3.1 Ensure NIS Client is not installed (Automated)

Level: L1

Run the following command to Uninstall ypbind

```text
# dnf remove ypbind
```

## 2.3.2 Ensure telnet client is not installed (Automated)

Level: L1

Run the following command to uninstall telnet

```text
# dnf remove telnet
```

## 2.3.3 Ensure LDAP client is not installed (Automated)

Level: L1

Run the following command to uninstall openldap-clients.

```text
# dnf remove openldap-clients
```

## 3.1.1 Ensure IP forwarding is disabled (Automated)

Level: L1

Run the following commands to restore the default parameters and set the active kernel
parameters:

```text
# grep -Els "^\s*net\.ipv4\.ip_forward\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.ip_forward\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.ip_forward=0; sysctl -w net.ipv4.route.flush=1
# grep -Els "^\s*net\.ipv6\.conf\.all\.forwarding\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv6\.conf\.all\.forwarding\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv6.conf.all.forwarding=0; sysctl -w net.ipv6.route.flush=1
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

## 3.1.3 Enable SMC-D pre-load libraries (Manual)

Level: L2

For binary applications, use the pre-load library libsmc-preload.so from the smc-tools
package.
To do so, either run your application using the command smc_run from the same
package, or set the environment variable to

```text
LD_PRELOAD=libsmc-preload.so
```

respectively.

## 3.1.4 Enable VEPA mode traffic for OSA network devices (Manual)

Level: L2

Enter the following command:

```text
echo forward >/sys/devices/qeth/<devno>/isolation
```

Note: VEPA mode requires hardware support from
the switch.
Above command will fail if no support is available.

## 3.1.5 Enable traffic isolation between OSA cards (Manual)

Level: L2

Enter the following command to enable traffic isolation for all NICs:

```text
echo drop >/sys/devices/qeth/<devno>/isolation
```

## 3.2.1 Ensure source routed packets are not accepted (Automated)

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

## 3.2.2 Ensure ICMP redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_redirects = 0
net.ipv4.conf.default.accept_redirects = 0
net.ipv6.conf.all.accept_redirects = 0
net.ipv6.conf.default.accept_redirects = 0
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

## 3.2.3 Ensure secure ICMP redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.secure_redirects = 0
net.ipv4.conf.default.secure_redirects = 0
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

Run the following command to restore the default parameters and set the active kernel
parameters:

```text
# grep -Els "^\s*net\.ipv4\.icmp_echo_ignore_broadcasts\s*=\s*0" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.icmp_echo_ignore_broadcasts\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.icmp_echo_ignore_broadcasts=1; sysctl -w net.ipv4.route.flush=1
```

## 3.2.6 Ensure bogus ICMP responses are ignored (Automated)

Level: L1

Run the following commands to restore the default parameters and set the active kernel
parameters:

```text
# grep -Els "^\s*net\.ipv4\.icmp_ignore_bogus_error_responses\s*=\s*0" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.icmp_ignore_bogus_error_responses\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1; sysctl -w net.ipv4.route.flush=1
```

## 3.2.7 Ensure reverse path filtering is enabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.d/zzz-IBM.conf:

```text
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.default.rp_filter = 1
```

Revalidate that these are the last lines returned;
remove lines from other files if necessary.
Or simply eliminate those lines in -all-
/etc/sysctl.conf and /etc/sysctl.d/* files.
Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.rp_filter=1
# sysctl -w net.ipv4.conf.default.rp_filter=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.8 Ensure TCP SYN Cookies is enabled (Automated)

Level: L1

Run the following command to restore the default parameter and set the active kernel
parameters:

```text
# grep -Els "^\s*net\.ipv4\.tcp_syncookies\s*=\s*[02]*" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.tcp_syncookies\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.tcp_syncookies=1; sysctl -w net.ipv4.route.flush=1
```

## 3.2.9 Ensure IPv6 router advertisements are not accepted (Automated)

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

3.3 Uncommon Network Protocols
The Linux kernel modules support several network protocols that are not commonly
used. If these protocols are not needed, it is recommended that they be disabled in the
kernel.
Note: This should not be considered a comprehensive list of uncommon network
protocols, you may wish to consider additions to those listed here for your environment.

## 3.3.1 Ensure DCCP is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/dccp.conf
and add the following line:

```text
install dccp /bin/true
```

## 3.3.2 Disable forwarding of packets (Automated)

Level: L2

Set the following parameter in file /etc/sysctl.d/zzz-IBM.conf:

```text
net.ipv4.ip_forward = 0
```

Then rerun the commands in the Audit Procedure to verify the results. If required,
remove the respective lines from the matched files.
Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.ip_forward=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.3 Ensure SCTP is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/sctp.conf
and add the following line:

```text
install sctp /bin/true
```

## 3.3.4 Ensure RDS is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/rds.conf
and add the following line:

```text
install rds /bin/true
```

## 3.3.5 Ensure TIPC is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/tipc.conf
and add the following line:

```text
install tipc /bin/true
```

## 3.4.1.1 Ensure a Firewall package is installed (Automated)

Level: L1

Run one of the following commands to install a Firewall package.
For firewalld:

```text
# dnf install firewalld
```

For nftables:

```text
# dnf install nftables
```

For iptables:

```text
# dnf install iptables
```

## 3.4.2.1 Ensure firewalld service is enabled and running (Automated)

Level: L1

Run the following command to enable and start firewalld

```text
# systemctl --now enable firewalld
```

## 3.4.2.2 Ensure iptables is not enabled (Automated)

Level: L1

Run the following command to stop and mask iptables

```text
systemctl --now mask iptables
```

## 3.4.2.3 Ensure nftables is not enabled (Automated)

Level: L1

Run the following command to mask and stop nftables

```text
systemctl --now mask nftables
```

## 3.4.2.4 Ensure default zone is set (Automated)

Level: L1

Run the following command to set the default zone:

```text
# firewall-cmd --set-default-zone=<NAME_OF_ZONE>
```

Example:

```text
# firewall-cmd --set-default-zone=public
```

## 3.4.2.5 Ensure network interfaces are assigned to appropriate zone (Manual)

Level: L1

Run the following command to assign an interface to the approprate zone.

```text
# firewall-cmd --zone=<Zone NAME> --change-interface=<INTERFACE NAME>
```

Example:

```text
# firewall-cmd --zone=customezone --change-interface=eth0
```

## 3.4.2.6 Ensure unnecessary services and ports are not accepted (Manual)

Level: L1

Run the following command to remove an unnecessary service:

```text
# firewall-cmd --remove-service=<service>
```

Example:

```text
#firewall-cmd --remove-service=cockpit
```

Run the following command to remove an unnecessary port:

```text
# firewall-cmd --remove-port=<port-number>/<port-type>
```

Example:

```text
# firewall-cmd --remove-port=25/tcp
```

Run the following command to make new settings persistent:

```text
# firewall-cmd --runtime-to-permanent
```

## 3.4.3.1 Ensure iptables are flushed (Manual)

Level: L1

Run the following commands to flush iptables:
For iptables:

```text
# iptables -F
```

For ip6tables

```text
# ip6tables -F
```

## 3.4.3.2 Ensure a table exists (Automated)

Level: L1

Run the following command to create a table in nftables

```text
# nft create table inet <table name>
```

Example:

```text
# nft create table inet filter
```

## 3.4.3.3 Ensure base chains exist (Automated)

Level: L1

Run the following command to create the base chains:

```text
# nft create chain inet <table name> <base chain name> { type filter hook <(input|forward|output)> priority 0 \; }
```

Example:

```text
# nft create chain inet filter input { type filter hook input priority 0 \; }
# nft create chain inet filter forward { type filter hook forward priority 0 \; }
# nft create chain inet filter output { type filter hook output priority 0 \;
}
```

## 3.4.3.4 Ensure loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# nft add rule inet filter input iif lo accept
# nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop
# nft add rule inet filter input ip6 saddr ::1 counter drop
```

## 3.4.3.5 Ensure outbound and established connections are configured (Manual)

Level: L1

Configure nftables in accordance with site policy. The following commands will
implement a policy to allow all outbound connections and all established connections:

```text
# nft add rule inet filter input ip protocol tcp ct state established accept
# nft add rule inet filter input ip protocol udp ct state established accept
# nft add rule inet filter input ip protocol icmp ct state established accept
# nft add rule inet filter output ip protocol tcp ct state new,related,established accept
# nft add rule inet filter output ip protocol udp ct state new,related,established accept
# nft add rule inet filter output ip protocol icmp ct state new,related,established accept
```

## 3.4.3.6 Ensure default deny firewall policy (Automated)

Level: L1

Run the following command for the base chains with the input, forward, and output
hooks to implement a default DROP policy:

```text
# nft chain <table family> <table name> <chain name> { policy drop \; }
```

Example:

```text
# nft chain inet filter input { policy drop \; }
# nft chain inet filter forward { policy drop \; }
# nft chain inet filter output { policy drop \; }
```

## 3.4.3.7 Ensure nftables service is enabled (Automated)

Level: L1

Run the following command to enable the nftables service:

```text
# systemctl --now enable nftables
```

## 3.4.3.8 Ensure nftables rules are permanent (Automated)

Level: L1

Edit the /etc/sysconfig/nftables.conf file and un-comment or add a line with include
\<Absolute path to nftables rules file\> for each nftables file you want included in
the nftables ruleset on boot
example:

```text
# vi /etc/sysconfig/nftables.conf
```

Add the line:

```text
include "/etc/nftables/nftables.rules"
```

## 3.4.4.1.1 Ensure iptables packages are installed (Automated)

Level: L1

Run the following command to install iptables and iptables-services

```text
# yum install iptables iptables-services
```

## 3.4.4.1.2 Ensure nftables is not installed (Automated)

Level: L1

Run the following command to remove nftables:

```text
# yum remove nftables
```

## 3.4.4.1.3 Ensure firewalld is not installed or stopped and masked (Automated)

Level: L1

Run the following command to remove firewalld

```text
# yum remove firewalld
```

OR
Run the following command to stop and mask firewalld

```text
# systemctl --now mask firewalld
```

## 3.4.4.2.1 Ensure default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.4.4.2.2 Ensure loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.4.4.2.3 Ensure outbound and established connections are configured (Manual)

Level: L1

Configure iptables in accordance with site policy. The following commands will
implement a policy to allow all outbound connections and all established connections:

```text
# iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

## 3.4.4.2.4 Ensure firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a
proper rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.4.4.3.1 Ensure IPv6 default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.4.4.3.2 Ensure IPv6 loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.4.4.3.3 Ensure IPv6 outbound and established connections are configured (Manual)

Level: L1

Configure iptables in accordance with site policy. The following commands will
implement a policy to allow all outbound connections and all established connections:

```text
# ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

## 3.4.4.3.4 Ensure IPv6 firewall rules exist for all open ports (Manual)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a
proper rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.5 Ensure wireless interfaces are disabled (Automated)

Level: L1 Server , L2 Workstation

Run the following command to disable any wireless interfaces:

```text
# nmcli radio all off
```

Disable any wireless interfaces in your network configuration.

## 3.6 Disable IPv6 (Manual)

Level: L2

Edit /etc/default/grub and add ipv6.disable=1 to the GRUB_CMDLINE_LINUX
parameters:

```text
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig –o /boot/grub2/grub.cfg
```

## 3.7 Choose hardware-accelerated cipher suites for applications using SSL/TLS (Manual)

Level: L1

Define adequate cipher suites in application specific configurations and
specify a minimum level of safe cipher suites in /etc/crypto-policies/config

## 4.1.1.1 Ensure auditd is installed (Automated)

Level: L2

Run the following command to Install auditd:

```text
# dnf install audit audit-libs
```

## 4.1.1.2 Ensure auditd service is enabled (Automated)

Level: L2

Run the following command to enable auditd:

```text
# systemctl --now enable auditd
```

## 4.1.1.3 Enable auditing for processes that start prior to auditd (Automated)

Level: L2

To ensure that new kernels and boot entries continue to enable audit, add the entry
audit=1 to file

```text
/etc/kernel/cmdline
```

## 4.1.1.4 Extend the audit backlog limit for the audit daemon (Automated)

Level: L2

Check that all boot entries in file

```text
/boot/loader/entries/*.conf
```

have the entry audit_backlog_limit=8192
included in their options.
Make sure that file

```text
/etc/zipl.conf
```

does not contain the entry image = setting,
because Red Hat Enterprise Linux 8 adheres to the
Boot Loader Specification (BLS).
Additionally, run the zipl command so that

```text
/boot/bootmap
```

is updated.
To ensure that new kernels and boot entries
continue to extend the audit log events queue,
add the audit_backlog_limit=8192 option to file

```text
/etc/kernel/cmdline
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

## 4.1.3 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/scope.rules
and add the following lines:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d/ -p wa -k scope
```

## 4.1.4 Ensure login and logout events are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/audit.rules
and add the following lines:

```text
-w /var/log/faillog -p wa -k logins
-w /var/log/lastlog -p wa -k logins
```

## 4.1.5 Ensure session initiation information is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/logins.rules
and add the following lines:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k logins
-w /var/log/btmp -p wa -k logins
```

## 4.1.6 Ensure events that modify date and time information are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/time-change.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S adjtimex -S settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b64 -S clock_settime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

## 4.1.7 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

Level: L2

On systems using SELinux Edit or create a file in the /etc/audit/rules.d/ directory
ending in .rules
Example: vi /etc/audit/rules.d/MAC-policy.rules
and add the following lines:

```text
-w /etc/selinux/ -p wa -k MAC-policy
-w /usr/share/selinux/ -p wa -k MAC-policy
```

## 4.1.8 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/system-locale.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

## 4.1.9 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/perm_mod.rules
and add the following lines:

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

## 4.1.10 Ensure unsuccessful unauthorized file access attempts are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/access.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

## 4.1.11 Ensure events that modify user/group information are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/identity.rules
and add the following lines:

```text
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
```

## 4.1.12 Ensure successful file system mounts are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/mounts.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

## 4.1.13 Ensure use of privileged commands is collected (Automated)

Level: L2

To remediate this issue, the system administrator will have to execute a find command
to locate all the privileged programs and then add an audit line for each one of them.
The audit parameters associated with this are as follows:
-F path=" $1 " - will populate each file name found through the find command and
processed by awk. -F perm=x - will write an audit record if the file is executed. -F
auid\>=1000 - will write a record if the user executing the command is not a privileged
user. -F auid!= 4294967295 - will ignore Daemon events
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
# find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }' >> /etc/audit/rules.d/privileged.rules
```

## 4.1.14 Ensure file deletion events by users are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/delete.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

## 4.1.15 Ensure kernel module loading and unloading is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/modules.rules
and add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

## 4.1.16 Ensure system administrator actions (sudolog) are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules and add the
following line:

```text
-w <Path to sudo logfile> -p wa -k actions
```

Example: vi /etc/audit/rules.d/audit.rules
and add the following line:

```text
-w /var/log/sudo.log -p wa -k actions
```

## 4.1.17 Ensure the audit configuration is immutable (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the line

```text
-e 2
```

at the end of the file

## 4.2.1.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

```text
# dnf install rsyslog
```

## 4.2.1.2 Ensure rsyslog Service is enabled (Automated)

Level: L1

Run the following command to enable rsyslog:

```text
# systemctl --now enable rsyslog
```

## 4.2.1.3 Ensure rsyslog default file permissions configured (Automated)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and set $FileCreateMode
to 0640 or more restrictive:

```text
$FileCreateMode 0640
```

## 4.2.1.4 Ensure logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files as
appropriate for your environment:

```text
*.emerg                                  :omusrmsg:*
auth,authpriv.*                          /var/log/secure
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
# systemctl restart rsyslog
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
# systemctl restart rsyslog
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
# systemctl restart rsyslog
```

## 4.2.2.1 Ensure journald is configured to send logs to rsyslog (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
ForwardToSyslog=yes
```

## 4.2.2.2 Ensure journald is configured to compress large log files (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Compress=yes
```

## 4.2.2.3 Ensure journald is configured to write logfiles to persistent disk (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Storage=persistent
```

## 4.2.3 Ensure permissions on all logfiles are configured (Automated)

Level: L1

Run the following commands to set permissions on all existing log files:

```text
find /var/log -type f -exec chmod g-wx,o-rwx "{}" + -o -type d -exec chmod g-w,o-rwx "{}" +
```

## 4.2.4 Ensure permissions on operating system resources (OSR) (Automated)

Level: L2

Run the following command to set up correct permission:

```text
chmod g-wx,o-wrx /var/log/secure
```

## 4.3 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated
according to site policy.

## 4.4 Ensure logging of login success or failure (Automated)

Level: L2

If the ActionFileDefault Template setting
is missing in file /etc/rsyslog.conf,
add it at the top.

```text
printf '1,a\n$ActionFileDefaultTemplate RSYSLOG_TraditionalFileFormat
        \n.\nw\nq\n' | ed $file
```

If the entry for 'messages' is missing in file
/etc/rsyslog.conf, add it:

```text
printf '*.info;mail.none;authpriv.none;cron.none
       /var/log/messages\n' >> $file
```

If the entry for 'secure' is missing in file
/etc/rsyslog.conf, add it:

```text
printf 'authpriv.* /var/log/secure\n' >> $file
```

If you applied any change to /etc/rsyslog.conf,
trigger a re-read of the configuration file:

```text
pkill -HUP rsyslogd
```

## 5.1.1 Ensure cron daemon is enabled (Automated)

Level: L1

Run the following command to enable cron:

```text
# systemctl --now enable crond
```

## 5.1.2 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab :

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 5.1.3 Ensure permissions on /etc/cron.hourly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.hourly :

```text
# chown root:root /etc/cron.hourly
# chmod og-rwx /etc/cron.hourly
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.daily :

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

Run the following commands to set ownership and permissions on /etc/cron.monthly :

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.d :

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

## 5.1.8 Ensure at/cron is restricted to authorized users (Automated)

Level: L1

Run the following commands to remove /etc/cron.deny and /etc/at.deny and create
and set permissions and ownership for /etc/cron.allow and /etc/at.allow :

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

Run the following commands to set ownership and permissions on
/etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod og-rwx /etc/ssh/sshd_config
```

## 5.2.2 Ensure SSH access is limited (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
DenyUsers <userlist>
DenyGroups <grouplist>
```

## 5.2.3 Ensure permissions on SSH private host key files are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the private SSH host
key files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod 0600 {} \;
```

## 5.2.4 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1

Run the following commands to set permissions and ownership on the SSH host public
key files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod 0644 {} \;
#find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
```

## 5.2.5 Ensure SSH LogLevel is appropriate (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel VERBOSE
```

OR

```text
LogLevel INFO
```

## 5.2.6 Ensure SSH X11 forwarding is disabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 5.2.7 Ensure SSH MaxAuthTries is set to 4 or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 5.2.8 Ensure SSH IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 5.2.9 Ensure SSH HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 5.2.10 Ensure SSH root login is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 5.2.11 Ensure SSH PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 5.2.12 Ensure SSH PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 5.2.13 Ensure SSH Idle Timeout Interval is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

## 5.2.14 Ensure SSH LoginGraceTime is set to one minute or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

## 5.2.15 Ensure SSH warning banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

## 5.2.16 Ensure SSH PAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
UsePAM yes
```

## 5.2.17 Ensure SSH AllowTcpForwarding is disabled (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
AllowTcpForwarding no
```

## 5.2.18 Ensure SSH MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
maxstartups 10:30:60
```

## 5.2.19 Ensure SSH MaxSessions is set to 4 or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxSessions 4
```

## 5.2.20 Ensure system-wide crypto policy is not over-ridden (Automated)

Level: L1

Run the following commands:

```text
# sed -ri "s/^\s*(CRYPTO_POLICY\s*=.*)$/# \1/" /etc/sysconfig/sshd
# systemctl reload sshd
```

## 5.3.1 Create custom authselect profile (Automated)

Level: L1

Run the following command to create a custom authselect profile:

```text
# authselect create-profile <custom-profile name> -b <default profile to
copy>
```

Example:

```text
# authselect create-profile custom-profile -b sssd --symlink-meta
```

## 5.3.2 Select authselect profile (Automated)

Level: L1

Run the following command to select a custom authselect profile

```text
# authselect select custom/<CUSTOM PROFILE NAME> {with-<OPTIONS>}
```

Example:

```text
# authselect select custom/custom-profile with-sudo with-faillock without-nullok
```

## 5.3.3 Ensure authselect includes with-faillock (Automated)

Level: L1

Run the following command to include the with-faillock option

```text
# authselect select <PROFILE NAME> with-faillock
```

Example:

```text
# authselect select custom/custom-profile with-sudo with-faillock without-nullok
```

## 5.4.1 Ensure password creation requirements are configured (Automated)

Level: L1

Edit the file /etc/security/pwquality.conf and add or modify the following line for
password length to conform to site policy

```text
minlen = 14
```

Edit the file /etc/security/pwquality.conf and add or modify the following line for
password complexity to conform to site policy

```text
minclass = 4
```

OR

```text
dcredit = -1
ucredit = -1
ocredit = -1
lcredit = -1
```

Run the following to update the system-auth and password-auth files

```text
CP=$(authselect current | awk 'NR == 1 {print $3}' | grep custom/)
for FN in system-auth password-auth; do
        [[ -n $CP ]] && PTF=/etc/authselect/$CP/$FN || PTF=/etc/authselect/$FN
        [[ -z $(grep -E '^\s*password\s+requisite\s+pam_pwquality.so\s+.*enforce-for-root\s*.*$' $PTF) ]] && sed -ri 's/^\s*(password\s+requisite\s+pam_pwquality.so\s+)(.*)$/\1\2 enforce-for-root/' $PTF
        [[ -n $(grep -E '^\s*password\s+requisite\s+pam_pwquality.so\s+.*\s+retry=\S+\s*.*$' $PTF) ]] && sed -ri '/pwquality/s/retry=\S+/retry=3/' $PTF || sed -ri 's/^\s*(password\s+requisite\s+pam_pwquality.so\s+)(.*)$/\1\2 retry=3/' $PTF
done
authselect apply-changes
```

## 5.4.2 Ensure lockout for failed password attempts is configured (Automated)

Level: L1

Set password lockouts and unlock times to conform to site policy
Run the following to update the system-auth and password-auth files. This script will
update/add the deny=5 and unlock_time=900 options.
This script should be modified as needed to follow local site policy.

```text
CP=$(authselect current | awk 'NR == 1 {print $3}' | grep custom/)
for FN in system-auth password-auth; do
        [[ -n $CP ]] && PTF=/etc/authselect/$CP/$FN || PTF=/etc/authselect/$FN
        [[ -n $(grep -E '^\s*auth\s+required\s+pam_faillock.so\s+.*deny=\S+\s*.*$' $PTF) ]] && sed -ri '/pam_faillock.so/s/deny=\S+/deny=5/g' $PTF || sed -ri 's/^\^\s*(auth\s+required\s+pam_faillock\.so\s+)(.*[^{}])(\{.*\}|)$/\1\2 deny=5 \3/' $PTF
        [[ -n $(grep -E '^\s*auth\s+required\s+pam_faillock.so\s+.*unlock_time=\S+\s*.*$' $PTF) ]] && sed -ri '/pam_faillock.so/s/unlock_time=\S+/unlock_time=900/g' $PTF || sed -ri 's/^\s*(auth\s+required\s+pam_faillock\.so\s+)(.*[^{}])(\{.*\}|)$/\1\2 unlock_time=900 \3/' $PTF
done
authselect apply-changes
```

## 5.4.3 Ensure password reuse is limited (Automated)

Level: L1

Set remembered password history to conform to site policy.
Run the following script to add or modify the pam_pwhistory.so and pam_unix.so lines to
include the remember option:

```text
CP=$(authselect current | awk 'NR == 1 {print $3}' | grep custom/)
[[ -n $CP ]] && PTF=/etc/authselect/$CP/system-auth || PTF=/etc/authselect/system-auth
[[ -n $(grep -E '^\s*password\s+(sufficient\s+pam_unix|requi(red|site)\s+pam_pwhistory).so\s+([^#]+\s+)*remember=\S+\s*.*$' $PTF) ]] && sed -ri 's/^\s*(password\s+(requisite|sufficient)\s+(pam_pwquality\.so|pam_unix\.so)\s+)(.*)(remember=\S+\s*)(.*)$/\1\4 remember=5 \6/' $PTF || sed -ri 's/^\s*(password\s+(requisite|sufficient)\s+(pam_pwquality\.so|pam_unix\.so)\s+)(.*)$/\1\4 remember=5/' $PTF
authselect apply-changes
```

## 5.4.4 Ensure password hashing algorithm is SHA-512 (Automated)

Level: L1

Set password hashing algorithm to sha512.
Run the following script to dd or modify the pam_unix.so lines in the password-auth and
system-auth files to include the sha512 option:

```text
CP=$(authselect current | awk 'NR == 1 {print $3}' | grep custom/)
for FN in system-auth password-auth; do
        [[ -z $(grep -E '^\s*password\s+sufficient\s+pam_unix.so\s+.*sha512\s*.*$' $PTF) ]] && sed -ri 's/^\s*(password\s+sufficient\s+pam_unix.so\s+)(.*)$/\1\2 sha512/' $PTF
done
authselect apply-changes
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

## 5.5.1.2 Ensure minimum days between password changes is 7 or more (Automated)

Level: L1

Set the PASS_MIN_DAYS parameter to 7 in /etc/login.defs :

```text
PASS_MIN_DAYS 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 7 <user>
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

Investigate any users with a password change date in the future and correct them.
Locking the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.5.2 Ensure system accounts are secured (Automated)

Level: L1

Run the commands appropriate for your distribution:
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
awk -F: '($1!="root" && $1!="sync" && $1!="shutdown" && $1!="halt" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $7!="'"$(which nologin)"'" && $7!="/bin/false") {print $1}' /etc/passwd | while read user do usermod -s $(which nologin) $user done
```

The following command will automatically lock not root system accounts:

```text
awk -F: '($1!="root" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"') {print $1}' /etc/passwd | xargs -I '{}' passwd -S '{}' | awk '($2!="L" && $2!="LK") {print $1}' | while read user do usermod -L $user
done
```

## 5.5.3 Ensure default user shell timeout is 900 seconds or less (Automated)

Level: L1

Edit the /etc/bashrc, /etc/profile and /etc/profile.d/*.sh files (and the appropriate
files for any other shell supported on your system) and add or edit any umask
parameters as follows:

```text
readonly TMOUT=900 ; export TMOUT
```

Note that setting the value to readonly prevents unwanted modification during runtime.

## 5.5.4 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 5.5.5 Ensure default user umask is 027 or more restrictive (Automated)

Level: L1

Edit the /etc/bashrc, /etc/profile and /etc/profile.d/*.sh files (and the appropriate
files for any other shell supported on your system) and add or edit any umask
parameters as follows:

```text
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
wheel:x:<GID>:root,<user list>
```

Example:

```text
wheel:x:10:root,user1,user2,user3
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
# chmod 644 /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/shadow are configured (Automated)

Level: L1

Run one of the following chown commands as appropriate and the chmod to set
permissions on /etc/shadow :

```text
# chown root:root /etc/shadow
# chown root:shadow /etc/shadow
# chmod o-rwx,g-wx /etc/shadow
```

## 6.1.4 Ensure permissions on /etc/group are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/group :

```text
# chown root:root /etc/group
# chmod 644 /etc/group
```

## 6.1.5 Ensure permissions on /etc/gshadow are configured (Automated)

Level: L1

Run one of the following chown commands as appropriate and the chmod to set
permissions on /etc/gshadow :

```text
# chown root:root /etc/gshadow
# chown root:shadow /etc/gshadow
# chmod o-rwx,g-rw /etc/gshadow
```

## 6.1.6 Ensure permissions on /etc/passwd- are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/passwd- :

```text
# chown root:root /etc/passwd-
# chmod u-x,go-rwx /etc/passwd-
```

## 6.1.7 Ensure permissions on /etc/shadow- are configured (Automated)

Level: L1

Run the one of the following chown commands as appropriate and the chmod to set
permissions on /etc/shadow- :

```text
# chown root:root /etc/shadow-
```

OR

```text
# chown root:shadow /etc/shadow-
# chmod u-x,go-rwx /etc/shadow-
```

## 6.1.8 Ensure permissions on /etc/group- are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/group- :

```text
# chown root:root /etc/group-
# chmod u-x,go-wx /etc/group-
```

## 6.1.9 Ensure permissions on /etc/gshadow- are configured (Automated)

Level: L1

Run one of the following chown commands as appropriate and the chmod to set
permissions on /etc/gshadow- :

```text
# chown root:root /etc/gshadow-
# chown root:shadow /etc/gshadow-
# chmod o-rwx,g-rw /etc/gshadow-
```

## 6.1.10 Ensure no world writable files exist (Automated)

Level: L1

Removing write access for the "other" category ( chmod o-w \<filename\> ) is advisable,
but always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 6.1.11 Ensure no unowned files or directories exist (Automated)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration
files, and reset the ownership of these files to some active user on the system as
appropriate.

## 6.1.12 Ensure no ungrouped files or directories exist (Automated)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration
files, and reset the ownership of these files to some active user on the system as
appropriate.

## 6.1.13 Audit SUID executables (Manual)

Level: L1

Ensure that no rogue SUID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these
binaries.

## 6.1.14 Audit SGID executables (Manual)

Level: L1

Ensure that no rogue SGID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these
binaries.

## 6.1.15 Ensure udev rules have proper ownership (Manual)

Level: L1

If the udev rules do not have the proper root user ownership, change the access rights
by using the following commands:

```text
chown -R root.root /usr/lib/udev
chown -R root.root /etc/udev/rules.d
chmod -R go-w /usr/lib/udev
chmod -R go-w /etc/udev/ruled.d
```

## 6.2.1 Ensure password fields are not empty (Automated)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following
command to lock the account until it can be determined why it does not have a
password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.2 Ensure no legacy "+" entries exist in /etc/passwd (Automated)

Level: L1

Remove any legacy '+' entries from /etc/passwd if they exist.

## 6.2.3 Ensure root PATH Integrity (Automated)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.4 Ensure no legacy "+" entries exist in /etc/shadow (Automated)

Level: L1

Remove any legacy '+' entries from /etc/shadow if they exist.

## 6.2.5 Ensure no legacy "+" entries exist in /etc/group (Automated)

Level: L1

Remove any legacy '+' entries from /etc/group if they exist.

## 6.2.6 Ensure root is the only UID 0 account (Automated)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.7 Ensure users' home directories permissions are 750 or more restrictive (Automated)

Level: L1

Making global modifications to user home directories without alerting the user
community can result in unexpected outages and unhappy users. Therefore, it is
recommended that a monitoring policy be established to report user file permissions
and determine the action to be taken in accordance with site policy.

## 6.2.8 Ensure users own their home directories (Automated)

Level: L1

Change the ownership of any home directories that are not owned by the defined user
to the correct user.

## 6.2.9 Ensure users' dot files are not group or world writable (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user dot file permissions and determine the
action to be taken in accordance with site policy.

## 6.2.10 Ensure no users have .forward files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .forward files and determine the action
to be taken in accordance with site policy.

## 6.2.11 Ensure no users have .netrc files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .netrc files and determine the action to
be taken in accordance with site policy.

## 6.2.12 Ensure users' .netrc Files are not group or world accessible (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .netrc file permissions and determine
the action to be taken in accordance with site policy.

## 6.2.13 Ensure no users have .rhosts files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user .rhosts files and determine the action to
be taken in accordance with site policy.

## 6.2.14 Ensure all groups in /etc/passwd exist in /etc/group (Automated)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.15 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned
by the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.16 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files
owned by the shared GID to determine which group they are supposed to belong to.

## 6.2.17 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.18 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have
unique GIDs.

## 6.2.19 Ensure shadow group is empty (Automated)

Level: L1

Remove all users from the shadow group, and change the primary group of any users
with shadow as their primary group.

## 6.2.20 Ensure all users' home directories exist (Automated)

Level: L1

If any users' home directories do not exist, create them and make sure the respective
user owns the directory. Users without an assigned home directory should be removed
or assigned a home directory as appropriate.

## 6.3 Enable timeout support for login shells (Automated)

Level: L2

Check if the indicated shell supports time out.
If it does and the customer requires it's usage,
update the technical specification 'agreed to values'
to reflect this requirement. Be sure to update the 'default'
requirements for setting timeout for the shell. That is, set
systems to terminate a session after a period of inactivity
as follows:
PCI Servers = 15 minutes, or 900 seconds.
GDPR Servers = 30 minutes, or 1800 seconds.
HIPAA Servers = 30 minutes, or 1800 seconds.
All other servers = 6 hours, or 21600 seconds.
If the shell is to be permitted to the general
population, add it to the shells in file
/etc/shells.

```text
usermod --shell /bin/bash $Uid
```

## 7.1.1 Ensure correct assignment of cryptographic coprocessors and domains for EP11 tokens (Manual)

Level: L1

Specify the correct assignment of cryptographic coprocessors and domains for each
EP11 token as
described in Defining an EP11 token-specific configuration file.

## 7.1.2 Ensure correct control domain assignment (Manual)

Level: L1

Change the assignment of control domains via the HMC (Hardware Management
Console). See Hardware Management Console Operations Guide. Download the PDF
and navigate to topic: Tasks -\> HMC Tasks -\> Change LPAR Cryptographic Controls.

## 7.1.3 Ensure access to cryptographic devices is allowed only through device nodes created by zcryptctl (Manual)

Level: L2

For each container create additional crypto devices as described in zcryptctl - Control
access to AP queues and functions

## 7.1.4 Configure redundant APQNs and make sure they are on different adapters (Manual)

Level: L1

Configure additional APQNs for the system by adding adapters and domains the the
LPAR on the HMC (Hardware Management Console). See Hardware Management
Console Operations Guide. Download the PDF and navigate to topic: Tasks -\> HMC
Tasks -\> Change LPAR Cryptographic Controls.

## 7.1.5 Enable CPACF feature (Manual)

Level: L1

Enable CPACF on the Hardware Management Console (HMC). See Hardware
Management Console Operations Guide. Download the PDF and navigate to topic:
Tasks -\> HMC Tasks -\> Customize/Delete Activation Profiles -\> CP Assist for
Cryptographic Functions.

## 7.2.1 Ensure cio_ignore is configured (Manual)

Level: L1

Add cio_ignore=all to the kernel command line in the boot loader entry in
/boot/loader/entries.
Then run the zipl command and restart the system.

## 7.2.2 Enable SMART monitor (Manual)

Level: L1

To enable the SMART monitor service, enter the following command:

```text
systemctl enable --now smartd.service
```

## 7.2.3 Configure dm-crypt to use XTS-PAES with 256 bit keys (Manual)

Level: L1

Reformat the device using

```text
cryptsetup luksFormat
```

and specify

```text
--cipher xts-paes
```

and --key-size 256.
See also:
Pervasive Encryption

## 7.3.1 Ensure UID uniqueness checking is active (Manual)

Level: L1

UID uniqueness checking can be enabled in the IOCDS.

## 7.3.2 NVMe setting for data resilience (Manual)

Level: L1

Configure software RAID across redundant devices either via block device level or file
system level mechanisms.

## 7.3.3 Ensure that unused PCI Devices are disabled (Manual)

Level: L1

Enter the following command to detach the devices in the IOCDS:

```text
echo 0 >/sys/bus/pci/slots/<slot>/power
```

This ensures that any events are no longer processed by
the effected hardware.

## 7.4.1 Configure SMC-D for network traffic isolation (Manual)

Level: L2

Configure individual SMC-D devices to have different VCHIDs.

## 7.4.2 Ensure RoCE card redundancy settings are configured properly (Manual)

Level: L2

Support partitions for PCI FIDs can only be configured via changes in the IOCDS data
set.
