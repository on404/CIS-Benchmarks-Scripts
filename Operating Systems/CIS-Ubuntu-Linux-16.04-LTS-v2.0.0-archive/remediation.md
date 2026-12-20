# Remediation steps - CIS Ubuntu Linux 16.04 LTS Benchmark v2.0.0 (archived)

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

## 1.1.1.2 Ensure mounting of freevxfs filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/freevxfs.conf
and add the following line:

```text
install freevxfs /bin/true
```

Run the following command to unload the freevxfs module:

```text
rmmod freevxfs
```

## 1.1.1.3 Ensure mounting of jffs2 filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/jffs2.conf
and add the following line:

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
Example: vi /etc/modprobe.d/hfs.conf
and add the following line:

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
Example: vi /etc/modprobe.d/hfsplus.conf
and add the following line:

```text
install hfsplus /bin/true
```

Run the following command to unload the hfsplus module:

```text
# rmmod hfsplus
```

## 1.1.1.6 Ensure mounting of udf filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/udf.conf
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
Example:

```text
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

OR Run the following commands to enable systemd /tmp mounting:
Run the following command to create the tmp.mount file is the correct location:

```text
# cp -v /usr/share/systemd/tmp.mount /etc/systemd/system/
```

Edit /etc/systemd/system/tmp.mount to configure the /tmp mount:

```text
[Mount]
What=tmpfs
Where=/tmp
Type=tmpfs
Options=mode=1777,strictatime,nosuid,nodev,noexec
```

Run the following command to reload the systemd daemon with the unpdated tmp.mount
unit file:

```text
# systemctl daemon-reload
```

Run the following command to enable and start tmp.mount

```text
# systemctl --now enable tmp.mount
```

## 1.1.3 Ensure nodev option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file OR the /etc/systemd/system/local-
fs.target.wants/tmp.mount file:
If /etc/fstab is used to mount /tmp:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp:

```text
# mount -o remount,nodev /tmp
```

OR If systemd is used to mount /tmp:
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

## 1.1.4 Ensure nosuid option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

OR Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nosuid to the
/tmp mount options:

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

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

OR Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add noexec to the
/tmp mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to remount /tmp :

```text
# mount -o remount,noexec /tmp
```

## 1.1.6 Ensure /dev/shm is configured (Automated)

Level: L1

Edit /etc/fstab and add or edit the following line:

```text
tmpfs      /dev/shm    tmpfs   defaults,noexec,nodev,nosuid,seclabel   0 0
```

Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.7 Ensure nodev option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm :

```text
# mount -o remount,nosuid,nodev,noexec /dev/shm
```

## 1.1.8 Ensure nosuid option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,nosuid,nodev,noexec /dev/shm
```

## 1.1.9 Ensure noexec option set on /dev/shm partition (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,nosuid,nodev,noexec /dev/shm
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

## 1.1.12 Ensure /var/tmp partition includes the nodev option (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nosuid,nodev,noexec /var/tmp
```

## 1.1.13 Ensure /var/tmp partition includes the nosuid option (Automated)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nosuid,nodev,noexec /var/tmp
```

## 1.1.14 Ensure /var/tmp partition includes the noexec option (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nosuid,nodev,noexec /var/tmp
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

## 1.1.18 Ensure /home partition includes the nodev option (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /home
partition. See the fstab(5) manual page for more information.

```text
# mount -o remount,nodev /home
```

## 1.1.19 Ensure nodev option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.20 Ensure nosuid option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.21 Ensure noexec option set on removable media partitions (Manual)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of all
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

Run one of the following commands:
Run the following command to disable autofs :

```text
# systemctl --now disable autofs
```

OR
Run the following command to remove autofs

```text
# apt purge autofs
```

## 1.1.24 Disable USB Storage (Automated)

Level: L1 Server , L2 Workstation

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/usb_storage.conf
and add the following line:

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

## 1.2.2 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.3.1 Ensure AIDE is installed (Automated)

Level: L1

Install AIDE using the appropriate package manager or manual installation:

```text
# apt install aide aide-common
```

Configure AIDE as appropriate for your environment. Consult the AIDE documentation for
options.
Run the following commands to initialize AIDE:

```text
# aideinit
# mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

## 1.3.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

If cron will be used to schedule and run aide check:
Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/bin/aide.wrapper --config /etc/aide/aide.conf --check
```

OR If aidecheck.service and aidecheck.timer will be used to schedule and run aide check:
Create or edit the file /etc/systemd/system/aidecheck.service and add the following
lines:

```text
[Unit]
Description=Aide Check
[Service]
Type=simple
ExecStart=/usr/bin/aide.wrapper --config /etc/aide/aide.conf --check [Install]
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

## 1.4.1 Ensure permissions on bootloader config are not overridden (Automated)

Level: L1

Run the following command to update chmod 444 to chmod 400 in /usr/sbin/grub-
mkconfig:

```text
# sed -ri 's/chmod\s+[0-7][0-7][0-7]\s+\$\{grub_cfg\}\.new/chmod 400 ${grub_cfg}.new/' /usr/sbin/grub-mkconfig
```

Run the following command to remove check on password not being set to before running
chmod command:

```text
# sed -ri 's/ && ! grep "\^password" \$\{grub_cfg\}.new >\/dev\/null//' /usr/sbin/grub-mkconfig
```

## 1.4.2 Ensure bootloader password is set (Automated)

Level: L1

Create an encrypted password with grub-mkpasswd-pbkdf2:

```text
# grub-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
PBKDF2 hash of your password is <encrypted-password>
```

Add the following into a custom /etc/grub.d configuration file:

```text
cat <<EOF
set superusers="<username>"
password_pbkdf2 <username> <encrypted-password>
EOF
```

The superuser/user information and password should not be contained in the
/etc/grub.d/00_header file as this file could be overwritten in a package update.
If there is a requirement to be able to boot/reboot without entering the password, edit
/etc/grub.d/10_linux and add --unrestricted to the line CLASS=
Example:

```text
CLASS="--class gnu-linux --class gnu --class os --unrestricted"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

## 1.4.3 Ensure permissions on bootloader config are configured (Automated)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub/grub.cfg
# chmod u-wx,go-rwx /boot/grub/grub.cfg
```

## 1.4.4 Ensure authentication required for single user mode (Automated)

Level: L1

Run the following command and follow the prompts to set a password for the root user:

```text
# passwd root
```

## 1.5.1 Ensure XD/NX support is enabled (Manual)

Level: L1

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
You may need to enable NX or XD support in your bios.

## 1.5.2 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file ending in
.conf:

```text
kernel.randomize_va_space = 2
```

Run the following script to comment out entries that override the default setting of
kernel.randomize_va_space:

```text
#!/usr/bin/bash
for file in /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /usr/local/lib/sysctl.d/*.conf /run/sysctl.d/*.conf; do
   if [ -f "$file" ]; then
      grep -Esq "^\s*kernel\.randomize_va_space\s*=\s*([0-1]|[3-9]|[1-9][0-9]+)" "$file" && sed -ri 's/^\s*kernel\.randomize_va_space\s*=\s*([0-1]|[3-9]|[1-9][0-9]+)/# &/gi' "$file"
   fi
done
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.5.3 Ensure prelink is disabled (Automated)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Uninstall prelink using the appropriate package manager or manual installation:

```text
# apt purge prelink
```

## 1.5.4 Ensure core dumps are restricted (Automated)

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

IF systemd-coredump is installed:
edit /etc/systemd/coredump.conf and add/modify the following lines:

```text
Storage=none
ProcessSizeMax=0
```

Run the command:

```text
systemctl daemon-reload
```

## 1.6.1.1 Ensure AppArmor is installed (Automated)

Level: L1

Install AppArmor.

```text
# apt install apparmor
```

## 1.6.1.2 Ensure AppArmor is enabled in the bootloader configuration (Automated)

Level: L1

Edit /etc/default/grub and add the apparmor=1 and security=apparmor parameters to
the GRUB_CMDLINE_LINUX= line

```text
GRUB_CMDLINE_LINUX="apparmor=1 security=apparmor"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

## 1.6.1.3 Ensure all AppArmor Profiles are in enforce or complain mode (Automated)

Level: L1

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

OR
Run the following command to set all profiles to complain mode:

```text
# aa-complain /etc/apparmor.d/*
```

Note: Any unconfined processes may need to have a profile created or activated for them and
then be restarted

## 1.6.1.4 Ensure all AppArmor Profiles are enforcing (Automated)

Level: L2

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

Note: Any unconfined processes may need to have a profile created or activated for them and
then be restarted

## 1.7.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy, remove
any instances of \m , \r , \s , \v or references to the OS platform
OR if the motd is not used, this file can be removed.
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

OR run the following command to remove the /etc/motd file:

```text
# rm /etc/motd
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

Run the following command to uninstall gdm3:

```text
# apt purge gdm3
```

## 1.8.2 Ensure GDM login banner is configured (Automated)

Level: L1

Edit or create the file /etc/gdm3/greeter.dconf-defaults and add the following:

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='<banner message>'
disable-user-list=true
```

Example banner message: 'Authorized uses only. All activity may be monitored and
reported.'
Run the following command to re-load GDM on the next login or reboot:

```text
# dpkg-reconfigure gdm3
```

## 1.8.3 Ensure disable-user-list is enabled (Automated)

Level: L1

Edit or create the file /etc/gdm3/greeter.dconf-defaults and edit or add the following:

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='<banner message>'
disable-user-list=true
```

Run the following command to re-load GDM on the next login or reboot:

```text
# dpkg-reconfigure gdm3
```

## 1.8.4 Ensure XDCMP is not enabled (Automated)

Level: L1

Edit the file /etc/gdm3/custom.conf and remove the line:

```text
Enable=true
```

## 1.9 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Run the following command to update all packages following local site policy guidance on
applying updates and patches:

```text
# apt upgrade
```

OR

```text
# apt dist-upgrade
```

## 2.1.1.1 Ensure time synchronization is in use (Automated)

Level: L1

On systems where host based time synchronization is not available, configure systemd-
timesyncd. If "full featured" and/or encrypted time synchronization is required, install
chrony or NTP.
To install chrony:

```text
# apt install chrony
```

To install ntp:

```text
# apt install ntp
```

On virtual systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization

## 2.1.1.2 Ensure systemd-timesyncd is configured (Manual)

Level: L1

• Remove additional time synchronization methods:
Run the following commands to remove ntp and chrony:

```text
# apt purge ntp
# apt purge chrony
```

• Configure systemd-timesyncd:
Run the following command to enable systemd-timesyncd

```text
# systemctl enable systemd-timesyncd.service
```

Edit the file /etc/systemd/timesyncd.conf and add/modify the following lines:

```text
NTP=0.debian.pool.ntp.org 1.debian.pool.ntp.org #Servers listed should be In Accordence With Local Policy
FallbackNTP=2.debian.pool.ntp.org 3.debian.pool.ntp.org #Servers listed should be In Accordence With Local Policy
RootDistanceMax=1 #should be In Accordence With Local Policy
```

Run the following commands to start systemd-timesyncd.service

```text
# systemctl start systemd-timesyncd.service
# timedatectl set-ntp true
```

## 2.1.1.3 Ensure chrony is configured (Automated)

Level: L1

Remove and/or disable additional time synchronization methods:
Run the following command to remove ntp:

```text
# apt purge ntp
```

Run the following command to stop and mask systemd-timesyncd:

```text
# systemctl --now mask systemd-timesyncd
```

Configure chrony:
Add or edit server or pool lines to /etc/chrony/chrony.conf as appropriate:

```text
server <remote-server>
```

Add or edit the user line to /etc/chrony/chrony.conf:

```text
user _chrony
```

## 2.1.1.4 Ensure ntp is configured (Automated)

Level: L1

• Remove and/or disable additional time synchronization methods:
Run the following command to remove chrony:

```text
apt purge chrony
```

Run the following command to stop and mask systemd-timesyncd:

```text
# systemctl --now mask systemd-timesyncd
```

• Configure ntp:
Add or edit restrict lines in /etc/ntp.conf to match the following:

```text
restrict -4 default kod nomodify notrap nopeer noquery
restrict -6 default kod nomodify notrap nopeer noquery
```

Add or edit server or pool lines to /etc/ntp.conf as appropriate:

```text
server <remote-server>
```

Configure ntp to run as the ntp user by adding or editing the /etc/init.d/ntp file:

```text
RUNASUSER=ntp
```

## 2.1.2 Ensure X Window System is not installed (Automated)

Level: L1

Remove the X Windows System packages:

```text
apt purge xserver-xorg*
```

## 2.1.3 Ensure Avahi Server is not installed (Automated)

Level: L1

Run the following commands to remove avahi-daemon:

```text
# systemctl stop avahi-daaemon.service
# systemctl stop avahi-daemon.socket
# apt purge avahi-daemon
```

## 2.1.4 Ensure CUPS is not installed (Automated)

Level: L1 Server , L2 Workstation

Run one of the following commands to remove cups :

```text
# apt purge cups
```

## 2.1.5 Ensure DHCP Server is not installed (Automated)

Level: L1

Run the following command to remove isc-dhcp-server:

```text
# apt purge isc-dhcp-server
```

## 2.1.6 Ensure LDAP server is not installed (Automated)

Level: L1

Run one of the following commands to remove slapd:

```text
# apt purge slapd
```

## 2.1.7 Ensure NFS is not installed (Automated)

Level: L1

Run the following command to remove nfs:

```text
# apt purge nfs-kernel-server
```

## 2.1.8 Ensure DNS Server is not installed (Automated)

Level: L1

Run the following commands to disable DNS server:

```text
# apt purge bind9
```

## 2.1.9 Ensure FTP Server is not installed (Automated)

Level: L1

Run the following command to remove vsftpd:

```text
# apt purge vsftpd
```

## 2.1.10 Ensure HTTP server is not installed (Automated)

Level: L1

Run the following command to remove apache:

```text
# apt purge apache2
```

## 2.1.11 Ensure IMAP and POP3 server are not installed (Automated)

Level: L1

Run one of the following commands to remove dovecot-imapd and dovecot-pop3d:

```text
# apt purge dovecot-imapd dovecot-pop3d
```

## 2.1.12 Ensure Samba is not installed (Automated)

Level: L1

Run the following command to remove samba:

```text
# apt purge samba
```

## 2.1.13 Ensure HTTP Proxy Server is not installed (Automated)

Level: L1

Run the following command to remove squid:

```text
# apt purge squid
```

## 2.1.14 Ensure SNMP Server is not installed (Automated)

Level: L1

Run the following command to remove snmpd:

```text
# apt purge snmpd
```

## 2.1.15 Ensure mail transfer agent is configured for local-only mode (Automated)

Level: L1

Edit /etc/exim4/update-exim4.conf.conf and and or modify following lines
to look like the lines below:

```text
dc_eximconfig_configtype='local'
dc_local_interfaces='127.0.0.1 ; ::1'
dc_readhost=''
dc_relay_domains=''
dc_minimaldns='false'
dc_relay_nets=''
dc_smarthost=''
dc_use_split_config='false'
dc_hide_mailname=''
dc_mailname_in_oh='true'
dc_localdelivery='mail_spool'
```

Restart exim4:

```text
# systemctl restart exim4
```

## 2.1.16 Ensure rsync service is not installed (Automated)

Level: L1

Run the following command to remove rsync:

```text
# apt purge rsync
```

## 2.1.17 Ensure NIS Server is not installed (Automated)

Level: L1

Run the following command to remove nis:

```text
# apt purge nis
```

## 2.2.1 Ensure NIS Client is not installed (Automated)

Level: L1

Uninstall nis:

```text
# apt purge nis
```

## 2.2.2 Ensure rsh client is not installed (Automated)

Level: L1

Uninstall rsh:

```text
# apt purge rsh-client
```

## 2.2.3 Ensure talk client is not installed (Automated)

Level: L1

Uninstall talk:

```text
# apt purge talk
```

## 2.2.4 Ensure telnet client is not installed (Automated)

Level: L1

Uninstall telnet:

```text
# apt purge telnet
```

## 2.2.5 Ensure LDAP client is not installed (Automated)

Level: L1

Uninstall ldap-utils:

```text
# apt purge ldap-utils
```

## 2.2.6 Ensure RPC is not installed (Automated)

Level: L1

Run the following command to remove rpcbind:

```text
# apt purge rpcbind
```

## 2.3 Ensure nonessential services are removed or masked (Manual)

Level: L1

Run the following command to remove the package containing the service:

```text
# apt purge <package_name>
```

OR If required packages have a dependency:
Run the following command to stop and mask the service:

```text
# systemctl --now mask <service_name>
```

## 3.1.1 Disable IPv6 (Manual)

Level: L2

Use one of the two following methods to disable IPv6 on the system:
To disable IPv6 through the GRUB2 config:
Edit /etc/default/grub and add ipv6.disable=1 to the GRUB_CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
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

## 3.1.2 Ensure wireless interfaces are disabled (Automated)

Level: L1 Server , L2 Workstation

Run the following script to disable any wireless interfaces:

```text
#!/bin/bash
if command -v nmcli >/dev/null 2>&1 ; then
  nmcli radio all off
else
  if [ -n "$(find /sys/class/net/*/ -type d -name wireless)" ]; then
    drivers=$(for driverdir in $(find /sys/class/net/*/ -type d -name wireless | xargs -0 dirname); do basename "$(readlink -f "$driverdir"/device/driver)";done | sort -u)
    for dm in $drivers; do
      echo "install $dm /bin/true" >> /etc/modprobe.d/disable_wireless.conf
    done
  fi
fi
```

## 3.2.1 Ensure packet redirect sending is disabled (Automated)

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

## 3.2.2 Ensure IP forwarding is disabled (Automated)

Level: L1

Run the following command to restore the default parameter and set the active kernel
parameter:

```text
# grep -Els "^\s*net\.ipv4\.ip_forward\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.ip_forward\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.ip_forward=0; sysctl -w net.ipv4.route.flush=1
```

IF IPv6 is enabled:
Run the following command to restore the default parameter and set the active kernel
parameter:

```text
# grep -Els "^\s*net\.ipv6\.conf\.all\.forwarding\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv6\.conf\.all\.forwarding\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv6.conf.all.forwarding=0; sysctl -w net.ipv6.route.flush=1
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

IF IPv6 is enabled:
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

IF IPv6 is enabled:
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

## 3.4.1 Ensure DCCP is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/dccp.conf
Add the following line:

```text
install dccp /bin/true
```

## 3.4.2 Ensure SCTP is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/sctp.conf
and add the following line:

```text
install sctp /bin/true
```

## 3.4.3 Ensure RDS is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/rds.conf
and add the following line:

```text
install rds /bin/true
```

## 3.4.4 Ensure TIPC is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/tipc.conf
and add the following line:

```text
install tipc /bin/true
```

## 3.5.1.1 Ensure ufw is installed (Automated)

Level: L1

Run the following command to install Uncomplicated Firewall (UFW):

```text
apt install ufw
```

## 3.5.1.2 Ensure iptables-persistent is not installed with ufw (Automated)

Level: L1

Run the following command to remove the iptables-persistent package:

```text
# apt purge iptables-persistent
```

## 3.5.1.3 Ensure ufw service is enabled (Automated)

Level: L1

Run the following command to enable ufw:

```text
# ufw enable
```

## 3.5.1.4 Ensure ufw loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ufw allow in on lo
# ufw allow out on lo
# ufw deny in from 127.0.0.0/8
# ufw deny in from ::1
```

## 3.5.1.5 Ensure ufw outbound connections are configured (Manual)

Level: L1

Configure ufw in accordance with site policy. The following commands will implement a
policy to allow all outbound connections on all interfaces:

```text
# ufw allow out on all
```

## 3.5.1.6 Ensure ufw firewall rules exist for all open ports (Manual)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# ufw allow in <port>/<tcp or udp protocol>
```

## 3.5.1.7 Ensure ufw default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default deny policy:

```text
# ufw default deny incoming
# ufw default deny outgoing
# ufw default deny routed
```

## 3.5.2.1 Ensure nftables is installed (Automated)

Level: L1

Run the following command to install nftables:

```text
# apt install nftables
```

## 3.5.2.2 Ensure ufw is uninstalled or disabled with nftables (Automated)

Level: L1

Run one of the following commands to either remove ufw or disable ufw
Run the following command to remove ufw:

```text
# apt purge ufw
```

Run the following command to disable ufw:

```text
# ufw disable
```

## 3.5.2.3 Ensure iptables are flushed with nftables (Manual)

Level: L1

Run the following commands to flush iptables:
For iptables:

```text
# iptables -F
```

For ip6tables:

```text
# ip6tables -F
```

## 3.5.2.4 Ensure a nftables table exists (Automated)

Level: L1

Run the following command to create a table in nftables

```text
# nft create table inet <table name>
```

Example:

```text
# nft create table inet filter
```

## 3.5.2.5 Ensure nftables base chains exist (Automated)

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

## 3.5.2.6 Ensure nftables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# nft add rule inet filter input iif lo accept
# nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop
```

IF IPv6 is enabled on the system:
Run the following command to implement the IPv6 loopback rule:

```text
# nft add rule inet filter input ip6 saddr ::1 counter drop
```

## 3.5.2.7 Ensure nftables outbound and established connections are configured (Manual)

Level: L1

Configure nftables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# nft add rule inet filter input ip protocol tcp ct state established accept
# nft add rule inet filter input ip protocol udp ct state established accept
# nft add rule inet filter input ip protocol icmp ct state established accept
# nft add rule inet filter output ip protocol tcp ct state new,related,established accept
# nft add rule inet filter output ip protocol udp ct state new,related,established accept
# nft add rule inet filter output ip protocol icmp ct state new,related,established accept
```

## 3.5.2.8 Ensure nftables default deny firewall policy (Automated)

Level: L1

Run the following command for the base chains with the input, forward, and output hooks
to implement a default DROP policy:

```text
# nft chain <table family> <table name> <chain name> { policy drop \; }
```

Example:

```text
# nft chain inet filter input { policy drop \; }
# nft chain inet filter forward { policy drop \; }
# nft chain inet filter output { policy drop \; }
```

## 3.5.2.9 Ensure nftables service is enabled (Automated)

Level: L1

Run the following command to enable the nftables service:

```text
# systemctl enable nftables
```

## 3.5.2.10 Ensure nftables rules are permanent (Automated)

Level: L1

Edit the /etc/nftables.conf file and un-comment or add a line with include \<Absolute
path to nftables rules file\> for each nftables file you want included in the nftables
ruleset on boot
Example:

```text
# vi /etc/nftables.conf
```

Add the line:

```text
include "/etc/nftables.rules"
```

## 3.5.3.1.1 Ensure iptables packages are installed (Automated)

Level: L1

Run the following command to install iptables and iptables-persistent

```text
# apt install iptables iptables-persistent
```

## 3.5.3.1.2 Ensure nftables is not installed with iptables (Automated)

Level: L1

Run the following command to remove nftables:

```text
# apt purge nftables
```

## 3.5.3.1.3 Ensure ufw is uninstalled or disabled with iptables (Automated)

Level: L1

Run one of the following commands to either remove ufw or stop and mask ufw
Run the following command to remove ufw:

```text
# apt purge ufw
```

OR
Run the following commands to disable ufw:

```text
# ufw disable
```

## 3.5.3.2.1 Ensure iptables default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.5.3.2.2 Ensure iptables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.5.3.2.3 Ensure iptables outbound and established connections are configured (Manual)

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

## 3.5.3.2.4 Ensure iptables firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.5.3.3.1 Ensure ip6tables default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.5.3.3.2 Ensure ip6tables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.5.3.3.3 Ensure ip6tables outbound and established connections are configured (Manual)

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

## 3.5.3.3.4 Ensure ip6tables firewall rules exist for all open ports (Automated)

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
# apt install auditd audispd-plugins
```

## 4.1.1.2 Ensure auditd service is enabled (Automated)

Level: L2

Run the following command to enable auditd :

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
# update-grub
```

## 4.1.1.4 Ensure audit_backlog_limit is sufficient (Automated)

Level: L2

Edit /etc/default/grub and add audit_backlog_limit=\<BACKLOG SIZE\> to
GRUB_CMDLINE_LINUX:
Example:

```text
GRUB_CMDLINE_LINUX="audit_backlog_limit=8192"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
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

## 4.1.3 Ensure events that modify date and time information are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-time-change.rules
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

Example: vi /etc/audit/rules.d/50-time-change.rules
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

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules:
Example: vi /etc/audit/rules.d/50-identity.rules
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

Example: vi /etc/audit/rules.d/50-system-locale.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/network -p wa -k system-locale
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-system-locale.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/network -p wa -k system-locale
```

## 4.1.6 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/50-MAC-policy.rules
Add the following lines:

```text
-w /etc/apparmor/ -p wa -k MAC-policy
-w /etc/apparmor.d/ -p wa -k MAC-policy
```

## 4.1.7 Ensure login and logout events are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules:
Example: vi /etc/audit/rules.d/50-logins.rules
Add the following lines:

```text
-w /var/log/faillog -p wa -k logins
-w /var/log/lastlog -p wa -k logins
-w /var/log/tallylog -p wa -k logins
```

## 4.1.8 Ensure session initiation information is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules:
Example: vi /etc/audit/rules.d/50-session.rules
Add the following lines:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k logins
-w /var/log/btmp -p wa -k logins
```

## 4.1.9 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in
.rules:
Example: vi /etc/audit/rules.d/50-perm_mod.rules
Add the following lines:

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

Example: vi /etc/audit/rules.d/50-perm_mod.rules
Add the following lines:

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

Example: vi /etc/audit/rules.d/50-access.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-access.rules
Add the following lines:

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
• -F path=" $1 " - will populate each file name found through the find command and
processed by awk.
• -F perm=x - will write an audit record if the file is executed.
• -F auid\>=1000 - will write a record if the user executing the command is not a
privileged user.
• -F auid!= 4294967295 - will ignore Daemon events
All audit records should be tagged with the identifier key "privileged".
Run the following command replacing with a list of partitions where programs can be
executed from on your system:

```text
# find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }'
```

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules and add all
resulting lines to the file.
Example:

```text
# find / -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }' >> /etc/audit/rules.d/50-privileged.rules
```

## 4.1.12 Ensure successful file system mounts are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-mounts.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-mounts.rules
Add the following lines:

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

Example: vi /etc/audit/rules.d/50-delete.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-delete.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

## 4.1.14 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/50-scope.rules
Add the following lines:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d/ -p wa -k scope
```

## 4.1.15 Ensure system administrator command executions (sudo) are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in
.rules:
Example: `vi /etc/audit/rules.d/50-actions.rules
Add the following line:

```text
-a exit,always -F arch=b32 -C euid!=uid -F euid=0 -Fauid>=1000 -F auid!=4294967295 -S execve -k actions
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in
.rules:
Example: vi /etc/audit/rules.d/50-actions.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -C euid!=uid -F euid=0 -Fauid>=1000 -F auid!=4294967295 -S execve -k actions
-a always,exit -F arch=b32 -C euid!=uid -F euid=0 -Fauid>=1000 -F auid!=4294967295 -S execve -k actions
```

## 4.1.16 Ensure kernel module loading and unloading is collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-modules.rules
Add the following lines:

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

Example: vi /etc/audit/rules.d/50-modules.rules
Add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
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

Install rsyslog:

```text
# apt install rsyslog
```

## 4.2.1.2 Ensure rsyslog Service is enabled (Automated)

Level: L1

Run the following commands to enable rsyslog:

```text
# systemctl --now enable rsyslog
```

## 4.2.1.3 Ensure logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files as
appropriate for your environment:

```text
*.emerg                                  :omusrmsg:*
auth,authpriv.*                          /var/log/auth.log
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

Run the following command to reload the rsyslog configuration:

```text
# systemctl reload rsyslog
```

## 4.2.1.4 Ensure rsyslog default file permissions configured (Automated)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and set every instance of
$FileCreateMode to 0640 or more restrictive:

```text
$FileCreateMode 0640
```

## 4.2.1.5 Ensure rsyslog is configured to send logs to a remote log host (Automated)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and add one of the following
lines:
Newer syntax:

```text
<files to sent to the remote log server> action(type="omfwd" target="<FQDN or ip of loghost>" port="<port number>" protocol="tcp" action.resumeRetryCount="<number of re-tries>"
                                                queue.type="LinkedList" queue.size=<number of messages to queue>")
```

Example:

```text
*.* action(type="omfwd" target="192.168.2.100" port="514" protocol="tcp"
           action.resumeRetryCount="100"
           queue.type="LinkedList" queue.size="1000")
```

Older syntax:

```text
*.* @@<FQDN or ip of loghost>
```

Example:

```text
*.* @@192.168.2.100
```

Run the following command to reload the rsyslog configuration:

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

## 4.3 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/rsyslog to ensure logs are rotated
according to site policy.

## 4.4 Ensure logrotate assigns appropriate permissions (Automated)

Level: L1

Edit /etc/logrotate.conf and update the create line to read 0640 or more restrictive,
following local site policy
Example:

```text
create 0640 root utmp
```

## 5.1.1 Ensure cron daemon is enabled and running (Automated)

Level: L1

Run the following command to enable and start cron:

```text
# systemctl --now enable cron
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

Run the following commands to set ownership and permissions on the /etc/cron.hourly
directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.daily
directory:

```text
# chown root:root /etc/cron.daily/
# chmod og-rwx /etc/cron.daily/
```

## 5.1.5 Ensure permissions on /etc/cron.weekly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.weekly
directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

## 5.1.6 Ensure permissions on /etc/cron.monthly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.monthly
directory:

```text
# chown root:root /etc/cron.monthly/
# chmod og-rwx /etc/cron.monthly/
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.d
directory:

```text
# chown root:root /etc/cron.d/
# chmod og-rwx /etc/cron.d/
```

## 5.1.8 Ensure cron is restricted to authorized users (Automated)

Level: L1

Run the following commands to remove /etc/cron.deny:

```text
# rm /etc/cron.deny
```

Run the following command to create /etc/cron.allow

```text
# touch /etc/cron.allow
```

Run the following commands to set permissions and ownership for /etc/cron.allow:

```text
# chmod g-wx,o-rwx /etc/cron.allow
# chown root:root /etc/cron.allow
```

## 5.1.9 Ensure at is restricted to authorized users (Automated)

Level: L1

Run the following commands to remove /etc/at.deny:

```text
# rm /etc/at.deny
```

Run the following command to create /etc/at.allow

```text
# touch /etc/at.allow
```

Run the following commands to set permissions and ownership for /etc/at.allow:

```text
# chmod g-wx,o-rwx /etc/at.allow
# chown root:root /etc/at.allow
```

## 5.2.1 Ensure sudo is installed (Automated)

Level: L1

Install sudo using the following command.

```text
# apt install sudo
```

OR

```text
# apt install sudo-ldap
```

## 5.2.2 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f and add the following
line:

```text
Defaults use_pty
```

## 5.2.3 Ensure sudo log file exists (Automated)

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f and add the following
line: and add the following line:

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
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod u-x,go-rwx {} \;
```

## 5.3.3 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1

Run the following commands to set permissions and ownership on the SSH host public key
files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod u-x,go-wx {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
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
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
```

## 5.3.15 Ensure only strong MAC algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved MACs
Example:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

## 5.3.16 Ensure only strong Key Exchange algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of the site approved key exchange algorithms
Example:

```text
KexAlgorithms curve25519-sha256@libssh.org,ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256
```

## 5.3.17 Ensure SSH Idle Timeout Interval is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy. This
should include ClientAliveInterval between 1 and 900 and ClientAliveCountMax of 0:

```text
ClientAliveInterval 900
ClientAliveCountMax 0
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

Run the following command to install the pam_pwquality module:

```text
apt install libpam-pwquality
```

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

Edit the /etc/pam.d/common-password file to include the appropriate options for
pam_pwquality.so and to conform to site policy:

```text
password requisite pam_pwquality.so retry=3
```

## 5.4.2 Ensure lockout for failed password attempts is configured (Automated)

Level: L1

Edit the /etc/pam.d/common-auth file and add the auth line below:

```text
auth required pam_tally2.so onerr=fail audit silent deny=5 unlock_time=900
```

Edit the /etc/pam.d/common-account file and add the account lines bellow:

```text
account     requisite    pam_deny.so
account     required     pam_tally2.so
```

## 5.4.3 Ensure password reuse is limited (Automated)

Level: L1

Edit the /etc/pam.d/common-password file to include the remember option and conform to
site policy as shown:

```text
password required pam_pwhistory.so remember=5
```

## 5.4.4 Ensure password hashing algorithm is SHA-512 (Automated)

Level: L1

Edit the /etc/pam.d/common-password file to include the sha512 option for pam_unix.so as
shown:

```text
password [success=1 default=ignore] pam_unix.so sha512
```

## 5.5.1.1 Ensure minimum days between password changes is configured (Automated)

Level: L1

Set the PASS_MIN_DAYS parameter to 1 in /etc/login.defs :

```text
PASS_MIN_DAYS 1
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 1 <user>
```

## 5.5.1.2 Ensure password expiration is 365 days or less (Automated)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 365
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 365 <user>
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
# awk -F: '$1!~/(root|sync|shutdown|halt|^\+)/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $7!~/((\/usr)?\/sbin\/nologin)/ && $7!~/(\/bin)?\/false/ {print $1}' /etc/passwd | while read -r user; do usermod -s "$(which nologin)" "$user";
done
```

The following command will automatically lock not root system accounts:

```text
# awk -F: '($1!~/(root|^\+)/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"') {print $1}' /etc/passwd | xargs -I '{}' passwd -S '{}' | awk '($2!~/LK?/) {print $1}' | while read -r user; do usermod -L "$user";
done
```

## 5.5.3 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 5.5.4 Ensure default user umask is 027 or more restrictive (Automated)

Level: L1

Run the following command and remove or modify the umask of any returned files:

```text
# grep -RPi '(^|^[^#]*)\s*umask\s+([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b|[0-7][01][0-7]\b|[0-7][0-7][0-6]\b|(u=[rwx]{0,3},)?(g=[rwx]{0,3},)?o=[rwx]+\b|(u=[rwx]{1,3},)?g=[^rx]{1,3}(,o=[rwx]{0,3})?\b)' /etc/login.defs /etc/profile* /etc/bash.bashrc*
```

Follow one of the following methods to set the default user umask:
Edit /etc/login.defs and edit the UMASK and USERGROUPS_ENAB lines as follows:

```text
UMASK 027
USERGROUPS_ENAB no
```

Edit /etc/pam.d/common-session and add or edit the following:

```text
session optional                        pam_umask.so
```

OR
Configure umask in one of the following files:
• A file in the /etc/profile.d/ directory ending in .sh
• /etc/profile
• /etc/bash.bashrc
Example: /etc/profile.d/set_umask.sh

```text
umask 027
```

Note: this method only applies to bash and shell. If other shells are supported on the
system, it is recommended that their configuration files also are checked.

## 5.5.5 Ensure default user shell timeout is 900 seconds or less (Automated)

Level: L1

Review /etc/bash.bashrc, /etc/profile, and all files ending in *.sh in the
/etc/profile.d/ directory and remove or edit all TMOUT=_n_ entries to follow local site
policy. TMOUT should not exceed 900 or be equal to 0.
Configure TMOUT in one of the following files:
• A file in the /etc/profile.d/ directory ending in .sh
•

```text
/etc/profile
```

•

```text
/etc/bash.bashrc
```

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

## 5.6 Ensure root login is restricted to system console (Manual)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.7 Ensure access to the su command is restricted (Automated)

Level: L1

Create an empty group that will be specified for use of the su command. The group should
be named according to site policy.
Example:

```text
# groupadd sugroup
```

Add the following line to the /etc/pam.d/su file, specifying the empty group:
Example:

```text
auth required pam_wheel.so use_uid group=sugroup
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
# chmod u-x,go-wx /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/passwd- are configured (Automated)

Level: L1

Run the following command to set permissions on /etc/passwd- :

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

Run one of the following commands to set ownership of /etc/shadow to root and group to
either root or shadow:

```text
# chown root:root /etc/shadow
# chown root:shadow /etc/shadow
```

Run the following command to remove excess permissions form /etc/shadow:

```text
# chmod u-x,g-wx,o-rwx /etc/shadow
```

## 6.1.7 Ensure permissions on /etc/shadow- are configured (Automated)

Level: L1

Run one of the following commands to set ownership of /etc/shadow- to root and group
to either root or shadow:

```text
# chown root:root /etc/shadow-
# chown root:shadow /etc/shadow-
```

Run the following command to remove excess permissions form /etc/shadow-:

```text
# chmod u-x,g-wx,o-rwx /etc/shadow-
```

## 6.1.8 Ensure permissions on /etc/gshadow are configured (Automated)

Level: L1

Run one of the following commands to set ownership of /etc/gshadow to root and group
to either root or shadow:

```text
# chown root:root /etc/gshadow
# chown root:shadow /etc/gshadow
```

Run the following command to remove excess permissions form /etc/gshadow:

```text
# chmod u-x,g-wx,o-rwx /etc/gshadow
```

## 6.1.9 Ensure permissions on /etc/gshadow- are configured (Automated)

Level: L1

Run one of the following commands to set ownership of /etc/gshadow- to root and group
to either root or shadow:

```text
# chown root:root /etc/gshadow-
# chown root:shadow /etc/gshadow-
```

Run the following command to remove excess permissions form /etc/gshadow-:

```text
# chmod u-x,g-wx,o-rwx /etc/gshadow-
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

Run the following command to set accounts to use shadowed passwords:

```text
# sed -e 's/^\([a-zA-Z0-9_]*\):[^:]*:/\1:x:/' -i /etc/passwd
```

Investigate to determine if the account is logged in and what it is being used for, to
determine if it needs to be forced off.

## 6.2.2 Ensure password fields are not empty (Automated)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following command
to lock the account until it can be determined why it does not have a password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.3 Ensure all groups in /etc/passwd exist in /etc/group (Automated)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.4 Ensure all users' home directories exist (Automated)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory. Users without an assigned home directory should be removed or
assigned a home directory as appropriate.
The following script will create a home directory for users with an interactive shell whose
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

## 6.2.5 Ensure users own their home directories (Automated)

Level: L1

Change the ownership of any home directories that are not owned by the defined user to
the correct user.
The following script will create missing home directories, set the owner, and set the
permissions for interactive users' home directories:

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' | while read -r user dir; do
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

## 6.2.6 Ensure users' home directories permissions are 750 or more restrictive (Automated)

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
      chmod g-w,o-rwx "$dir"
    fi
  fi
done
```

## 6.2.7 Ensure users' dot files are not group or world writable (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.
The following script will remove excessive permissions on dot files within interactive
users' home directories.

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' | while read -r user dir; do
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

## 6.2.8 Ensure no users have .netrc files (Automated)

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

## 6.2.9 Ensure no users have .forward files (Automated)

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

## 6.2.10 Ensure no users have .rhosts files (Automated)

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

## 6.2.11 Ensure root is the only UID 0 account (Automated)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.12 Ensure root PATH Integrity (Automated)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.13 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned by
the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.14 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files owned by
the shared GID to determine which group they are supposed to belong to.

## 6.2.15 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.16 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have unique
GIDs.

## 6.2.17 Ensure shadow group is empty (Automated)

Level: L1

Remove all users from the shadow group, and change the primary group of any users with
shadow as their primary group.
