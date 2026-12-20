# Remediation steps - CIS SUSE Linux Enterprise 12 Benchmark v3.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of squashfs filesystems is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/squashfs.conf
and add the following line:

```text
install squashfs /bin/true
```

Run the following command to unload the squashfs module:

```text
# modprobe -r squashfs
```

## 1.1.1.2 Ensure mounting of udf filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/udf.conf
and add the following line:

```text
install udf /bin/true
```

Run the following command to unload the udf module:

```text
# modprobe -r udf
```

## 1.1.1.3 Ensure mounting of FAT filesystems is limited (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf and add the
following lines:
Example: vim /etc/modprobe.d/fat.conf

```text
install fat /bin/true
install vfat /bin/true
install msdos /bin/true
```

Run the following commands to unload the msdos, vfat, and fat modules:

```text
# modprobe -r msdos
# modprobe -r vfat
# modprobe -r fat
```

## 1.1.2 Ensure /tmp is configured (Automated)

Level: L1

Create or update an entry for /tmp in either /etc/fstab OR in a systemd tmp.mount file:
If /etc/fstab is used:
• Configure /etc/fstab as appropriate.

```text
Example:
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

• Run the following command to remount /tmp

```text
# mount -o remount,noexec,nodev,nosuid /tmp
```

OR
If an explicit systemd target is used to mount /tmp:
• Run the following command to create the file /etc/systemd/system/tmp.mount if it
doesn't exist:

```text
  # [ ! -f /etc/systemd/system/tmp.mount ] && cp -v /usr/share/systemd/tmp.mount /etc/systemd/system/
```

• Edit the file /etc/systemd/system/tmp.mount:
Example tmp.mount file:

```text
#  This file is part of systemd.
#
[Unit]
Description=Temporary Directory (/tmp)
Documentation=man:hier(7) Documentation=https://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
ConditionPathIsSymbolicLink=!/tmp
DefaultDependencies=no
Conflicts=umount.target
Before=local-fs.target umount.target
After=swap.target
[Mount]
What=tmpfs
Where=/tmp
Type=tmpfs
Options=mode=1777,strictatime,nosuid,nodev,nosuid
[Install]
WantedBy=local-fs.target
```

• Run the following command to reload the systemd daemon:

```text
# systemctl daemon-reload
```

• Run the following command to unmask tmp.mount:

```text
# systemctl unmask tmp.mount
```

• Run the following command to enable and start tmp.mount:

```text
# systemctl enable --now tmp.mount
```

## 1.1.3 Ensure noexec option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file OR the /etc/systemd/system/local-
fs.target.wants/tmp.mount file:
IF /etc/fstab is used to mount /tmp
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

OR
If an explicit systemd target is used to mount /tmp:
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add noexec to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to restart the systemd daemon:

```text
#  systemctl daemon-reload
```

Run the following command to restart tmp.mount

```text
# systemctl restart tmp.mount
```

## 1.1.4 Ensure nodev option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file OR the /etc/systemd/system/local-
fs.target.wants/tmp.mount file:
IF /etc/fstab is used to mount /tmp:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nodev /tmp
```

OR
If an explicit systemd target is used to mount /tmp:
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nodev to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to restart the systemd daemon:

```text
#  systemctl daemon-reload
```

Run the following command to restart tmp.mount

```text
# systemctl restart tmp.mount
```

## 1.1.5 Ensure nosuid option set on /tmp partition (Automated)

Level: L1

IF /etc/fstab is used to mount /tmp
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

OR
If an explicit systemd target is used to mount /tmp:
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nosuid to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to restart the systemd daemon:

```text
#  systemctl daemon-reload
```

Run the following command to restart tmp.mount:

```text
# systemctl restart tmp.mount
```

## 1.1.6 Ensure /dev/shm is configured (Automated)

Level: L1

Edit /etc/fstab and add or edit the following line:

```text
tmpfs      /dev/shm    tmpfs   defaults,noexec,nodev,nosuid   0 0
```

Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.7 Ensure noexec option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.8 Ensure nodev option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.9 Ensure nosuid option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.10 Ensure separate partition exists for /var (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.11 Ensure separate partition exists for /var/tmp (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.12 Ensure noexec option set on /var/tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,noexec /var/tmp
```

## 1.1.13 Ensure nodev option set on /var/tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nodev /var/tmp
```

## 1.1.14 Ensure nosuid option set on /var/tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nosuid /var/tmp
```

## 1.1.15 Ensure separate partition exists for /var/log (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.16 Ensure separate partition exists for /var/log/audit (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.17 Ensure separate partition exists for /home (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.18 Ensure nodev option set on /home partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /home
partition. See the fstab(5) manual page for more information.
Run the following command to remount /home/ with the nodev mount option:

```text
# mount -o remount,nodev /home
```

## 1.1.19 Ensure noexec option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.20 Ensure nodev option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.21 Ensure nosuid option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.22 Ensure sticky bit is set on all world-writable directories (Automated)

Level: L1

Run the following command to set the sticky bit on all world writable directories:

```text
# df --local -P | awk '{if (NR!=1) print $6}' | xargs -I '{}' find '{}' -xdev -type d \( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs -I '{}' chmod a+t '{}'
```

## 1.1.23 Disable Automounting (Automated)

Level: L1 Server , L2 Workstation

Run the following command to mask autofs:

```text
# systemctl --now mask autofs
```

## 1.2.1 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.2 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.3 Ensure gpgcheck is globally activated (Automated)

Level: L1

Edit /etc/zypp/zypp.conf and set 'gpgcheck=1' in the [main] section.
Edit any failing files in /etc/zypp/repos.d/*.repo and set all instances of gpgcheck to 1.

## 1.3.1 Ensure sudo is installed (Automated)

Level: L1

Run the following command to install sudo.

```text
# zypper install sudo
```

## 1.3.2 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo or visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults use_pty
```

## 1.3.3 Ensure sudo log file exists (Automated)

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo or visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

Example

```text
Defaults  logfile="/var/log/sudo.log"
```

## 1.4.1 Ensure AIDE is installed (Automated)

Level: L1

Configure AIDE as appropriate for your environment. Consult the AIDE documentation for
options.
Run the following command to install AIDE:

```text
# zypper install aide
```

Run the following commands to initialize AIDE:

```text
# aide --init
# mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

## 1.4.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

If cron will be used to schedule and run aide check
Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/bin/aide --check
```

OR
If aidecheck.service and aidecheck.timer will be used to schedule and run aide check:
Create or edit the file /etc/systemd/system/aidecheck.service and add the following
lines:

```text
[Unit]
Description=Aide Check
[Service]
Type=simple
ExecStart=/usr/bin/aide --check
[Install]
WantedBy=multi-user.target
```

Create or edit the file /etc/systemd/system/aidecheck.timer and add the following lines:

```text
[Unit]
Description=Aide check every day at 5AM
[Timer]
OnCalendar=*-*-* 05:00:00
Unit=aidecheck.service
[Install]
WantedBy=multi-user.target
```

Run the following commands:

```text
# chown root:root /etc/systemd/system/aidecheck.*
# chmod 0644 /etc/systemd/system/aidecheck.*
# systemctl daemon-reload
# systemctl enable aidecheck.service
# systemctl --now enable aidecheck.timer
```

## 1.5.1 Ensure bootloader password is set (Automated)

Level: L1

create an encrypted password with grub2-mkpasswd-pbkdf2:

```text
# grub2-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
Your PBKDF2 is <encrypted-password>
```

Add the following into /etc/grub.d/40_custom

```text
set superusers="<username>"
password_pbkdf2 <username> <encrypted-password>
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.5.2 Ensure permissions on bootloader config are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on your grub
configuration:

```text
# chown root:root /boot/grub2/grub.cfg
# chmod og-rwx /boot/grub2/grub.cfg
```

## 1.5.3 Ensure authentication required for single user mode (Automated)

Level: L1

Edit /usr/lib/systemd/system/rescue.service and add/modify the following line:

```text
ExecStart=-/bin/sh -c "/usr/sbin/sulogin; echo 'Starting default target'; /usr/bin/systemctl --job-mode=fail --no-block default"
```

Edit /usr/lib/systemd/system/emergency.service and add/modify the following line:

```text
ExecStart=-/bin/sh -c "/usr/sbin/sulogin; echo 'Starting default target'; /usr/bin/systemctl --job-mode=fail --no-block default"
```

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

## 1.6.2 Ensure XD/NX support is enabled (Automated)

Level: L1

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
You may need to enable NX or XD support in your bios.

## 1.6.3 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:
Example:

```text
echo "
kernel.randomize_va_space = 2
" >> /etc/sysctl.d/50-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.6.4 Ensure prelink is disabled (Automated)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Run the following command to uninstall prelink:

```text
# zypper remove prelink
```

## 1.7.1.1 Ensure AppArmor is installed (Automated)

Level: L1

Run the following command to install AppArmor:

```text
# zypper install -t pattern apparmor
```

## 1.7.1.2 Ensure AppArmor is enabled in the bootloader configuration (Automated)

Level: L1

Edit /etc/default/grub and add the apparmor=1 and security=apparmor parameters to
the GRUB_CMDLINE_LINUX= line

```text
GRUB_CMDLINE_LINUX="apparmor=1 security=apparmor"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.7.1.3 Ensure all AppArmor Profiles are in enforce or complain mode (Automated)

Level: L1

Run one of the following commands to set all profiles to either enforce OR complain mode
• Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

• Run the following command to set all profiles to complain mode:

```text
# aa-complain /etc/apparmor.d/*
```

Run the following command to list unconfined processes:

```text
# aa-unconfined
```

Any unconfined processes may need to have a profile created or activated for them and
then be restarted.

## 1.7.1.4 Ensure all AppArmor Profiles are enforcing (Automated)

Level: L2

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

Run the following command to list unconfined processes:

```text
# aa-unconfined
```

Any unconfined processes may need to have a profile created or activated for them and
then be restarted.

## 1.8.1.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy, remove
any instances of \m , \r , \s , \v or references to the OS platform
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

Run the following commands to set permissions on /etc/issue:

```text
# chown root:root /etc/issue
# chmod u-x,go-wx /etc/issue
```

## 1.8.1.6 Ensure permissions on /etc/issue.net are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue.net:

```text
# chown root:root /etc/issue.net
# chmod u-x,go-wx /etc/issue.net
```

## 1.9 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Use your package manager to update all packages on the system according to site policy.
The following command will install all available updates:

```text
# zypper update
```

## 1.10 Ensure GDM is removed or login is configured (Automated)

Level: L1

Run the following command to remove GDM

```text
# zypper remove gdm
```

OR
If GDM is required:
Edit or create the gdm profile which contains the following lines: (This is typically
/etc/dconf/profile/gdm)

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Run the following Run to display a login banner:
Note: the directory /etc/dconf/db/gdm.d/ may need to be created
Edit or create a gdm keyfile for machine-wide settings: (This is typically
/etc/dconf/db/gdm.d/01-banner-message)

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='<banner message>'
```

Example Banner Text: 'Authorized uses only. All activity may be monitored and reported.'
Run the following to disable the user list:
Edit or create a gdm keyfile for machine-wide settings in the directory
/etc/dconf/db/gdm.d/ and add the following: (This is typically /etc/dconf/db/gdm.d/00-
login-screen)

```text
[org/gnome/login-screen]
# Do not show the user list
disable-user-list=true
```

Run the following command to update the system databases:

```text
# dconf update
```

## 2.1.1 Ensure xinetd is not installed (Automated)

Level: L1

Run the following command to remove xinetd:

```text
# zypper remove xinetd
```

## 2.2.1.1 Ensure time synchronization is in use (Automated)

Level: L1

On systems where host based time synchronization is not available, install ntp or chrony
OR enable systemd-timesyncd:
Run the following command to install ntp:

```text
# zypper install ntp
```

OR
Run the following command to install chrony:

```text
# zypper install chrony
```

OR
Run the following command to enable systemd-timesyncd

```text
# systemctl enable systemd-timesyncd
```

Note: On systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.

## 2.2.1.2 Ensure systemd-timesyncd is configured (Manual)

Level: L1

Edit the file /etc/systemd/timesyncd.conf and add/modify the following lines:

```text
NTP=0.suse.pool.ntp.org 1.suse.pool.ntp.org #Servers listed should be In Accordance With Local Policy
FallbackNTP=2.suse.pool.ntp.org 3.suse.pool.ntp.org #Servers listed should be In Accordance With Local Policy
RootDistanceMax=1 #should be In Accordance With Local Policy
```

Run the following commands to enable and start systemd-timesyncd:

```text
# systemctl --now enable systemd-timesyncd.service
# timedatectl set-ntp true
```

## 2.2.1.3 Ensure chrony is configured (Automated)

Level: L1

Add or edit server or pool lines to /etc/chrony.conf as appropriate:

```text
server <remote-server>
```

Add or edit the OPTIONS in /etc/sysconfig/chronyd to include '-u chrony':

```text
OPTIONS="-u chrony"
```

## 2.2.1.4 Ensure ntp is configured (Automated)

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

## 2.2.2 Ensure X11 Server components are not installed (Automated)

Level: L1

Run the following command to remove the X Windows Server packages:

```text
# zypper remove xorg-x11-server*
```

## 2.2.3 Ensure Avahi Server is not installed (Automated)

Level: L1 Server , L2 Workstation

Run the following commands to stop, mask and remove avahi-autoipd and avahi:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# zypper remove avahi-autoipd avahi
```

## 2.2.4 Ensure CUPS is not installed (Automated)

Level: L1

Run the following command to remove cups:

```text
# zypper remove cups
```

## 2.2.5 Ensure DHCP Server is not installed (Automated)

Level: L1

Run the following command to remove dhcp:

```text
# zypper remove dhcp
```

## 2.2.6 Ensure LDAP server is not installed (Automated)

Level: L1

Run the following command to remove openldap-servers:

```text
# zypper remove openldap2
```

## 2.2.7 Ensure nfs-utils is not installed or the nfs-server service is masked (Automated)

Level: L1

Run the following commands to remove nfs-utils and nfs-kernel-server:

```text
# zypper remove nfs-utils
# zypper remove nfs-kernel-server
```

OR
If the nfs-utils or nfs-kernel-server packages are required as a dependency
Run the following command to stop and mask the nfs-server service:

```text
# systemctl --now mask nfs-server
```

## 2.2.8 Ensure rpcbind is not installed or the rpcbind services are masked (Automated)

Level: L1

Run the following command to remove nfs-utils:

```text
# zypper remove rpcbind
```

OR
If the rpcbind package is required as a dependency
Run the following commands to stop and mask the rpcbind and rpcbind.socket services:

```text
# systemctl --now mask rpcbind
# systemctl --now mask rpcbind.socket
```

## 2.2.9 Ensure DNS Server is not installed (Automated)

Level: L1

Run the following command to remove bind:

```text
# zypper remove bind
```

## 2.2.10 Ensure FTP Server is not installed (Automated)

Level: L1

Run the following command to remove vsftpd:

```text
# zypper remove vsftpd
```

## 2.2.11 Ensure HTTP server is not installed (Automated)

Level: L1

Run the following command to remove apache2:

```text
# zypper remove apache2
```

## 2.2.12 Ensure IMAP and POP3 server is not installed (Automated)

Level: L1

Run the following command to remove dovecot:

```text
# zypper remove dovecot
```

## 2.2.13 Ensure Samba is not installed (Automated)

Level: L1

Run the following command to remove samba:

```text
# zypper remove samba
```

## 2.2.14 Ensure HTTP Proxy Server is not installed (Automated)

Level: L1

Run the following command to remove the squid package:

```text
# zypper remove squid
```

## 2.2.15 Ensure net-snmp is not installed (Automated)

Level: L1

Run the following command to remove net-snmpd:

```text
# zypper remove net-snmp
```

## 2.2.16 Ensure mail transfer agent is configured for local-only mode (Automated)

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

## 2.2.17 Ensure rsync is not installed or the rsyncd service is masked (Automated)

Level: L1

Run the following command to remove the rsync package:

```text
# zypper remove rsync
```

OR
Run the following command to mask the rsyncd service:

```text
# systemctl --now mask rsyncd
```

## 2.2.18 Ensure NIS server is not installed (Automated)

Level: L1

Run the following command to remove ypserv:

```text
# zypper remove ypserv
```

## 2.2.19 Ensure telnet-server is not installed (Automated)

Level: L1

Run the following command to remove the telnet-server package:

```text
# zypper remove telnet-server
```

## 2.3.1 Ensure NIS Client is not installed (Automated)

Level: L1

Run the following command to remove the ypbind package:

```text
# zypper remove ypbind
```

## 2.3.2 Ensure rsh client is not installed (Automated)

Level: L1

Run the following command to remove the rsh package:

```text
# zypper remove rsh
```

## 2.3.3 Ensure talk client is not installed (Automated)

Level: L1

Run the following command to remove the talk package:

```text
# zypper remove talk
```

## 2.3.4 Ensure telnet client is not installed (Automated)

Level: L1

Run the following command to remove the telnet package:

```text
# zypper remove telnet
```

## 2.3.5 Ensure LDAP client is not installed (Automated)

Level: L1

Run the following command to remove the openldap-clients package:

```text
# zypper remove openldap2-clients
```

## 2.4 Ensure nonessential services are removed or masked (Manual)

Level: L1

Run the following command to remove the package containing the service:

```text
# zypper remove <package_name>
```

Or If required packages have a dependency:
Run the following command to stop and mask the service:

```text
# systemctl --now mask <service_name>
```

## 3.1.1 Disable IPv6 (Automated)

Level: L2

Use one of the two following methods to disable IPv6 on the system:
To disable IPv6 through the GRUB2 config:
Edit /etc/default/grub and add ipv6.disable=1 to the GRUB_CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig –o /boot/grub2/grub.cfg
```

OR
To disable IPv6 through sysctl settings:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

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
net.ipv4.conf.all.accept_redirects = 0
net.ipv4.conf.default.accept_redirects = 0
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
net.ipv6.conf.all.accept_redirects = 0
net.ipv6.conf.default.accept_redirects = 0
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
net.ipv4.conf.all.secure_redirects = 0
net.ipv4.conf.default.secure_redirects = 0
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

## 3.4.1 Ensure DCCP is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/dccp.conf
and add the following line:

```text
install dccp /bin/true
```

## 3.4.2 Ensure SCTP is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/sctp.conf
and add the following line:

```text
install sctp /bin/true
```

## 3.5.1.1 Ensure iptables package is installed (Automated)

Level: L1

Run the following command to install iptables

```text
# zypper install iptables
```

## 3.5.2.1 Ensure loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.5.2.2 Ensure outbound and established connections are configured (Manual)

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

## 3.5.2.3 Ensure firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.5.2.4 Ensure default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.5.3.1 Ensure IPv6 loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.5.3.2 Ensure IPv6 outbound and established connections are configured (Manual)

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

## 3.5.3.3 Ensure IPv6 firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.5.3.4 Ensure IPv6 default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 4.1.1.1 Ensure auditd is installed (Automated)

Level: L2

Run the following command to Install auditd

```text
# zypper install audit
```

## 4.1.1.2 Ensure auditd service is enabled and running (Automated)

Level: L2

Run the following command to enable and start auditd:

```text
# systemctl --now enable auditd
```

## 4.1.1.3 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Edit /etc/default/grub and add audit=1 to GRUB_CMDLINE_LINUX:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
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

Edit /etc/default/grub and add audit_backlog_limit=\<BACKLOG SIZE\> to
GRUB_CMDLINE_LINUX:
Example:

```text
GRUB_CMDLINE_LINUX="audit_backlog_limit=8192"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 4.1.3 Ensure events that modify date and time information are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/time_change.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/time_change.rules
and add the following lines:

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
Example: vi /etc/audit/rules.d/identity.rules
and add the following lines:

```text
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
```

## 4.1.5 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

If /etc/issue is not a symlink to /run/issue and the issue generator is not being used to
create a volatile banner file:
For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/system_locale.rules
and add the following lines:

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

Example: vi /etc/audit/rules.d/system_locale.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

If the issue generator service is enabled then /etc/issue is a symlink and /run/issue should
be monitored instead:
For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/system_locale.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /run/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/system_locale.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /run/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

## 4.1.6 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/MAC_policy.rules
and add the following lines:

```text
-w /etc/apparmor/ -p wa -k MAC-policy
-w /etc/apparmor.d/ -p wa -k MAC-policy
```

## 4.1.7 Ensure login and logout events are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/logins.rules
and add the following lines:

```text
-w /var/log/faillog -p wa -k logins
-w /var/log/lastlog -p wa -k logins
-w /var/log/tallylog -p wa -k logins
```

## 4.1.8 Ensure session initiation information is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/session.rules
and add the following lines:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k logins
-w /var/log/btmp -p wa -k logins
```

## 4.1.9 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/perm_mod.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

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

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/access.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/access.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

## 4.1.11 Ensure use of privileged commands is collected (Automated)

Level: L2

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them.
The audit parameters associated with this are as follows:
•
-F path=" $1 " - will populate each file name found through the find command and
processed by awk.
•
-F perm=x - will write an audit record if the file is executed.
•
-F auid\>=1000 - will write a record if the user executing the command is not a
privileged user.
•
-F auid!= 4294967295 - will ignore Daemon events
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
# find / -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }' >> /etc/audit/rules.d/privileged.rules
```

## 4.1.12 Ensure successful file system mounts are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/mounts.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/mounts.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

## 4.1.13 Ensure file deletion events by users are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/deletion.rules
and add the following lines:

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/deletion.rules
and add the following lines:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

## 4.1.14 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/scope.rules
and add the following lines:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d/ -p wa -k scope
```

## 4.1.15 Ensure system administrator actions (sudolog) are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules and add the
following line:

```text
-w <Path to sudo logfile> -p wa -k actions
```

Example: vi /etc/audit/rules.d/actions.rules
and add the following line:

```text
-w /var/log/sudo.log -p wa -k actions
```

## 4.1.16 Ensure kernel module loading and unloading is collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/modules.rules
and add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/modules.rules
and add the following lines:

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
# zypper install rsyslog
```

## 4.2.1.2 Ensure rsyslog Service is enabled and running (Automated)

Level: L1

Run the following command to enable and start rsyslog:

```text
# systemctl --now enable rsyslog
```

## 4.2.1.3 Ensure rsyslog default file permissions configured (Automated)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and set $FileCreateMode to
0640 or more restrictive:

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
# find /var/log/ -type f -perm /g+wx,o+rwx -exec chmod g-wx,o-rwx "{}" +
```

Note: The configuration for your logging software or services may need to also be modified for
any logs that had incorrect permissions, otherwise, the permissions may be reverted to the
incorrect permissions

## 4.2.4 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated according
to site policy.

## 5.1.1 Ensure cron daemon is enabled and running (Automated)

Level: L1

Run the following command to enable and start cron:

```text
# systemctl --now enable cron
```

## 5.1.2 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod u-x,og-rwx /etc/crontab
```

OR
Run the following command to remove cron:

```text
# zypper remove cronie
```

## 5.1.3 Ensure permissions on /etc/cron.hourly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.hourly/
directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

OR
Run the following command to remove cron

```text
# zypper remove cronie
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.daily
directory:

```text
# chown root:root /etc/cron.daily
# chmod og-rwx /etc/cron.daily
```

OR
Run the following command to remove cron:

```text
# zypper remove cronie
```

## 5.1.5 Ensure permissions on /etc/cron.weekly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.weekly/
directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

OR
Run the following command to remove cron:

```text
# zypper remove cronie
```

## 5.1.6 Ensure permissions on /etc/cron.monthly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.monthly
directory:

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

OR
Run the following command to remove cron:

```text
# zypper remove cronie
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.d directory:

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

OR
Run the following command to remove cron:

```text
# zypper remove cronie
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

OR
Run the following command to remove cron

```text
# zypper remove cronie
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

OR
Run the following command to remove at:

```text
# zypper remove at
```

## 5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod og-rwx /etc/ssh/sshd_config
```

## 5.2.2 Ensure permissions on SSH private host key files are configured (Automated)

Level: L1

Run the following commands to set permissions, ownership, and group on the private SSH
host key files:

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod u-x,g-wx,o-rwx {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:ssh_keys {} \;
```

## 5.2.3 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1

Run the following commands to set permissions and ownership on the SSH host public key
files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod u-x,go-wx {} \;
#find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
```

## 5.2.4 Ensure SSH access is limited (Automated)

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

## 5.2.13 Ensure only strong Ciphers are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the Ciphers line to contain a comma
separated list of the site approved ciphers
Example:

```text
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
```

## 5.2.14 Ensure only strong MAC algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved MACs
Example:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

## 5.2.15 Ensure only strong Key Exchange algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of the site approved key exchange algorithms
Example

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group14-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256
```

## 5.2.16 Ensure SSH Idle Timeout Interval is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy. This
should include ClientAliveInterval between 1 and 300 and ClientAliveCountMax of 3 or
less:

```text
ClientAliveInterval 300
ClientAliveCountMax 3
```

## 5.2.17 Ensure SSH LoginGraceTime is set to one minute or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

## 5.2.18 Ensure SSH warning banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

## 5.2.19 Ensure SSH PAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
UsePAM yes
```

## 5.2.20 Ensure SSH AllowTcpForwarding is disabled (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
AllowTcpForwarding no
```

## 5.2.21 Ensure SSH MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
maxstartups 10:30:60
```

## 5.2.22 Ensure SSH MaxSessions is limited (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxSessions 10
```

## 5.3.1 Ensure password creation requirements are configured (Automated)

Level: L1

Run the following command:

```text
# pam-config -a --cracklib-minlen=14 --cracklib-retry=3 --cracklib-lcredit=-1 --cracklib-ucredit=-1 --cracklib-dcredit=-1 --cracklib-ocredit=-1 --cracklib
```

OR
Edit the /etc/pam.d/common-password file to include the appropriate options for
pam_cracklib.so and to conform to site policy:

```text
password requisite pam_cracklib.so retry=3 minlen=14 dcredit=-1 ucredit=-1 ocredit=-1 lcredit=-1
```

## 5.3.2 Ensure lockout for failed password attempts is configured (Automated)

Level: L1

Modify the deny= and unlock_time= parameters to conform to local site policy, Not to be
greater than deny=5:
Edit the file /etc/pam.d/login and add the following line:

```text
auth        required      pam_tally2.so deny=5 onerr=fail unlock_time=900
```

Note: The ordering on the lines is important. The additional line needs to below the line auth
required pam_env.so and above all password validation lines.
Example:

```text
auth        required      pam_env.so
auth        required      pam_tally2.so deny=5 onerr=fail unlock_time=900 auth        sufficient    pam_unix.so nullok try_first_pass
auth        required      pam_deny.so
```

Edit the /etc/pam.d/common-account file and add the following pam_tally2.so line:

```text
account     required      pam_tally2.so
```

## 5.3.3 Ensure password reuse is limited (Automated)

Level: L1

Run the following command:

```text
# pam-config -a --pwhistory --pwhistory-remember=5
```

OR
Edit the file /etc/pam.d/common-password to include the remember= option and conform to
site policy as shown:

```text
password    required      pam_pwhistory.so remember=5
```

## 5.4.1.1 Ensure password hashing algorithm is SHA-512 (Automated)

Level: L1

Edit the /etc/login.defs file and modify ENCRYPT_METHOD to SHA512:

```text
ENCRYPT_METHOD sha512
```

Notes:
•
Any system accounts that need to be expired should be carefully done separately by the
system administrator to prevent any potential problems
•
If it is determined that the password algorithm being used is not SHA-512, once it is
changed, it is recommended that all user ID's be immediately expired and forced to
change their passwords on next login, In accordance with local site policies
•
To accomplish this, the following command can be used

```text
# awk -F: '( $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $1 != "nfsnobody" ) { print $1 }' /etc/passwd | xargs -n 1 chage -d 0
```

## 5.4.1.2 Ensure password expiration is 365 days or less (Automated)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 365
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 365 <user>
```

## 5.4.1.3 Ensure minimum days between password changes is configured (Automated)

Level: L1

Set the PASS_MIN_DAYS parameter to 1 in /etc/login.defs :

```text
PASS_MIN_DAYS 1
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 1 <user>
```

## 5.4.1.4 Ensure password expiration warning days is 7 or more (Automated)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs :

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

## 5.4.1.5 Ensure inactive password lock is 30 days or less (Automated)

Level: L1

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

## 5.4.1.6 Ensure all users last password change date is in the past (Automated)

Level: L1

Investigate any users with a password change date in the future and correct them. Locking
the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.4.2 Ensure system accounts are secured (Automated)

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
# awk -F: '($1!="root" && $1!="sync" && $1!="shutdown" && $1!="halt" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $7!="'"$(which nologin)"'" && $7!="/bin/false" && $7!="/usr/bin/false") {print $1}' /etc/passwd | while read -r user; do usermod -s "$(which nologin)" "$user"; done
```

The following command will automatically lock not root system accounts:

```text
# awk -F: '($1!="root" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"') {print $1}' /etc/passwd | xargs -I '{}' passwd -S '{}' | awk '($2!="L" && $2!="LK") {print $1}' | while read -r user; do usermod -L "$user"; done
```

## 5.4.3 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 5.4.4 Ensure default user shell timeout is configured (Automated)

Level: L1

Review /etc/bash.bashrc, /etc/profile, and all files ending in *.sh in the
/etc/profile.d/ directory and remove or edit all TMOUT=_n_ entries to follow local site
policy. TMOUT should not exceed 900 or be equal to 0.
Configure TMOUT in a file ending in .sh in the /etc/profile.d/ directory.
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

## 5.4.5 Ensure default user umask is configured (Automated)

Level: L1

Configure umask in one of the following locations:
• /etc/login.defs - Recommended
• A file ending in .sh in the /etc/profile.d/ directory
• /etc/default/login
• /etc/profile.local
• /etc/profile - This is not recommended, may be updated/overwritten by YaST2
Online Update
Example:
edit /etc/login.defs and add or modify the UMASK line.

```text
UMASK 027
```

Review files ending in .sh in the /etc/profile.d/ directory, and the files;
/etc/bash.bashrc, /etc/profile, and /etc/profile.local. Remove or edit all umask
entries to follow local site policy. Any remaining entries should be: umask 027, umask
u=rwx,g=rx,o= or more restrictive.

## 5.5 Ensure root login is restricted to system console (Manual)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.6 Ensure access to the su command is restricted (Automated)

Level: L1

Create an empty group that will be specified for use of the su command. The group should
be named according to site policy.
Example

```text
# groupadd sugroup
```

Add the following line to the /etc/pam.d/su file, specifying the empty group:

```text
auth required pam_wheel.so use_uid group=sugroup
```

## 6.1.1 Audit system file permissions (Manual)

Level: L2

Investigate the results to ensure any discrepancies found are understood and support
proper secure operation of the system.

## 6.1.2 Ensure permissions on /etc/passwd are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/passwd:

```text
# chown root:root /etc/passwd
# chmod u-x,g-wx,o-wx /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/shadow are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/shadow:

```text
# chown root:root /etc/shadow
# chmod u-x,g-wx,o-rwx /etc/shadow
```

## 6.1.4 Ensure permissions on /etc/group are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/group :

```text
# chown root:root /etc/group
# chmod u-x,g-wx,o-wx /etc/group
```

## 6.1.5 Ensure permissions on /etc/passwd- are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/passwd- :

```text
# chown root:root /etc/passwd-
# chmod u-x,go-wx /etc/passwd-
```

## 6.1.6 Ensure permissions on /etc/shadow- are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/shadow-:

```text
# chown root:shadow /etc/shadow-
# chmod u-x,g-wx,o-rwx /etc/shadow-
```

## 6.1.7 Ensure permissions on /etc/group- are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/group-:

```text
# chown root:root /etc/group-
# chmod u-x,go-wx /etc/group-
```

## 6.1.8 Ensure no world writable files exist (Automated)

Level: L1

Removing write access for the "other" category ( chmod o-w \<filename\> ) is advisable, but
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

## 6.2.3 Ensure root is the only UID 0 account (Automated)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.4 Ensure root PATH Integrity (Automated)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.5 Ensure all users' home directories exist (Automated)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory. Users without an assigned home directory should be removed or
assigned a home directory as appropriate.

## 6.2.6 Ensure users' home directories permissions are 750 or more restrictive (Automated)

Level: L1

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.

## 6.2.7 Ensure users own their home directories (Automated)

Level: L1

Change the ownership of any home directories that are not owned by the defined user to
the correct user.

## 6.2.8 Ensure users' dot files are not group or world writable (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.

## 6.2.9 Ensure no users have .forward files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.

## 6.2.10 Ensure no users have .netrc files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc files and determine the action to be taken in
accordance with site policy.

## 6.2.11 Ensure users' .netrc Files are not group or world accessible (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc file permissions and determine the action to be
taken in accordance with site policy.

## 6.2.12 Ensure no users have .rhosts files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .rhosts files and determine the action to be taken in
accordance with site policy.

## 6.2.13 Ensure all groups in /etc/passwd exist in /etc/group (Automated)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.14 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned by
the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.15 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files owned by
the shared GID to determine which group they are supposed to belong to.

## 6.2.16 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.17 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have unique
GIDs.

## 6.2.18 Ensure shadow group is empty (Automated)

Level: L1

Remove all users from the shadow group, and change the primary group of any users with
shadow as their primary group.
